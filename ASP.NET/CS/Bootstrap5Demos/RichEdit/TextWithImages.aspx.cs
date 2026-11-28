using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_TextWithImages : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditTextWithImages);

            if(!IsPostBack) {
                RichEditTextWithImages.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\TextWithImages.rtf"));
            }
        }
    }
}
