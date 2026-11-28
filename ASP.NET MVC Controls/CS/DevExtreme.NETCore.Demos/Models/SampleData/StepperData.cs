using DevExtreme.NETCore.Demos.ViewModels;
using System;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static StepViewModel[] Steps = new [] {
            new StepViewModel { Label = "Dates", Hint = "Dates", Icon = "daterangepicker" },
            new StepViewModel { Label = "Guests", Hint = "Guests", Icon = "group" },
            new StepViewModel { Label = "Room and Meal Plan", Hint = "Room and Meal Plan", Icon = "servicebell" },
            new StepViewModel { Label = "Additional Requests", Hint = "Additional Requests", Icon = "clipboardtasklist", Optional = true },
            new StepViewModel { Label = "Confirmation", Hint = "Confirmation", Icon = "checkmarkcircle" },
        };
    }
}
