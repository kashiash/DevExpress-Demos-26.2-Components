using DevExtreme.NETCore.Demos.Models;
using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Controllers.ApiControllers {
    [Route("api/[controller]")]
    public class TemperatureDataController : Controller {

        [HttpGet]
        public IEnumerable<TemperatureItem> Get(string startVisible = "01/01/2025", string endVisible = "12/31/2025", string startBound = "01/01/2025", string endBound = "12/31/2025") {
            var totalList = SampleData.GetTemperatureRepository();
            var startVisibleDate = DateTime.Parse(startVisible, CultureInfo.InvariantCulture);
            var endVisibleDate = DateTime.Parse(endVisible, CultureInfo.InvariantCulture);
            var startBoundDate = string.IsNullOrEmpty(startBound) ? DateTime.MaxValue : DateTime.Parse(startBound, CultureInfo.InvariantCulture);
            var endBoundDate = string.IsNullOrEmpty(endBound) ? DateTime.MinValue : DateTime.Parse(endBound, CultureInfo.InvariantCulture);

            var startDate = startVisibleDate.AddDays(-7);
            if(startDate < startBoundDate) {
                startDate = startBoundDate;
            }

            var endDate = endVisibleDate.AddDays(7);
            if(endDate > endBoundDate) {
                endDate = endBoundDate;
            }

            return totalList.Where(t => t.Date >= startDate && t.Date <= endDate);
        }

    }
}
