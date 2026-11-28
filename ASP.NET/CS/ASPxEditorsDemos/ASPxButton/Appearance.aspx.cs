using DevExpress.Web;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class ASPxButton_Appearance : Page {
        protected void Page_Load(object sender, EventArgs e) {
            ASPxButton4.Image.IconID = ASPxWebControl.GlobalTheme != "Office365Dark" ? "actions_additem_16x16gray" : "actions_additem_16x16";
        }
    }
}
