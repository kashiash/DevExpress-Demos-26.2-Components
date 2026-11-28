using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models.Chat
{
    public class MessageAttachment {
        [JsonPropertyName("name")]
        public string Name { get; set; }

        [JsonPropertyName("url")]
        public string Url { get; set; }

        [JsonPropertyName("size")]
        public int Size { get; set; }
    }
}
