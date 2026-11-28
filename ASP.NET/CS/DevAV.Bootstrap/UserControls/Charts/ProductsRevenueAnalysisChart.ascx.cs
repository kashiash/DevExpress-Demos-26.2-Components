using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_RevenueAnalisysChart : ViewUserControl {
        public bool UseFilter { get; set; }
        public string FilterExpression { get { return UseFilter ? Filter.GetExpression(false) : string.Empty; } }

        protected void Page_Load(object sender, EventArgs e) {
            RevenueAnalysisChart.DataSource = DataProvider.GetRevenueAnalisysData(FilterExpression);
        }
        public override void Update() {
        }
    }
}
