using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class GaugesController : Controller {
        public ActionResult CircularGauge() {
            return View(SampleData.GaugeSeasonsData);
        }

        public ActionResult LinearGauge() {
            return View(SampleData.GaugeCitiesData);
        }

        public ActionResult BarGauge() {
            return View(SampleData.Colors);
        }

        public ActionResult PaletteForRanges() {
            return View();
        }

        public ActionResult ScaleMinorTicks() {
            return View();
        }

        public ActionResult ScaleLabelFormatting() {
            return View();
        }

        public ActionResult DifferentValueIndicatorTypes() {
            return View();
        }

        public ActionResult DifferentSubvalueIndicatorTypes() {
            return View();
        }

        public ActionResult Overview() {
            return View();
        }

        public ActionResult SubvalueIndicatorTextFormatting() {
            return View();
        }

        public ActionResult CustomLayout() {
            return View();
        }

        public ActionResult AnglesCustomization() {
            return View();
        }

        public ActionResult GaugeTitleCustomized() {
            return View();
        }

        public ActionResult GaugeTooltip() {
            return View();
        }

        public ActionResult ValueIndicatorsAPI() {
            return View();
        }

        public ActionResult LabelsCustomization() {
            return View();
        }

        public ActionResult Palette() {
            return View();
        }

        public ActionResult Tooltip() {
            return View();
        }
        public ActionResult ScaleCustomTickInterval() {
            return View();
        }

        public ActionResult ScaleCustomTickValues() {
            return View();
        }

        public ActionResult DifferentValueIndicatorTypesLinearGauge() {
            return View();
        }

        public ActionResult DifferentSubvalueIndicatorTypesLinearGauge() {
            return View();
        }

        public ActionResult RangeBarBaseValue() {
            return View();
        }

        public ActionResult CustomLayoutLinearGauge() {
            return View();
        }

        public ActionResult SubvalueIndicatorsRuntimeCustomization() {
            return View(SampleData.SubvalueIndicators);
        }

        public ActionResult VariableNumberOfBars() {
            return View(SampleData.GaugeProducts);
        }
    }
}
