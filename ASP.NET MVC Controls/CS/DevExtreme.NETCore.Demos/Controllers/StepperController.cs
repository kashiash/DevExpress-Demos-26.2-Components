using DevExtreme.NETCore.Demos.Models.SampleData;
using DevExtreme.NETCore.Demos.ViewModels;
using Microsoft.AspNetCore.Mvc;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class StepperController : Controller {
        #region Overview
        public ActionResult Overview() {
            return View();
        }
        #endregion

        #region FormIntegration
        public ActionResult FormIntegration() {
            return View(new StepperFormViewModel {
                Steps = SampleData.Steps,
            });
        }
        #endregion

        #region StepTemplate
        public ActionResult StepTemplate() {
            return View();
        }
        #endregion
    }
}
