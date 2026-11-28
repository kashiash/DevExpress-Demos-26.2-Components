using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class RatingControl_DataBinding : Page {
        protected decimal GetRatingValue(object value) {
            return value != null ? Decimal.Parse((string)value) : 0;
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
    }
}
