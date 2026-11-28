using System;

namespace DevExtreme.NETCore.Demos.Models.Chat {
    public class PageLevelAIAssistantTask {
        public int ID { get; set; }
        public string Subject { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime DueDate { get; set; }
        public string Status { get; set; }
        public string Priority { get; set; }
        public int Completion { get; set; }
        public int EmployeeID { get; set; }
    }
}
