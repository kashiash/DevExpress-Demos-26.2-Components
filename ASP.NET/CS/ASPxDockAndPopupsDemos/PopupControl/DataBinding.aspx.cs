using DevExpress.Web.Demos;
using System;
using System.Drawing;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class PopupControl_DataBinding : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(DemoHelper.Instance.Theme == "Office365Dark") {
                ASPxMenu1.ItemStyle.BackColor = ColorTranslator.FromHtml("#333333");
                ASPxMenu1.ItemStyle.Border.BorderColor = Color.Black;
                ASPxPopupControl1.FooterStyle.BackColor = ColorTranslator.FromHtml("#333333");
                ASPxPopupControl1.FooterStyle.ForeColor = Color.White;
                ASPxPopupControl1.FooterStyle.BackgroundImage.ImageUrl = "";
                ASPxPopupControl1.Border.BorderColor = Color.Black;
            }
        }
    }
}
