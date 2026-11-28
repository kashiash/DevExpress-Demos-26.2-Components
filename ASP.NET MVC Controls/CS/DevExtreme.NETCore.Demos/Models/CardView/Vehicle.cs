using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models.CardView {
    public class Vehicle {
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("ID")]
        public int ID { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("TrademarkName")]
        public string TrademarkName { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Name")]
        public string Name { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Modification")]
        public string Modification { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("CategoryID")]
        public int CategoryID { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("CategoryName")]
        public string CategoryName { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Price")]
        public int Price { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("MPGCity")]
        public int MPGCity { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("MPGHighway")]
        public int MPGHighway { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Doors")]
        public int Doors { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("BodyStyleID")]
        public int BodyStyleID { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("BodyStyleName")]
        public string BodyStyleName { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Cylinders")]
        public int Cylinders { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Horsepower")]
        public string Horsepower { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Torque")]
        public string Torque { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("TransmissionSpeeds")]
        public int TransmissionSpeeds { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("TransmissionType")]
        public int TransmissionType { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Description")]
        public string Description { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("DeliveryDate")]
        public bool DeliveryDate { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("InStock")]
        public bool InStock { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Edits")]
        public string Edits { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("LicenseName")]
        public string LicenseName { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Author")]
        public string Author { get; set; }
        [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault), JsonPropertyName("Source")]
        public string Source { get; set; }
    }
}
