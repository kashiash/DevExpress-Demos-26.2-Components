using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class DataView_EnableCallback : Page {
        protected string sortField = "";
        protected bool sortDescending = false;

        protected void Page_Load(object sender, EventArgs e) {
            cbSortOrder.Theme = DemoHelper.Instance.Theme;
            cbSortField.Theme = DemoHelper.Instance.Theme;
            Utils.RegisterCssLink(this, "~/DataView/CSS/CustomCallback.css");
            dvHeadphones.DataSource = PrepareDataSource();
            dvHeadphones.DataBind();
        }

        public string SortColor(string parameter) {
            return this.sortField.Equals(parameter) ? "dvcSortColor" : "";
        }

        protected List<Headphone> PrepareDataSource() {
            this.sortField = (cbSortField.Value != null) ? cbSortField.Value.ToString() : "";
            this.sortDescending = cbSortOrder.SelectedIndex == 1;
            string sortOrder = sortDescending ? "DESC" : string.Empty;
            var dataSource = HeadphonesDataProvider.SelectHeadphones();
            if(!string.IsNullOrEmpty(this.sortField)) {
                if(sortOrder == "DESC")
                    dataSource = this.sortField == "Model" ?
                        dataSource.OrderByDescending(x => x.Model).ToList() :
                        dataSource.OrderByDescending(x => x.Price).ToList();
                else
                    dataSource = this.sortField == "Model" ?
                        dataSource.OrderBy(x => x.Model).ToList() :
                        dataSource.OrderBy(x => x.Price).ToList();
            }
            return dataSource;
        }
    }
}
