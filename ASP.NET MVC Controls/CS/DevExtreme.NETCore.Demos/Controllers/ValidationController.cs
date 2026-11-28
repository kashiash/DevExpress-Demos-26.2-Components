using System;
using Microsoft.AspNetCore.Mvc;
using DevExtreme.NETCore.Demos.ViewModels;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class ValidationController : Controller {

        #region Overview
        [HttpGet]
        public ActionResult Overview() {
            return View(new EditorsViewModel {
                Name = "Peter",
                VacationDates = new DateTime?[] { null, null }
            });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Overview([Bind] EditorsViewModel userInfo) {
            if(ModelState.IsValid) {
                return View("SuccessValidation");
            }

            return View(userInfo);
        }
        #endregion

    }
}
