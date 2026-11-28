using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Features_PasteProcessing : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                HtmlEditor.Html = HtmlEditorUtils.GetHtml(this, "Overview/Blueberry.html", false);

            HtmlEditor.Settings.AllowSaveBinaryImageToServer = AllowSaveBinaryImageToServerCb.Checked;
            HtmlEditor.SettingsHtmlEditing.ProcessRtfContentPastingOnServer = ProcessRtfContentPastingOnServerCb.Checked;

            HtmlEditor.SettingsHtmlEditing.PasteFiltering.StyleAttributes = StyleAttributesTokenBox.Tokens.ToArray();
            HtmlEditor.SettingsHtmlEditing.PasteFiltering.StyleAttributeFilterMode = (HtmlEditorFilterMode)(int)StyleAttributeFilterModeComboBox.Value;
        }

        protected void DemoHtmlEditor_RtfContentPastingProcessed(object sender, RtfContentPastingProcessedEventArgs e) {
            // TODO: to demonstrate server side RTF paste processing
            System.Threading.Thread.Sleep(2000);
        }
    }
}
