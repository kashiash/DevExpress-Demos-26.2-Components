using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class RangeSelectorController : Controller {
        public ActionResult NumericScaleLightweight() {
            return View();
        }
        public ActionResult NumericScale() {
            return View(SampleData.NumericScaleProducts);
        }
        public ActionResult DateTimeScaleLightweight() {
            return View();
        }
        public ActionResult DateTimeScale() {
            return View(SampleData.DateTimeScaleTemperatures);
        }
        public ActionResult LogarithmicScale() {
            return View();
        }
        public ActionResult DiscreteScale() {
            return View(SampleData.CopperProductionData);
        }
        public ActionResult CustomFormatting() {
            return View();
        }
        public ActionResult Calculation() {
            return View();
        }
        public ActionResult Filter() {
            return View(SampleData.SelectedEmployees);
        }
        public ActionResult BackgroundImage() {
            return View();
        }
        public ActionResult EmbeddedChart() {
            return View(SampleData.CostsAndRevenues);
        }
        public ActionResult EmbeddedChartCustomized() {
            return View(SampleData.CpuPoints);
        }
        public ActionResult EmbeddedChartSeriesTemplate() {
            return View(SampleData.OilProductionData.Where(e => new[] { "USA", "Saudi Arabia", "Mexico" }.Contains(e.Country)));
        }
    }
}
