using System.Collections.Generic;
using DevExtreme.NETCore.Demos.Models.Scheduler.MultilevelGrouping;

namespace DevExtreme.NETCore.Demos.ViewModels {
    public class MultilevelGroupingViewModel {
        public IEnumerable<MultilevelGroupingAppointment> Appointments { get; set; }
        public IEnumerable<MultilevelGroupingAssignee> Assignees { get; set; }
    }
}
