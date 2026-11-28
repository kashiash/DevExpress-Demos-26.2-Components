using System;
using System.Linq;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class UserControls_WebUserControl : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
        }

        protected void ToolbarMenu_Init(object sender, EventArgs e) {
            var menu = (ASPxMenu)sender;
            var appNames = Utils.GetAppNames();

            foreach(DevExpress.Web.MenuItem item in menu.Items)
                if(appNames.Contains(item.Name))
                    item.NavigateUrl = GetRouteUrl(item.Name.ToLower() + "-app", null);
        }
    }
}
