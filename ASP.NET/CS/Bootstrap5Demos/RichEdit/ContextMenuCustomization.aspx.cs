using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_ContextMenuCustomization : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditContextMenuCustomization);

            if(!Page.IsPostBack) 
                RichEditContextMenuCustomization.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\ContextMenu.docx"));
        }
    }
}
