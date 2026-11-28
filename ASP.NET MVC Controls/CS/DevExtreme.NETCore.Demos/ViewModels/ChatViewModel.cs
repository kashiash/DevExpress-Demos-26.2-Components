using DevExtreme.NETCore.Demos.Models.Chat;
using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.ViewModels {
    public class ChatViewModel {
        public IEnumerable<Message> Messages { get; set; }
        public IEnumerable<Message> MessagesWithAttachments { get; set; }
        public ChatUser CurrentUser { get; set; }
        public ChatUser SupportAgent { get; set; }
        public PageLevelAIAssistantEmployee Employee { get; set; }
        public IEnumerable<PageLevelAIAssistantTask> Tasks { get; set; }
    }
}
