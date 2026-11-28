using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_HyperlinksAndBookmarks : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditHyperlinksAndBookmarks);

            if(!IsPostBack) {
                RichEditHyperlinksAndBookmarks.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\Hyperlinks.rtf"));
            }
        }
    }
}
