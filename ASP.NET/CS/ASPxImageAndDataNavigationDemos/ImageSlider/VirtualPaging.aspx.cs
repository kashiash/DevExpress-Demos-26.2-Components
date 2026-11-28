using System;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ImageSlider_VirtualPaging : Page {
        protected void Page_Init(object sender, EventArgs e) {
            ASPxImageSlider1.DataSource = ImageDataLargeRepository.GetData("~/App_Data/ImageGallery/cities.xml");
            ASPxImageSlider1.DataBind();
        }
    }
}
