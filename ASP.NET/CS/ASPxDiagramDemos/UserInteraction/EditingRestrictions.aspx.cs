using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class UserInteraction_EditingRestrictions : System.Web.UI.Page {
        object lastInsertedId = null;

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }

        protected void DevelopmentDataSource_Inserted(object sender, Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs e) {
            if(e.Entity is DevelopmentOrgItem)
                lastInsertedId = ((DevelopmentOrgItem)e.Entity).Id;
        }

        protected void Diagram_NodeInserted(object sender, DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs e) {
            e.KeyValue = lastInsertedId;
        }
    }
}
