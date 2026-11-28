using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Appearance_ShowHeaders : Page
    {
        protected void Page_Load(object sender, EventArgs e) {
    		if(!IsPostBack && !IsCallback) {
    			SetAreasOptions();
    		} else {
    			ChangeAreasOptions(ASPxPivotGrid1);
    		}

    		cbShowRowHeaders.Theme = DemoHelper.Instance.Theme;
    		cbShowColumnHeaders.Theme = DemoHelper.Instance.Theme;
    		cbShowDataHeaders.Theme = DemoHelper.Instance.Theme;
    		cbShowFilterHeaders.Theme = DemoHelper.Instance.Theme;
    	}

    	void SetAreasOptions() {
            cbShowFilterHeaders.Checked = ASPxPivotGrid1.OptionsView.ShowFilterHeaders;
            cbShowDataHeaders.Checked = ASPxPivotGrid1.OptionsView.ShowDataHeaders;
            cbShowColumnHeaders.Checked = ASPxPivotGrid1.OptionsView.ShowColumnHeaders;
            cbShowRowHeaders.Checked = ASPxPivotGrid1.OptionsView.ShowRowHeaders;
    	}

    	void ChangeAreasOptions(ASPxPivotGrid.ASPxPivotGrid ASPxPivotGrid1) {
            ASPxPivotGrid1.OptionsView.ShowFilterHeaders = cbShowFilterHeaders.Checked;
            ASPxPivotGrid1.OptionsView.ShowDataHeaders = cbShowDataHeaders.Checked;
            ASPxPivotGrid1.OptionsView.ShowColumnHeaders = cbShowColumnHeaders.Checked;
            ASPxPivotGrid1.OptionsView.ShowRowHeaders = cbShowRowHeaders.Checked;
    	}
    }
}
