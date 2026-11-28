using BlazorDemo.Services;
using BlazorDemo.Agents;
using BlazorDemo.Agents.WorkflowInfra;
using DevExpress.AIIntegration.Chat;
using Microsoft.Extensions.AI;
using Microsoft.Extensions.DependencyInjection;

public class Startup {
    public void ConfigureServices(IServiceCollection services) {
        // ...
        var azureOpenAIV1Endpoint = new Uri($"{azureOpenAIEndpoint.TrimEnd('/')}/openai/v1");
        var azureOpenAIClient = new OpenAI.OpenAIClient(
            new System.ClientModel.ApiKeyCredential(azureOpenAIKey),
            new OpenAI.OpenAIClientOptions() { Endpoint = azureOpenAIV1Endpoint }
        );
        IChatClient asChatClient = azureOpenAIClient.GetChatClient(deployment).AsIChatClient();

        services.AddKeyedScoped<IChatResponseProvider>(ChatClientKeys.WorkflowResponseStreaming, (provider, key) => {
            var baseClient = provider.GetService<IChatClient>();
            var agentWorkflowClient = baseClient.AsBuilder()
                .UseFunctionInvocation()
                .Build();
            var agentFactory = new AgentFactory(agentWorkflowClient);

            return new WorkflowResponseProvider<string>(
                agentFactory.CreateShakespeareanPoetWorkflow(agentWorkflowClient),
                GetLastUserText);
        });

        services.AddDevExpressAI();
    }

    static string GetLastUserText(IEnumerable<ChatMessage> messages) {
        ChatMessage userMessage = messages.LastOrDefault(message => message.Role == ChatRole.User);
        if(userMessage is null || string.IsNullOrWhiteSpace(userMessage.Text)) {
            throw new InvalidOperationException("The workflow requires a user text message.");
        }

        return userMessage.Text;
    }
}
