using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class ImageSlider_NavigationBarMode : Page {
        protected void Page_Load(object sender, EventArgs e) {
            ImageSlider.SettingsNavigationBar.VisibleItemsCount = Convert.ToInt32(ddlItemCount.Value);
            ddlItemCount.Theme = DemoHelper.Instance.Theme;
        }
    }
}
