using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Docking_LayoutManagement : Page {
        const string LayoutSessionName = "1e38ba85-292e-494e-8f3e-5c8654a9dfef";

        protected void Page_Load(object sender, EventArgs e) {
            btnEditLayout.Theme = DemoHelper.Instance.Theme;
        }

        protected void btnEditLayout_Click(object sender, EventArgs e) {
            Response.Redirect("~/Docking/LayoutManagement/EditLayout.aspx", true);
        }

        protected void dockManager_ClientLayout(object sender, ASPxClientLayoutArgs e) {
            if(e.LayoutMode == ClientLayoutMode.Loading)
                e.LayoutData = Session[LayoutSessionName] as string;
        }
    }
}
