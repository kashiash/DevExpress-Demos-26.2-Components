using DevExtreme.NETCore.Demos.Models.SampleData;
﻿using System.Text.Json.Serialization;
using DevExtreme.AspNet.Mvc;

namespace DevExtreme.NETCore.Demos.Models {
    public class ContextMenuItem : RecurringAppointmentsResource {
        [JsonPropertyName("onItemClick")]
        public JS OnItemClick { get; set; } = new JS("function() {}");
        [JsonPropertyName("beginGroup")]
        public bool BeginGroup { get; set; } = false;
        [JsonPropertyName("disabled")]
        public bool Disabled { get; set; } = false;
    }
}
