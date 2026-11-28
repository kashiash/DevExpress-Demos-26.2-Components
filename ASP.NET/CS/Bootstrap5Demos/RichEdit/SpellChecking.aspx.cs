using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_SpellChecking : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditSpellChecking);

            if(!IsPostBack) 
                RichEditSpellChecking.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\SpellChecking.docx"));
        }
    }
}
