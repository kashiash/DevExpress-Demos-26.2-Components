using System;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_PagerSettings: System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1216);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            VerticalGrid.SettingsPager.Position = (PagerPosition)Enum.Parse(typeof(PagerPosition), Position.Text);
            VerticalGrid.SettingsPager.ShowDisabledButtons = ShowDisabledButtons.Checked;
            VerticalGrid.SettingsPager.ShowNumericButtons = ShowNumericButtons.Checked;
            VerticalGrid.SettingsPager.ShowSeparators = ShowSeparators.Checked;
            VerticalGrid.SettingsPager.Summary.Visible = ShowSummary.Checked;
            VerticalGrid.SettingsPager.PageSizeItemSettings.Visible = ShowPageSizeItems.Checked;
            VerticalGrid.SettingsPager.PageSizeItemSettings.Position = (PagerPageSizePosition)Enum.Parse(typeof(PagerPageSizePosition), PageSizePosition.Text);
        }
    }
}
