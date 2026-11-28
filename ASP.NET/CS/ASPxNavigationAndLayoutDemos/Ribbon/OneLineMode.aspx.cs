using System;
using DevExpress.Web.Demos;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Ribbon_OneLineMode : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(IsPostBack) 
                Ribbon.OneLineMode = OneLineModeCheckBox.Checked;
            else 
                OneLineModeCheckBox.Checked = Ribbon.OneLineMode;
            OneLineModeCheckBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
