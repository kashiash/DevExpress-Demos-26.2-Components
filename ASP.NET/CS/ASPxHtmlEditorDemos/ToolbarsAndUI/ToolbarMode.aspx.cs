using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Features_ToolbarMode: Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "ToolbarItems/ComboBox.html");
            else {
                string toolbarMode = cbToolbarMode.Value.ToString();
                DemoHtmlEditor.Settings.SettingsRibbonToolbar.OneLineMode = toolbarMode == "OneLineRibbon";
                if (DemoHtmlEditor.Settings.SettingsRibbonToolbar.OneLineMode)
                    DemoHtmlEditor.ToolbarMode = HtmlEditorToolbarMode.Ribbon;
                else
                    DemoHtmlEditor.ToolbarMode = (HtmlEditorToolbarMode)Enum.Parse(typeof(HtmlEditorToolbarMode), toolbarMode);
            }
            cbToolbarMode.Theme = DemoHelper.Instance.Theme;
        }
    }
}
