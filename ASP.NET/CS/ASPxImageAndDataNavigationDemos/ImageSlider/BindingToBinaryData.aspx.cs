using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ImageSlider_BinaryImage : Page {

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750);
            cbFiltering.Theme = DemoHelper.Instance.Theme;
            if(cbFiltering.SelectedIndex != 0)
                ImagesDataSource.Where = string.Format("it.CategoryID = {0}", cbFiltering.Value);
        }
    }
}
