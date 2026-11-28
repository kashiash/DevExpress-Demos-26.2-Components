using DevExpress.Data.Filtering;
using DevExpress.Web.Demos;
using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_CustomFiltering : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(350);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800);
        }

        protected void CmbWithServerFiltering_CustomFiltering(object sender, DevExpress.Web.ListEditCustomFilteringEventArgs e) {
            string[] words = e.Filter.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string[] columns = new string[] { "CompanyName", "Country" };
            e.FilterExpression = GroupOperator.And(words.Select(w => 
                GroupOperator.Or(
                    columns.Select(c => 
                        new FunctionOperator(FunctionOperatorType.Contains, new OperandProperty(c), w)
                    )
                )
            )).ToString();
            e.CustomHighlighting = columns.ToDictionary(c => c, c => words);
        }
    }
}
