using System;
using System.Linq;
using System.Collections.Generic;
using Microsoft.AspNetCore.Mvc;
using DevExtreme.NETCore.Demos.Models.Chat;
using DevExtreme.NETCore.Demos.Models.SampleData;
using DevExtreme.NETCore.Demos.ViewModels;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class ChatController : Controller {
        #region Overview
        public ActionResult Overview() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
                SupportAgent = SampleData.SupportAgent,
                Messages = SampleData.Messages,
            });
        }
        #endregion

        #region AIAndChatbotIntegration
        public ActionResult AIAndChatbotIntegration() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
            });
        }
        #endregion

        #region MessageStreaming
        public ActionResult MessageStreaming() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
            });
        }
        #endregion

        #region Customization
        public ActionResult Customization() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
                SupportAgent = SampleData.SupportAgent,
                Messages = SampleData.Messages,
            });
        }
        #endregion

        #region MessageEditing
        private List<Message> GetPreparedMessages() {
            var initialMessages = SampleData.Messages.ToList();
            var messages = initialMessages
                .Select(message => new Message {
                    Id = Guid.NewGuid().ToString(),
                    Timestamp = message.Timestamp,
                    Author = message.Author,
                    Text = message.Text,
                    IsDeleted = message.IsDeleted,
                    IsEdited = message.IsEdited
                })
                .Take(initialMessages.Count - 2)
                .ToList();

            messages.Insert(3, new Message {
                Id = Guid.NewGuid().ToString(),
                Timestamp = initialMessages[1].Timestamp,
                Author = SampleData.CurrentUser,
                IsDeleted = true
            });

            messages[4].IsEdited = true;

            return messages;
        }
        public ActionResult MessageEditing() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
                Messages = GetPreparedMessages(),
            });
        }
        #endregion

        #region Customization
        public ActionResult FileAttachments() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
                SupportAgent = SampleData.SupportAgent,
                Messages = SampleData.MessagesWithAttachments,
            });
        }
        #endregion

        #region PromptSuggestions
        public ActionResult PromptSuggestions() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
            });
        }
        #endregion

        #region PageLevelAIAssistant
        public ActionResult PageLevelAIAssistant() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
                Employee = SampleData.PageLevelAIAssistantEmployee,
                Tasks = SampleData.PageLevelAIAssistantTasks,
            });
        }
        #endregion

        #region ToolCallVisualization
        public ActionResult ToolCallVisualization() {
            return View(new ChatViewModel {
                CurrentUser = SampleData.CurrentUser,
            });
        }
        #endregion
    }
}
