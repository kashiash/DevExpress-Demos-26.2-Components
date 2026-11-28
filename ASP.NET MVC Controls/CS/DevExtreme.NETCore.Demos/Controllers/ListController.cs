using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace DevExtreme.NETCore.Demos.Controllers {
    public class ListController : Controller {
        public ActionResult WebAPI() {
            return View();
        }

        public ActionResult ItemDeletion() {
            return View();
        }

        public ActionResult Grouping() {
            return View(SampleData.ListGroupedData);
        }

        public ActionResult ItemTemplate() {
            return View(SampleData.ListProducts);
        }

        public ActionResult Search() {
            return View(SampleData.ListProducts);
        }

        public ActionResult Selection() {
            return View(SampleData.ListPlainData.Take(50));
        }

        public ActionResult DragAndDrop() {
            return View();
        }
    }
}
