using Microsoft.AspNetCore.Mvc;

using DevExtreme.NETCore.Demos.Models.CardView.ColumnChooser;
using DevExtreme.NETCore.Demos.Models.CardView.ColumnHeaderFilter;
using DevExtreme.NETCore.Demos.Models.CardView.ColumnReordering;
using DevExtreme.NETCore.Demos.Models.CardView.DataValidation;
using DevExtreme.NETCore.Demos.Models.CardView.FilterPanel;
using DevExtreme.NETCore.Demos.Models.CardView.Overview;
using DevExtreme.NETCore.Demos.Models.CardView.PopupEditing;
using DevExtreme.NETCore.Demos.Models.CardView.SearchPanel;
using DevExtreme.NETCore.Demos.Models.CardView.Selection;
using DevExtreme.NETCore.Demos.Models.CardView.SimpleArray;
using DevExtreme.NETCore.Demos.Models.CardView.Sorting;
using DevExtreme.NETCore.Demos.Models.SampleData;

namespace DevExtreme.NETCore.Demos.Controllers {
  public class CardViewController : Controller {
    public ActionResult CardTemplate() {
      return View(SampleData.Vehicles);
    }

    public ActionResult ColumnChooser() {
      return View(ColumnChooserSampleData.Employees);
    }

    public ActionResult ColumnHeaderFilter() {
      return View(ColumnHeaderFilterSampleData.Orders);
    }

    public ActionResult ColumnReordering() {
      return View(ColumnReorderingSampleData.Orders);
    }

    public ActionResult DataValidation() {
      return View(DataValidationSampleData.Employees);
    }

    public ActionResult FieldTemplate() {
      return View(SampleData.CardViewTasks);
    }

    public ActionResult FilterPanel() {
      return View(FilterPanelSampleData.Orders);
    }

    public ActionResult Overview() {
      return View(OverviewSampleData.Employees);
    }

    public ActionResult PopupEditing() {
      return View(PopupEditingSampleData.Employees);
    }

    public ActionResult SearchPanel() {
      return View(SearchPanelSampleData.Tasks);
    }

    public ActionResult Selection() {
      return View(SelectionSampleData.Employees);
    }

    public ActionResult SimpleArray() {
      return View(SimpleArraySampleData.Customers);
    }

    public ActionResult Sorting() {
      return View(SortingSampleData.Houses);
    }

    public ActionResult WebAPIService() {
      return View();
    }
  }
}
