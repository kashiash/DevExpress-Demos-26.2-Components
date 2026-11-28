using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class CloudControl_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            CloudControl.ShowValues = ShowValuesCheckBox.Checked;
            CloudControl.RankCount = byte.Parse(RankCountComboBox.SelectedItem.Value.ToString());
            switch(ScalesComboBox.SelectedItem.Value.ToString()) {
                case "Linear":
                CloudControl.Scale = Scales.Linear;
                    break;
                case "Logarithmic":
                CloudControl.Scale = Scales.Logarithmic;
                    break;
            }
            RankCountComboBox.Theme = DemoHelper.Instance.Theme;
            ScalesComboBox.Theme = DemoHelper.Instance.Theme;
            ShowValuesCheckBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
