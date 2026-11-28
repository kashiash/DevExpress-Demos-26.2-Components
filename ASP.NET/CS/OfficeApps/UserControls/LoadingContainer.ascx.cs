using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class LoadingContainer : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            AppIcon.Src = ImageUrl;
            AppTitle.InnerText = Title;

            AppIcon.Visible = !string.IsNullOrEmpty(AppIcon.Src);
            AppIcon.Alt = Title;
        }

        public string ImageUrl { get; set; }
        public string Description { get; set; }
        public string Title { get; set; }
    }
}
