using DevExpress.Web.ASPxDiagram;
using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Document_Templates : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            if(!IsPostBack) {
                Diagram.CustomShapes.AddRange(GetDepartmentShapes());
            }
        }
        static IEnumerable<DiagramCustomShape> GetDepartmentShapes() {
            return DepartmentDataProvider.GetDepartments().Select(d => 
                new DiagramCustomShape {
                    Type = "dep" + d.ID,
                    BaseType = DiagramShapeType.Rectangle,
                    DefaultWidth = 2m,
                    DefaultHeight = 0.75m,
                    AllowEditText = false,
                    AllowResize = false
                }
            );
        }

        protected void Diagram_CustomJSProperties(object sender, DevExpress.Web.CustomJSPropertiesEventArgs e) {
            e.Properties["cpDepartmentInfo"] = DepartmentDataProvider.GetDepartments();
        }

        protected void Diagram_NodeDataBound(object sender, DiagramNodeEventArgs e) {
            e.Node.Type = "dep" + e.Node.Key;
        }
    }
}
