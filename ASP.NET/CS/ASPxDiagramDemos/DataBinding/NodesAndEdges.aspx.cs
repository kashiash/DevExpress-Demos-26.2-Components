using System;
using System.IO;
using System.Web.UI;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using System.Linq;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_NodesAndEdges: System.Web.UI.Page {
        object lastInsertedId = null;
        protected void Page_Load(object sender, EventArgs e) {
        }

        protected void FlowNodeDataSource_Inserted(object sender, Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs e) {
            if (e.Entity is FlowEntity)
                lastInsertedId = ((FlowEntity)e.Entity).ID;
        }

        protected void ASPxDiagram1_ItemInserted(object sender, DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs e) {
            e.KeyValue = lastInsertedId;
        }
    }
}
