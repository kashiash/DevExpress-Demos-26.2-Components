using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Editing_EditModes : Page {
        protected void Page_Load(object sender, EventArgs e) {
            CardView.SettingsEditing.Mode = (CardViewEditingMode)Enum.Parse(typeof(CardViewEditingMode), EditModeComboBox.Text, true); ;
            if(!IsPostBack)
                CardView.StartEdit(1);

            EditModeComboBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
