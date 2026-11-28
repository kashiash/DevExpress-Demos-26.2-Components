using DevExpress.Data.Filtering;
using DevExpress.Data.Filtering.Helpers;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Filtering_FilterBuilderCustomFunctions : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            IsSalesDiscountFunction.Register();
            DoesNotBeginWithFunction.Register();
            IsWeekendFunction.Register();
        }
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400);

            if(!IsPostBack) {
                grid.DataBind();
                grid.FilterExpression = "IsSalesDiscount([Discount])";
            }
        }
        protected void grid_FilterControlOperationVisibility(object sender, FilterControlOperationVisibilityEventArgs e) {
            if(e.PropertyInfo.PropertyName == "Discount" && e.FunctionType == FunctionOperatorType.Custom && e.CustomFunctionName == "IsSalesDiscount")
                e.Visible = true;

            if(e.PropertyInfo.PropertyName == "ProductName" || e.PropertyInfo.PropertyName == "Country") {
                List<ClauseType> availableOperators = new List<ClauseType>() { ClauseType.BeginsWith, ClauseType.Contains, ClauseType.DoesNotContain, ClauseType.Like };
                if(availableOperators.Contains(e.Operation) || (e.FunctionType == FunctionOperatorType.Custom && e.CustomFunctionName == "DoesNotBeginWith"))
                    e.Visible = true;
                else
                    e.Visible = false;
            }

            if(e.PropertyInfo.PropertyName == "OrderDate" && e.FunctionType == FunctionOperatorType.Custom && e.CustomFunctionName == "IsWeekend")
                e.Visible = true;
        }
        protected void grid_DataBinding(object sender, EventArgs e) {
            ((ASPxGridView)sender).DataSource = NorthwindDemoDataProvider.GetInvoices();
        }
    }
}
