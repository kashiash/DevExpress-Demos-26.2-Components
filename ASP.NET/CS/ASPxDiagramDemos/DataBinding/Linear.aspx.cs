using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_Linear : System.Web.UI.Page {
        object lastInsertedId = null;

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }

        protected void DepartmentDataSource_Inserted(object sender, Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs e) {
            if(e.Entity is Department)
                lastInsertedId = ((Department)e.Entity).ID;
        }

        protected void Diagram_NodeInserted(object sender, DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs e) {
            e.KeyValue = lastInsertedId;
        }
    }
}
