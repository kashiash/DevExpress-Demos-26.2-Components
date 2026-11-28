using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_NullText : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 400,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            NullTextDisplayMode nullTextDisplayMode = (NullTextDisplayMode)Enum.Parse(
                typeof(NullTextDisplayMode), nullTextDisplayModeComboBox.Value.ToString());
            TextBox.NullTextDisplayMode = nullTextDisplayMode;
            PasswordTextBox.NullTextDisplayMode = nullTextDisplayMode;
            ProductComboBox.NullTextDisplayMode = nullTextDisplayMode;
            QuantityEdit.NullTextDisplayMode = nullTextDisplayMode;
            EmployeeGridLookup.NullTextDisplayMode = nullTextDisplayMode;
            DateEdit.NullTextDisplayMode = nullTextDisplayMode;
            Notes.NullTextDisplayMode = nullTextDisplayMode;
            nullTextDisplayModeComboBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
