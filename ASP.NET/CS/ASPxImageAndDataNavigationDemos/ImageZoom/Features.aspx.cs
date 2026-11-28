using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ImageZoom_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(460);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 380,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
            zoom.ShowHint = chShowHint.Checked;
            zoom.EnableExpandMode = chEnableExpandMode.Checked;
            zoom.SettingsZoomMode.ZoomWindowPosition = (ZoomWindowPosition)ddlZoomWindowPosition.Value;
            zoom.SettingsZoomMode.MouseBoxOpacityMode = (MouseBoxOpacityMode)ddlMouseBoxOpacityMode.Value;
            zoom.LargeImageLoadMode = (LargeImageLoadMode)ddlLargeImageLoadMode.Value;
        }
    }
}
