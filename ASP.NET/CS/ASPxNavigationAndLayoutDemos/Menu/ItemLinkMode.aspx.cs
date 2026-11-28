using DevExpress.Web;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Menu_ItemLinkMode : Page {
        protected void Page_PreInit(object sender, EventArgs e) {
            if(ASPxWebControl.GlobalTheme != "Office365Dark")
                ASPxMenu2.SkinID = "None";
        }
    }
}
