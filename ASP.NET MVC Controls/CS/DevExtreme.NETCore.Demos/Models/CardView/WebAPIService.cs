using System;
using System.ComponentModel.DataAnnotations;

namespace DevExtreme.NETCore.Demos.Models.CardView.WebAPIService {
    public class Task {
        public int Task_ID { set; get; }

        [Required]
        public string Task_Subject { set; get; }

        public DateTime Task_Start_Date { set; get; }

        public DateTime Task_Due_Date { set; get; }

        public Priority Task_Priority { set; get; }

        public string Task_Status { set; get; }
    }
}
