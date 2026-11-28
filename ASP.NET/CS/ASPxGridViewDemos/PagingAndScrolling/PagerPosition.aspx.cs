using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_PagerPosition : Page {
        PagerPosition CurrentPagerPosition {
            get {
                return (PagerPosition)Enum.Parse(typeof(PagerPosition),
                    cbPagerPosition.SelectedItem.Value.ToString());
            }
        }
        PagerPageSizePosition CurrentPageSizePosition {
            get {
                return (PagerPageSizePosition)Enum.Parse(typeof(PagerPageSizePosition),
                    cbPageSizeItemPosition.SelectedItem.Value.ToString());
            }
        }

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 480,
                RightBlockWidth = 500,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });

            grid.SettingsPager.Position = CurrentPagerPosition;
            grid.SettingsPager.ShowDisabledButtons = cbShowDisabledButtons.Checked;
            grid.SettingsPager.ShowNumericButtons = cbShowNumericButtons.Checked;
            grid.SettingsPager.ShowSeparators = cbShowSeparators.Checked;
            grid.SettingsPager.Summary.Visible = cbShowSummary.Checked;
            grid.SettingsPager.PageSizeItemSettings.Visible = cbShowPageSizeItem.Checked;
            grid.SettingsPager.PageSizeItemSettings.Position = CurrentPageSizePosition;
        }
    }
}
