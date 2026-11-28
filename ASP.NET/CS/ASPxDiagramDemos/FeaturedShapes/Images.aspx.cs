using System;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FeaturedShapes_Images : System.Web.UI.Page {
        object lastInsertedId = null;

        protected void Page_Load(object sender, EventArgs e) {
        }
        protected void OrgItemDataSource_Inserted(object sender, Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs e) {
            if(e.Entity is OrgItemBase)
                lastInsertedId = ((OrgItemBase)e.Entity).ID;
        }

        protected void ASPxDiagram1_ItemInserted(object sender, DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs e) {
            e.KeyValue = lastInsertedId;
        }
    }
}
