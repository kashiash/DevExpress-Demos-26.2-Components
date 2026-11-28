using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class FileManager_Adaptivity_ResponsiveLayout : System.Web.UI.UserControl {
        protected void Page_Init(object sender, EventArgs e) {
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerResponsiveLayout);
        }
    }
}
