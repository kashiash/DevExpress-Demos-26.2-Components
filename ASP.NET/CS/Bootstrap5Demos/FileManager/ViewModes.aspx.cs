using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class FileManager_ViewModes : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerThumbnails);
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerDetails);
        }
    }
}
