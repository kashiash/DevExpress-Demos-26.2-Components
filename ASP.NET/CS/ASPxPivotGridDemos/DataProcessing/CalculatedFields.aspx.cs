using System;
using System.Web.UI;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class CalculatedFieldsDemo : Page {

        protected void Page_Load(object sender, EventArgs e) {
            fieldSalesPerson.DataBinding = new DevExpress.Web.ASPxPivotGrid.ExpressionDataBinding(
                salesPersonFormat.SelectedItem.Value.ToString());
            fieldOrderAmount.DataBinding = new DevExpress.Web.ASPxPivotGrid.ExpressionDataBinding(
                orderAmountRule.SelectedItem.Value.ToString());
            salesPersonFormat.Theme = DemoHelper.Instance.Theme;
            orderAmountRule.Theme = DemoHelper.Instance.Theme;
        }
        protected void pivotGrid_CustomCellDisplayText(object sender, PivotCellDisplayTextEventArgs e) {
            if(object.ReferenceEquals(e.DataField, fieldPercent)) {
                PivotGridField orderAmountField = fieldOrderAmount;
                object orderAmount = e.GetCellValue(orderAmountField);
                if(orderAmount == null) return;
                decimal grandTotalOrderAmount = (decimal)e.GetRowGrandTotal(orderAmountField);
                if(grandTotalOrderAmount == 0) return;
                decimal perc = (decimal)orderAmount / grandTotalOrderAmount;
                e.DisplayText = string.Format("{0:p}", perc);
            }
            //The Bonus Amount field displays 15% if the order amount is greater than $50,000, or 10% of the amount is less.
            if(object.ReferenceEquals(e.DataField, fieldBonusAmount)) {
                PivotGridField orderAmountField = fieldOrderAmount;
                object orderAmount = e.GetCellValue(orderAmountField);
                double perc = orderAmount != null && (decimal)orderAmount > 50000 ? 0.15 : 0.1;
                e.DisplayText = e.RowValueType == DevExpress.XtraPivotGrid.PivotGridValueType.Value ? string.Format("{0:p}", perc) : "";
            }

        }

        protected void pivotGrid_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e) {
            pivotGrid.DataBind();
        }
    }
}
