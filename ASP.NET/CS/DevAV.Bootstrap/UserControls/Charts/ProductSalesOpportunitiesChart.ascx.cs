using System;
using System.Collections.Generic;
using System.Drawing.Imaging;
using System.Linq;
using System.Web.UI;
using DevExpress.DevAV;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_Charts_ProductSalesOpportunitiesChart : UserControl {
        long selectedItemID = DataProvider.emptyEntryID;

        public long SelectedItemID {
            get { return selectedItemID; }
            set {
                selectedItemID = value;
                LoadChartData();
            }
        }
        public Product SelectedProduct { get { return DataProvider.Products.FirstOrDefault(p => p.Id == SelectedItemID); } }

        protected void LoadChartData() {
            var product = SelectedProduct;
            if(product != null)
                SalesOpportunitiesChart.DataSource = DataProvider.GetProductChartData(product);
        }
    }
}
