using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ImageZoom_BindingToBinaryData : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            VerticalGrid.DataSource = HeadphonesDataProvider.SelectHeadphones();
            VerticalGrid.DataBind();
        }
    }
}
