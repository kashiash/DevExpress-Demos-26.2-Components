using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class FileManager_Customization : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomProvider);
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomToolbar);
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomThumbnails);
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerCustomColumns);
        }
    }
}
