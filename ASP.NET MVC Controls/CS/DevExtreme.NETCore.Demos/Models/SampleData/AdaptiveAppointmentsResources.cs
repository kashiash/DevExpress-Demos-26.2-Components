using System;
using System.Collections.Generic;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly IEnumerable<AdaptiveAppointmentsResource> AdaptiveAppointmentsResources = new[] {
            new AdaptiveAppointmentsResource {
                Id = 1,
                Text = "Room 401",
                Color = "#1564C0"
            },
            new AdaptiveAppointmentsResource {
                Id = 2,
                Text = "Room 402",
                Color = "#C2185B"
            },
            new AdaptiveAppointmentsResource {
                Id = 3,
                Text = "Room 403",
                Color = "#7B1FA2"
            },
            new AdaptiveAppointmentsResource {
                Id = 4,
                Text = "Room 407",
                Color = "#DD2C00"
            },
            new AdaptiveAppointmentsResource {
                Id = 5,
                Text = "Room 409",
                Color = "#2E7D32"
            }
        };
    }
}
