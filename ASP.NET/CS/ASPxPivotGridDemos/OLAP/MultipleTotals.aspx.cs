using System;
using System.Collections.Generic;
using System.Web.UI;
using DevExpress.Data.PivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class OLAP_CustomTotals : Page
    {

    	protected void Page_Load(object sender, EventArgs e) {
            string error = OLAPConnector.TryConnect(pivotGrid);
            if(!string.IsNullOrEmpty(error)) {
                Control errorPanel = OLAPConnector.CreateErrorPanel(error);
                pivotGrid.Parent.Controls.AddAt(0, errorPanel);
            }
    		SetCustomTotals(fieldCategoryName.CustomTotals);
    	}
            protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 230,
                RightBlockWidth = 230,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
    	void SetCustomTotals(DevExpress.Web.ASPxPivotGrid.PivotGridCustomTotalCollection totals) {
    		totals.Clear();
    		if(average.Checked == true) 
    			totals.Add(PivotSummaryType.Average);
    		if(count.Checked == true) 
    			totals.Add(PivotSummaryType.Count);
    		if(max.Checked == true) 
    			totals.Add(PivotSummaryType.Max);
    		if(min.Checked == true) 
    			totals.Add(PivotSummaryType.Min);
    		if(stdev.Checked == true) 
    			totals.Add(PivotSummaryType.StdDev);
    		if(stdevp.Checked == true) 
    			totals.Add(PivotSummaryType.StdDevp);
    		if(sum.Checked == true) 
    			totals.Add(PivotSummaryType.Sum);
    		if(var.Checked == true) 
    			totals.Add(PivotSummaryType.Var);
    		if(varp.Checked == true) 
    			totals.Add(PivotSummaryType.Varp);
    		if(countdistinct.Checked == true) 
    			totals.Add(PivotSummaryType.CountDistinct);		
    		if(median.Checked == true) 
    			totals.Add(PivotSummaryType.Median);		
    		if(mode.Checked == true) 
    			totals.Add(PivotSummaryType.Mode);
    	}
    	void SetProductsFilter() {
    		object[] values = fieldProducts.GetUniqueValues();
    		List<object> includedValues = new List<object>(values.Length / 3);
            for(int i = 0; i < values.Length; i++) {
                if(i % 3 == 0)
                    includedValues.Add(values[i]);
            }
    		fieldProducts.FilterValues.ValuesIncluded = includedValues.ToArray();
    	}
        protected void pivotGrid_DataBound(object sender, EventArgs e) {
            if(!IsPostBack && pivotGrid.IsDataBound) {
                SetProductsFilter();
                fieldCategoryName.ExpandValue("Beverages");
            }
        }
    }
}
