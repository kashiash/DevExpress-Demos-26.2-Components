using System;
using System.Web.UI;
using DevExpress.Data.PivotGrid;
using DevExpress.Web;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;
using System.Collections.Generic;
using System.Linq;

namespace DevExpress.Web.Demos {
    public partial class SingleTotalsDemo : Page {

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack && !IsCallback) {
                pivotGrid.CollapseAll();
                SetSummaryDropDownList();
                SetOptionsViewCheckBoxes();
                SetDataFieldsProperties();
            }
            else {
                SetOptionsViewProperties();
            }
        }
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 440,
                RightBlockWidth = 440,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        void SetOptionsViewCheckBoxes() {
            cbShowColumnGrandTotals.Checked = pivotGrid.OptionsView.ShowColumnGrandTotals;
            cbShowColumnTotals.Checked = pivotGrid.OptionsView.ShowColumnTotals;
            cbShowRowGrandTotals.Checked = pivotGrid.OptionsView.ShowRowGrandTotals;
            cbShowRowTotals.Checked = pivotGrid.OptionsView.ShowRowTotals;
            cbShowGrandTotalsForSingleValues.Checked = pivotGrid.OptionsView.ShowGrandTotalsForSingleValues;
            cbShowTotalsForSingleValues.Checked = pivotGrid.OptionsView.ShowTotalsForSingleValues;
        }
        void SetSummaryDropDownList() {
            List<PivotSummaryType> types = new List<PivotSummaryType>((PivotSummaryType[])Enum.GetValues(typeof(PivotSummaryType)));
            types.Remove(PivotSummaryType.Custom);
            foreach (PivotSummaryType type in types)
                ddlSummaryType.Items.Add(new ListEditItem(type.ToString()));
        }
        void SetOptionsViewProperties() {
            pivotGrid.OptionsView.ShowColumnGrandTotals = cbShowColumnGrandTotals.Checked;
            pivotGrid.OptionsView.ShowColumnTotals = cbShowColumnTotals.Checked;
            pivotGrid.OptionsView.ShowRowGrandTotals = cbShowRowGrandTotals.Checked;
            pivotGrid.OptionsView.ShowRowTotals = cbShowRowTotals.Checked;
            pivotGrid.OptionsView.ShowGrandTotalsForSingleValues = cbShowGrandTotalsForSingleValues.Checked;
            pivotGrid.OptionsView.ShowTotalsForSingleValues = cbShowTotalsForSingleValues.Checked;
        }
        void SetDataFieldsProperties() {
            foreach (PivotGridField field in pivotGrid.Fields) {
                if (field.Area == DevExpress.XtraPivotGrid.PivotArea.DataArea) {
                    field.HeaderStyle.Font.Bold = false;
    				field.HeaderStyle.HoverStyle.Font.Bold = false;
                    field.Caption = string.Format("{0} ({1})", ((DataSourceColumnBinding)field.DataBinding).ColumnName, field.SummaryType.ToString());
                }
            }
            if (SelectedDataField != null) {
                SelectedDataField.HeaderStyle.Font.Bold = true;
    			SelectedDataField.HeaderStyle.HoverStyle.Font.Bold = true;
                int index = ddlSummaryType.Items.Where(s => s.Text == SelectedDataField.SummaryType.ToString()).Single().Index;
                if(!SelectedDataField.SummaryType.Equals((PivotSummaryType)ddlSummaryType.SelectedIndex))
                    ddlSummaryType.SelectedIndex = index;
            }
        }
        PivotGridField SelectedDataField {
            get { return pivotGrid.Fields["field" + ddlField.SelectedItem.Text.Replace(" ", string.Empty)]; }
        }
        protected void ddlField_SelectedIndexChanged(object sender, EventArgs e) {
            SetDataFieldsProperties();
        }
        protected void ddlSummaryType_SelectedIndexChanged(object sender, EventArgs e) {
            if(SelectedDataField != null) {
                SelectedDataField.SummaryType = (PivotSummaryType)Enum.Parse(typeof(PivotSummaryType), ddlSummaryType.SelectedItem.Value.ToString());
            }
            SetDataFieldsProperties();
        }
    }

}
