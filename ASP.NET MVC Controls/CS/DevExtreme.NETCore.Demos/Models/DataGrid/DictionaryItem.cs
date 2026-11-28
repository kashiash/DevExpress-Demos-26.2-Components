namespace DevExtreme.NETCore.Demos.Models.DataGrid {
    public class DictionaryItem {
        public DictionaryItem(int id, string name, string description) {
            ID = id;
            Name = name;
            Description = description;
        }
        public int ID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }

        public static string GetItemDescription(DictionaryItem item) {
            return $"{item.Name} - {item.Description}";
        }
    }
}
