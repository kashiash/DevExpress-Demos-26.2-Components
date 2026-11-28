using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Menu_Scrolling : Page {    
        protected void Page_Load(object sender, EventArgs e) {
            // Store in Session for use in ScrollingPage.aspx
            Session["DXEnableScrolling"] = enableScrolling.Checked;

            enableScrolling.Theme = DemoHelper.Instance.Theme;
        }
    }
}
