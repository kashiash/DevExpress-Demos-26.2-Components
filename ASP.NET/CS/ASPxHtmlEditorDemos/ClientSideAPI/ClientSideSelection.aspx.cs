using System;
using System.Web.UI;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ClientSideAPI_ClientSideSelection : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "ClientSideAPI/ClientSideSelection.html");

                HtmlEditorToolbarItem changeCaseItem = DemoHtmlEditor.Toolbars[0].Items.FindByCommandName("ChangeCase");
                changeCaseItem.Image.Url = HtmlEditorUtils.IsDarkTheme(Theme)
                    ? "../Content/Demo/Toolbar/case-dark.png"
                    : "../Content/Demo/Toolbar/case.png";
            }
        }

    }
}
