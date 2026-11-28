using System;
using System.IO;
using System.Web.UI;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_Overview : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            var browsingFolder = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit", "DocumentBrowsing");
            if(!IsPostBack) {
                RichEditOverview.WorkDirectory = browsingFolder;
                RichEditOverview.SettingsDocumentSelector.UploadSettings.Enabled = !Utils.IsSiteMode;
                RichEditOverview.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\DocLoading.doc"));
            }
            if(RichEditOverview.WorkDirectory != browsingFolder)
                DirectoryManagmentUtils.AssertTimeout();
        }
    }
}
