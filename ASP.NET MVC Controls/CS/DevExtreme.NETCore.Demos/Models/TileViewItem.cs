using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models {
    public class TileViewItem {
        public int ID { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string State { get; set; }
        public int Price { get; set; }
        public string ImageSrc { get; set; }

        [JsonPropertyName("heightRatio")]
        public int? HeightRatio { get; set; }

        [JsonPropertyName("widthRatio")]
        public int? WidthRatio { get; set; }
    }
}
