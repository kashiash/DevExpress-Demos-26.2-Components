#If NET
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text.Json.Serialization;
using System.Threading;
using System.Threading.Channels;
using System.Threading.Tasks;
using DevExpress.AI.Demos.Models;
using DevExpress.AI.Demos.Services.AGUIHITL;
using Microsoft.Extensions.AI;

namespace DevExpress.AI.Demos.Agents.AGUIHITL {
    // The AG-UI server-side agent of the HITL demo. An LLM decides whether the user asks for a purchase order.
    // If so, the agent runs the purchase order workflow. Otherwise, it answers as a regular chat.
    public class AGUIHITLServerSideChatClient : IChatClient {
        // The JSON schema has no per-value descriptions, so the type-level description explains every value.
        [Description(
            "Routing decision for the user's latest message. " +
            "StartPurchaseOrder: the user asks to create, prepare, raise, draft, issue, approve, " +
            "or otherwise start a purchase order for the currently selected requisition/request. " +
            "Chat: greetings, questions, explanations, status questions, " +
            "or anything that should remain ordinary chat.")]
        [JsonConverter(typeof(JsonStringEnumConverter<OrderIntent>))]
        enum OrderIntent {
            Chat,
            StartPurchaseOrder
        }

        const string IntentInstructions =
            "You are a router for a purchasing chat demo. Classify the user's latest message.";

        const string ChatInstructions =
            "You are a helpful purchasing assistant in an AG-UI demo.\n" +
            "You can discuss purchase-order workflow behavior, " +
            "but you must not pretend that a purchase order was created.\n" +
            "If the user wants to create or prepare a purchase order, " +
            "ask them to request it explicitly so the workflow can start.\n" +
            "Keep answers concise.";

        readonly IChatClient innerChatClient;
        readonly AGUIHITLWorkflowRunner workflowRunner;

        public AGUIHITLServerSideChatClient(AGUIHITLRepository repository, IChatClient innerChatClient) {
            this.innerChatClient = innerChatClient;
            this.workflowRunner = new AGUIHITLWorkflowRunner(repository);
        }

        public Task<ChatResponse> GetResponseAsync(IEnumerable<ChatMessage> messages, ChatOptions options = null,
            CancellationToken cancellationToken = default) {
            return GetStreamingResponseAsync(messages, options, cancellationToken).ToChatResponseAsync(cancellationToken);
        }

        public IAsyncEnumerable<ChatResponseUpdate> GetStreamingResponseAsync(IEnumerable<ChatMessage> messages, ChatOptions options = null,
            CancellationToken cancellationToken = default) {
            var messageList = messages.ToList();
            return AGUIHITLChatResponseUpdateStream.Create((writer, token) => ProduceResponseAsync(writer, messageList, token), cancellationToken);
        }

        public object GetService(Type serviceType, object serviceKey = null) {
            return serviceKey == null && serviceType.IsInstanceOfType(this)
                ? this
                : innerChatClient.GetService(serviceType, serviceKey);
        }

        public void Dispose() {
            innerChatClient.Dispose();
        }

        async Task ProduceResponseAsync(ChannelWriter<ChatResponseUpdate> writer, List<ChatMessage> messages, CancellationToken cancellationToken) {
            ApprovalDecision decision;
            if(AGUIHITLWorkflowMessages.TryReadApprovalDecision(messages, out decision)) {
                await AGUIHITLChatResponseUpdateStream.WriteAllAsync(writer, workflowRunner.ContinueAsync(decision, cancellationToken), cancellationToken).ConfigureAwait(false);
                return;
            }

            var userText = GetLatestUserText(messages);
            if(string.IsNullOrWhiteSpace(userText)) {
                await writer.WriteAsync(AGUIHITLWorkflowMessages.TextUpdate("Tell me what you would like to do with the selected requisition."), cancellationToken).ConfigureAwait(false);
                return;
            }

            if(!await ShouldStartWorkflowAsync(userText, cancellationToken).ConfigureAwait(false)) {
                var chatMessages = new List<ChatMessage> {
                    new ChatMessage(ChatRole.System, ChatInstructions),
                    new ChatMessage(ChatRole.User, userText)
                };
                await AGUIHITLChatResponseUpdateStream.WriteAllAsync(writer, innerChatClient.GetStreamingResponseAsync(chatMessages, cancellationToken: cancellationToken), cancellationToken).ConfigureAwait(false);
                return;
            }

            await AGUIHITLChatResponseUpdateStream.WriteAllAsync(writer, workflowRunner.StartAsync(cancellationToken), cancellationToken).ConfigureAwait(false);
        }

        async Task<bool> ShouldStartWorkflowAsync(string userText, CancellationToken cancellationToken) {
            var intentMessages = new List<ChatMessage> {
                new ChatMessage(ChatRole.System, IntentInstructions),
                new ChatMessage(ChatRole.User, userText)
            };
            var response = await innerChatClient.GetResponseAsync<OrderIntent>(intentMessages, cancellationToken: cancellationToken).ConfigureAwait(false);
            return response.TryGetResult(out OrderIntent intent) && intent == OrderIntent.StartPurchaseOrder;
        }

        static string GetLatestUserText(IEnumerable<ChatMessage> messages) {
            return messages.LastOrDefault(message => message.Role == ChatRole.User)?.Text ?? string.Empty;
        }
    }
}
#End If
