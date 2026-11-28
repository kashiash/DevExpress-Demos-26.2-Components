using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public class DoughnutWithCustomLabelInCenterDataItem {
        public string Country { get; set; }
        public string Commodity { get; set; }
        public int Total { get; set; }
    }

    public partial class SampleData {
        public static readonly IEnumerable<DoughnutWithCustomLabelInCenterDataItem>
            DoughnutWithCustomLabelInCenterData = new DoughnutWithCustomLabelInCenterDataItem[] {
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "France", Commodity = "Nuclear", Total = 360000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "France", Commodity = "Thermal", Total = 52000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "Germany", Commodity = "Thermal", Total = 210000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "France", Commodity = "Wind", Total = 50000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "Germany", Commodity = "Wind", Total = 140000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "France", Commodity = "Solar", Total = 23000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "Germany", Commodity = "Solar", Total = 70000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "Germany", Commodity = "Hydro", Total = 20000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "France", Commodity = "Hydro", Total = 65000 },
            new DoughnutWithCustomLabelInCenterDataItem() { Country = "Germany", Commodity = "Biomass", Total = 45000 }
        };
    }
}
