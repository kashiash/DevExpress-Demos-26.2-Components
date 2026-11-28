using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class PaginationController : Controller {
        #region Overview
        public ActionResult Overview() {
            return View(SampleData.PaginationEmployees);
        }
        #endregion
    }
}
