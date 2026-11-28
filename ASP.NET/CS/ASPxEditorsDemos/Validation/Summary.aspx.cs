using System;
using DevExpress.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Validation_Summary : Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 210,
                RightBlockWidth = 220,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        ValidationSummaryRenderMode ValidationSummaryRenderMode {
            get {
                if (BulletedList.Checked)
                    return ValidationSummaryRenderMode.BulletedList;
                if (OrderedList.Checked)
                    return ValidationSummaryRenderMode.OrderedList;            
                return ValidationSummaryRenderMode.Table;
            }
        }
        protected void Page_Load(object sender, EventArgs e) {
            ApplyValidationSummarySettings();
            ApplyEditorsSettings();

            if(!IsPostBack && !IsCallback)
                ASPxEdit.ValidateEditorsInContainer(this);
        }

        private void ApplyValidationSummarySettings() {
            vsValidationSummary1.RenderMode = ValidationSummaryRenderMode;
            vsValidationSummary1.ShowErrorAsLink = chbShowErrorAsLink.Checked;
        }
        private void ApplyEditorsSettings() {
            ASPxEdit[] editors = new ASPxEdit[] { tbName, deBirthday, cbOccupation, tbEmail };
            foreach(ASPxEdit editor in editors)
                editor.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked;
        }
    }
}
