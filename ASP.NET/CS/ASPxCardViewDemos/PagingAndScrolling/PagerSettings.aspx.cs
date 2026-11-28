using System;
using DevExpress.Web;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_PagerSettings: System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            CardView.SettingsPager.Position = (PagerPosition)Enum.Parse(typeof(PagerPosition), Position.Text);
            CardView.SettingsPager.ShowDisabledButtons = ShowDisabledButtons.Checked;
            CardView.SettingsPager.ShowNumericButtons = ShowNumericButtons.Checked;
            CardView.SettingsPager.ShowSeparators = ShowSeparators.Checked;
            CardView.SettingsPager.Summary.Visible = ShowSummary.Checked;
            CardView.SettingsPager.PageSizeItemSettings.Visible = ShowPageSizeItems.Checked;
            CardView.SettingsPager.PageSizeItemSettings.Position = (PagerPageSizePosition)Enum.Parse(typeof(PagerPageSizePosition), PageSizePosition.Text);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 480,
                RightBlockWidth = 500,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
    }
}
