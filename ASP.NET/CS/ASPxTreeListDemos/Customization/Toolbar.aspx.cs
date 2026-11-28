using System;
using System.Web.UI;
using DevExpress.Data;
using DevExpress.Web.ASPxTreeList;

namespace DevExpress.Web.Demos {
    public partial class Customization_Toolbar : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                NewsGroupDataProvider.Restore();
                TreeList.DataBind();
                TreeList.ExpandToLevel(3);
                RefreshToolbarButtonVisibility();
            }
        }

        protected void TreeList_BeforeGetCallbackResult(object sender, EventArgs e) {
            RefreshToolbarButtonVisibility();
        }

        void RefreshToolbarButtonVisibility() {
            bool displayUpdateCancelButtons = TreeList.EditingNodeKey != null || TreeList.IsNewNodeEditing;
            foreach(TreeListToolbarItem item in TreeList.Toolbars[0].Items) {
                if(item.Template != null) continue;
                item.Visible = !(displayUpdateCancelButtons ^ (item.Command == TreeListToolbarCommand.Update || item.Command == TreeListToolbarCommand.Cancel));
            }
        }

        protected void TreeList_NodeInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e) {
            e.NewValues["From"] = "DevExpress demo";
            e.NewValues["DateCreated"] = DateTime.Now;
        }
    }
}
