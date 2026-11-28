using System;
using System.Collections.Generic;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        public static readonly IEnumerable<PriorityResource> PriorityResources = new[] {
            new PriorityResource {
                Id = 1,
                Text = "High",
                Color = "#C62828"
            },
            new PriorityResource {
                Id = 2,
                Text = "Low",
                Color = "#DD2C00"
            }
        };
    }
}
