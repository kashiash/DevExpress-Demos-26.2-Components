using System;
using System.Web.UI;
using DevExpress.Web.Internal;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Validation_Inplace : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 210,
                RightBlockWidth = 220,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            ApplySettingsInContainer(ServerContainer);
        }    
        ErrorDisplayMode ErrorDisplayMode{
            get {
                if (ImageWithText.Checked)
                    return ErrorDisplayMode.ImageWithText;
                if (ImageWithTooltip.Checked)
                    return ErrorDisplayMode.ImageWithTooltip;
                if (Text.Checked)
                    return ErrorDisplayMode.Text;
                return ErrorDisplayMode.None;
            }
        }    
        private void ApplySettingsInContainer(Control container) {
            foreach (Control child in container.Controls) {
                ASPxEdit edit = child as ASPxEdit;
                if (edit != null) {
                    edit.ValidationSettings.ErrorDisplayMode = ErrorDisplayMode;
                    edit.ValidationSettings.ValidateOnLeave = chbValidateOnLeave.Checked;
                    edit.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked;
                }
                else
                    ApplySettingsInContainer(child);
            }
        }
        protected void NameTextBox_Validation(object sender, ValidationEventArgs e) {
            if ((e.Value as string).Length < 2)
                e.IsValid = false;
        }
        protected void AgeTextBox_Validation(object sender, ValidationEventArgs e) {
            if (CommonUtils.IsNullValue(e.Value) || ((string)e.Value == ""))
                return;
            string strAge = ((string)e.Value).TrimStart('0');
            if (strAge.Length == 0)
                return;
            UInt32 age = 0;
            if (!UInt32.TryParse(strAge, out age) || age < 18)
                e.IsValid = false;
        }
        protected void ArrivalDateEdit_Validation(object sender, ValidationEventArgs e) {
            if (!(e.Value is DateTime))
                return;
            DateTime selectedDate = (DateTime)e.Value;
            DateTime currentDate = DateTime.Now;
            if (selectedDate.Year != currentDate.Year || selectedDate.Month != currentDate.Month)
                e.IsValid = false;
        }
    }
}
