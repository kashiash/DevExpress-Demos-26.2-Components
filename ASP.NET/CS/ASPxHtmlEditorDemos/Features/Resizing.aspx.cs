using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_Resizing : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups,
                ColumnMinWidth = 320,
                RightBlockWidth = 250
            });
        }

        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/Resizing.html");

            DemoHtmlEditor.SettingsResize.AllowResize = cbAllowResize.Checked;
            DemoHtmlEditor.SettingsResize.MinWidth = Decimal.ToInt32(seMinWidth.Number);
            DemoHtmlEditor.SettingsResize.MaxWidth = Decimal.ToInt32(seMaxWidth.Number);
            DemoHtmlEditor.SettingsResize.MinHeight = Decimal.ToInt32(seMinHeight.Number);
            DemoHtmlEditor.SettingsResize.MaxHeight = Decimal.ToInt32(seMaxHeight.Number);
        }
    }
}
