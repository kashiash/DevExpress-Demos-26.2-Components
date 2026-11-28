using System;
using System.Collections.Generic;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly IEnumerable<AssigneeResource> AssigneeResources = new[] {
            new AssigneeResource {
                Id = 1,
                Text = "Samantha Bright",
                Color = "#C2185B"
            },
            new AssigneeResource {
                Id = 2,
                Text = "John Heart",
                Color = "#1564C0"
            },
            new AssigneeResource {
                Id = 3,
                Text = "Todd Hoffman",
                Color = "#2E7D32"
            },
            new AssigneeResource {
                Id = 4,
                Text = "Sandra Johnson",
                Color = "#7B1FA2"
            }
        };
    }
}
