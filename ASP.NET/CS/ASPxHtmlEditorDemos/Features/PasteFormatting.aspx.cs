using System;
using System.Web.UI;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_PasteFormatting: Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/PasteFormatting.html");
                cbEnablePasteOptions.Checked = DemoHtmlEditor.SettingsHtmlEditing.EnablePasteOptions;
                cbPasteMode.Value = (int)DemoHtmlEditor.SettingsHtmlEditing.PasteMode;
            }
            else {
                DemoHtmlEditor.SettingsHtmlEditing.EnablePasteOptions = cbEnablePasteOptions.Checked;
                DemoHtmlEditor.SettingsHtmlEditing.PasteMode = (HtmlEditorPasteMode)(int)cbPasteMode.Value;
            }
            cbPasteMode.Theme = DemoHelper.Instance.Theme;
            cbEnablePasteOptions.Theme = DemoHelper.Instance.Theme;
        }
    }
}
