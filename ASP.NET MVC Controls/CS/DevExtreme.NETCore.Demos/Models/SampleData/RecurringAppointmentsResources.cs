using System;
using System.Collections.Generic;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly IEnumerable<RecurringAppointmentsResource> RecurringAppointmentsResources = new[] {
            new RecurringAppointmentsResource {
                Id = 1,
                Text = "Room 101",
                Color = "#1564C0"
            },
            new RecurringAppointmentsResource {
                Id = 2,
                Text = "Room 102",
                Color = "#C2185B"
            },
            new RecurringAppointmentsResource {
                Id = 3,
                Text = "Room 103",
                Color = "#7B1FA2"
            },
            new RecurringAppointmentsResource {
                Id = 4,
                Text = "Meeting room",
                Color = "#DD2C00"
            },
            new RecurringAppointmentsResource {
                Id = 5,
                Text = "Conference hall",
                Color = "#2E7D32"
            }
        };
    }
}
