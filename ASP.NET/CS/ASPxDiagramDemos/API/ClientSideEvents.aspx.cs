using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class API_ClientSideEvents : System.Web.UI.Page {
        object lastInsertedId = null;
        protected void Page_Load(object sender, EventArgs e) {

        }

        protected void FlowNodeDataSource_Inserted(object sender, Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs e) {
            if(e.Entity is FlowEntity)
                lastInsertedId = ((FlowEntity)e.Entity).ID;
        }

        protected void ASPxDiagram1_ItemInserted(object sender, DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs e) {
            e.KeyValue = lastInsertedId;
        }
    }
}
