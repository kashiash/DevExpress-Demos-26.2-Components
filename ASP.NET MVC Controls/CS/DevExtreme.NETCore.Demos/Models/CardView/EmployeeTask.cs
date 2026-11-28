using System;
using System.ComponentModel.DataAnnotations;
using System.Text.Json.Serialization;

namespace DevExtreme.NETCore.Demos.Models.CardView {
    [JsonConverter(typeof(JsonStringEnumConverter))]
    public enum Priority {
        Low = 1,
        Normal = 2,
        Urgent = 3,
        High = 4,
    };

    public class EmployeeTask {
        public int Task_ID { set; get; }

        [Display(Name = "Assigned to")]
        public int Task_Assigned_Employee_ID { set; get; }
        public int Task_Owner_ID { set; get; }
        [Display(Name = "Subject")]
        public string Task_Subject { set; get; }

        [Display(Name = "Start Date")]
        [DataType(DataType.Date)]
        public DateTime Task_Start_Date { set; get; }

        [Display(Name = "End Date")]
        [DataType(DataType.Date)]
        public DateTime Task_Due_Date { set; get; }

        [Display(Name = "Status")]
        public string Task_Status { set; get; }
        public Priority Task_Priority { set; get; }
        public int Task_Completion { set; get; }
    }

    public class TaskEmployee {
        public int ID { set; get; }
        public string Name { set; get; }
    }
}
