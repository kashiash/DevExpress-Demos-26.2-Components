using DevExpress.Web.Demos;
using System;

namespace DevExpress.Web.Demos {
    public partial class Accessibility_Localization : System.Web.UI.Page {
        protected override void InitializeCulture() {
            if(!string.IsNullOrEmpty(GetDXCurrentLanguageValue())) {
                //for regional server standards 
                Culture = GetDXCurrentLanguageValue(); 
                //for DevExpress localizable strings 
                UICulture = GetDXCurrentLanguageValue();
            }
        }

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!string.IsNullOrEmpty(GetDXCurrentLanguageValue()))
                LanguageComboBox.SelectedItem = LanguageComboBox.Items.FindByValue(GetDXCurrentLanguageValue());
            else
                LanguageComboBox.SelectedIndex = 0;

            LanguageComboBox.Theme = DemoHelper.Instance.Theme;
        }

        protected string GetDXCurrentLanguageValue() {
            return Request.Cookies["DXCurrentLanguage"] == null ? "" : Request.Cookies["DXCurrentLanguage"].Value;
        }
    }
}
