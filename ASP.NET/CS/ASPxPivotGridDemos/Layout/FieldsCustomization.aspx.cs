using System;
using System.Web.UI;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.XtraPivotGrid.Customization;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class FieldsCustomizationDemo : Page {

        protected void Page_Load(object sender, EventArgs e) {
            ASPxPivotGrid1.OptionsCustomization.AllowDrag = allowDrag.Checked;
            ASPxPivotGrid1.OptionsCustomization.AllowDragInCustomizationForm = allowDragCF.Checked;
            ASPxPivotGrid1.OptionsCustomization.AllowSortInCustomizationForm = allowSortCF.Checked;
            ASPxPivotGrid1.OptionsCustomization.AllowFilterInCustomizationForm = allowFilterCF.Checked;
        }

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 580,
                RightBlockWidth = 600,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }

        protected void FieldListStyle_SelectedIndexChanged(object sender, EventArgs e) {
            if (FieldListStyle.SelectedItem.Value.ToString() == "Simple") {
                ASPxPivotGrid1.OptionsCustomization.CustomizationFormStyle = CustomizationFormStyle.Simple;
                OptionsFormLayout.FindItemOrGroupByName("Layout").ClientVisible = false;
            }
            else {
                ASPxPivotGrid1.OptionsCustomization.CustomizationFormStyle = CustomizationFormStyle.Excel2007;
                OptionsFormLayout.FindItemOrGroupByName("Layout").ClientVisible = true;
            }
        }

        protected void FieldListLayout_SelectedIndexChanged(object sender, EventArgs e) {
            ASPxPivotGrid1.OptionsCustomization.CustomizationFormLayout = (CustomizationFormLayout)Enum.Parse(typeof(CustomizationFormLayout), FieldListLayout.SelectedItem.Value.ToString());
        }
    }
}
