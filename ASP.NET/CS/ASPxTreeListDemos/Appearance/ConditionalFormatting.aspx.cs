using System;
using System.Drawing;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.ASPxTreeList;

namespace DevExpress.Web.Demos {
    public partial class Appearance_ConditionalFormatting : Page {
    	bool IsDarkTheme {
    		get { return ASPxWebControl.GlobalTheme == "Office365Dark"; }
    	}
    	protected void treeList_HtmlRowPrepared(object sender, TreeListHtmlRowEventArgs e) {
    		if(Object.Equals(e.GetValue("Location"), "Monterey"))
    			e.Row.BackColor = !IsDarkTheme ? Color.FromArgb(211, 235, 183) : Color.DarkGreen;
    	}

    	protected void treeList_HtmlDataCellPrepared(object sender, TreeListHtmlDataCellEventArgs e) {
    		if(e.Column.Name == "budget") {
    			decimal value = (decimal)e.CellValue;
    			e.Cell.BackColor = GetBudgetColor(value);
    			if(value > 1000000M)
    				e.Cell.Font.Bold = true;
    		}
    	}

    	Color GetBudgetColor(decimal value) {
    		decimal coeff = value / 1000 - 22;
    		int a = !IsDarkTheme ? (int)(0.02165M * coeff) : (int)(0.04M * coeff);
    		int b = !IsDarkTheme ? (int)(0.09066M * coeff) : 0;
    		var gParameter = !IsDarkTheme ? 235 : 140;
    		var bParameter = !IsDarkTheme ? 177 : 0;
    		return Color.FromArgb(255, gParameter - a, bParameter - b);
    	}
    }
}
