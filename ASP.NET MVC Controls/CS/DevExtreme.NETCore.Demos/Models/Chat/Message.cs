using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models.Chat
{
    public class Message {
        [JsonPropertyName("id")]
        public string Id { get; set; }

        [JsonPropertyName("timestamp")]
        public DateTime Timestamp { get; set; }

        [JsonPropertyName("author")]
        public ChatUser Author { get; set; }

        [JsonPropertyName("text")]
        public string Text { get; set; }

        [JsonPropertyName("isDeleted")]
        public Boolean IsDeleted { get; set; }

        [JsonPropertyName("isEdited")]
        public Boolean IsEdited { get; set; }

        [JsonPropertyName("attachments")]
        public IEnumerable<MessageAttachment> Attachments { get; set; }
    }
}
