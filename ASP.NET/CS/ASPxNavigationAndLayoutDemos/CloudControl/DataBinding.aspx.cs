using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class CloudControl_DataBinding : Page {
        protected void Page_Load(object sender, EventArgs e) {
            string sql = "select c.Name, c.Area, c.Population from countries AS c";
            if(FilterComboBox.SelectedItem.Value.ToString() != "")
                sql += " where " + FilterComboBox.SelectedItem.Value.ToString();
            CountriesDataSource.CommandText = sql;
            CloudControl.ValueField = ValueFieldComboBox.SelectedItem.Value.ToString();
            ValueFieldComboBox.Theme = DemoHelper.Instance.Theme;
            FilterComboBox.Theme = DemoHelper.Instance.Theme;
        }

        protected void CloudControl_ItemDataBound(object sender, CloudControlItemEventArgs e) {
            e.Item.Text = e.Item.Text.ToUpper();
        }
    }
}
