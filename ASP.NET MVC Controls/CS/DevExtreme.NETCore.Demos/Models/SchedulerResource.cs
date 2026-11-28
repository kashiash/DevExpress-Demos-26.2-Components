using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models {
    class SchedulerResource {
        [JsonPropertyName("id")]
        public int ID { get; set; }

        [JsonPropertyName("text")]
        public string Text { get; set; }

        [JsonPropertyName("color")]
        public string Color { get; set; }
    }
}
