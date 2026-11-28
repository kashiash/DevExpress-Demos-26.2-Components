using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class TreeView_ClientSideEvents : Page {
        protected void Page_Load(object sender, EventArgs e) {
            treeView.ExpandAll();
        }
    }
}
