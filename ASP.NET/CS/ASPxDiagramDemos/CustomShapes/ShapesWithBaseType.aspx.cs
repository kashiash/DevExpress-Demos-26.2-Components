using DevExpress.Web.ASPxDiagram;
using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class CustomShapes_ShapesWithBaseType : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                Diagram.Import(File.ReadAllText(MapPath("~/App_Data/diagram-employees.json")));
                Diagram.CustomShapes.AddRange(GetEmployeesShapes());
            }
        }
        static IEnumerable<DiagramCustomShape> GetEmployeesShapes() {
            var provider = new CompanyEmployeesDataProviderSL();
            return provider.GetCompanyEmployees().Select(e => new DiagramCustomShape {
                Type = "emp" + e.EmployeeID,
                BaseType = DiagramShapeType.Rectangle,
                DefaultText = e.FirstName + " " + e.LastName,
                CategoryName = "CategoryEmployees"
            });
        }
    }
}
