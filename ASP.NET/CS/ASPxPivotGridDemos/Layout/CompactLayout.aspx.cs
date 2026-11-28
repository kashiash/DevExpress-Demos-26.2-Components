using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.XtraPivotGrid;
using DevExpress.Utils;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Appearance_CompactLayout : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = 1300;
            DemoHelper.Instance.ControlAreaMinWidth = 1100;
            if (!IsPostBack && !IsCallback) {
                ASPxPivotGrid1.CollapseAll();
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK" });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments" });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Chef Anton's Cajun Seasoning" });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King" });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King", 1994 });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King", 1996 });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Genen Shouyu" });
                ASPxPivotGrid1.ExpandValue(false, new object[] { "UK", "Condiments", "Genen Shouyu", "Michael Suyama" });
            }
            if (LayoutMode.SelectedIndex == 0)
                SetCompactLayout();
            else
                SetFullLayout();

            LayoutMode.Theme = DemoHelper.Instance.Theme;
        }

        void SetCompactLayout() {
            ASPxPivotGrid1.Width = Unit.Pixel(650);
            ASPxPivotGrid1.OptionsPager.Visible = false;
            ASPxPivotGrid1.OptionsView.ShowColumnHeaders = false;
            ASPxPivotGrid1.OptionsView.ShowRowHeaders = false;
            ASPxPivotGrid1.OptionsView.ShowDataHeaders = false;
            ASPxPivotGrid1.OptionsView.ShowFilterHeaders = false;
            ASPxPivotGrid1.OptionsView.HorizontalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto;
            ASPxPivotGrid1.OptionsView.VerticalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto;
            ASPxPivotGrid1.OptionsView.RowTotalsLocation = PivotRowTotalsLocation.Tree;
            ASPxPivotGrid1.Styles.FieldValueStyle.Wrap = DefaultBoolean.False;
            ASPxPivotCustomizationControl1.Width = Unit.Pixel(350);
            ASPxPivotCustomizationControl1.ASPxPivotGridID = "ASPxPivotGrid1";
            ASPxPivotCustomizationControl1.Visible = true;
        }

        void SetFullLayout() {
            ASPxPivotGrid1.Width = Unit.Percentage(100);
            ASPxPivotGrid1.OptionsPager.Visible = true;
            ASPxPivotGrid1.OptionsPager.RowsPerPage = 15;
            ASPxPivotGrid1.OptionsView.HorizontalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto;
            ASPxPivotGrid1.OptionsView.VerticalScrollBarMode = DevExpress.Web.ScrollBarMode.Hidden;
            ASPxPivotGrid1.OptionsView.ShowColumnHeaders = true;
            ASPxPivotGrid1.OptionsView.ShowRowHeaders = true;
            ASPxPivotGrid1.OptionsView.ShowDataHeaders = true;
            ASPxPivotGrid1.OptionsView.ShowFilterHeaders = true;
            ASPxPivotGrid1.Styles.FieldValueStyle.Wrap = DefaultBoolean.Default;
            ASPxPivotGrid1.OptionsView.RowTotalsLocation = PivotRowTotalsLocation.Far;
            ASPxPivotCustomizationControl1.ASPxPivotGridID = "NoControl";
            ASPxPivotCustomizationControl1.Visible = false;
        }
    }
}
