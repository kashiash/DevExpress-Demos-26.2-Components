using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models.DataGrid {
    public class DataChange {
        [JsonPropertyName("key")]
        public int Key { get; set; }

        [JsonPropertyName("type")]
        public string Type { get; set; }

        [JsonPropertyName("data")]
        public object Data { get; set; }
    }
}
