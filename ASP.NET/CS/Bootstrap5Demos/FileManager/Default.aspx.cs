using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class FileManager_Default : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerOverview);
        }
    }
}
