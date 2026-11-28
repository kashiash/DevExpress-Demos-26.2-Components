using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ToolbarItems_DropdownItemPicker : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "ToolbarItems/DropdownItemPicker.html");

                DemoHtmlEditor.Toolbars[0].Items[7].Image.Url = HtmlEditorUtils.IsDarkTheme(Theme)
                    ? "../Content/Demo/Toolbar/symbol-dark.png"
                    : "../Content/Demo/Toolbar/symbol.png";
            }
        }

    }
}
