using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class FileManager_AccessControl : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerAccessPermissions);
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerRoles);
        }
    }
}
