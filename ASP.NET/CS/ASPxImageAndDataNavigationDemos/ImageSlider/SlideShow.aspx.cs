using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ImageSlider_SlideShow : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(850);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
            if(IsPostBack) {
                ASPxImageSlider1.SettingsSlideShow.Interval = (int)ddlInterval.SelectedItem.Value;
                ASPxImageSlider1.SettingsSlideShow.AutoPlay = chAutoPlay.Checked;
                ASPxImageSlider1.SettingsSlideShow.PausePlayingWhenMouseOver = chPausePlayingWhenMouseOver.Checked;
                ASPxImageSlider1.SettingsSlideShow.PlayPauseButtonVisibility = (ElementVisibilityMode)ddlPlayPauseButtonVisibility.Value;
                ASPxImageSlider1.SettingsSlideShow.StopPlayingWhenPaging = chStopPlayingWhenPaging.Checked;
            }
        }
    }
}
