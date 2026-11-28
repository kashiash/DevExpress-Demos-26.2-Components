using System;
using System.Data;
using System.Collections.Generic;
using System.Web.UI;
using System.Linq;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Mvc;

namespace DevExpress.Web.Demos {
    public partial class GridEditing_CascadingComboBoxesBatch : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }

        protected void grid_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e) {
            ASPxGridView gridView = sender as ASPxGridView;
            if(e.Column.FieldName == "CityId") {
                ASPxComboBox cmbCity = (e.Editor as ASPxComboBox);
                cmbCity.Callback += cmbCity_OnCallback;
            }       
        }
        protected void FillCityCombo(ASPxComboBox cmb, string country) {
            cmb.DataSourceID = null;
            cmb.Items.Clear();

            if(!string.IsNullOrEmpty(country)) {
                cmb.DataSource = WorldCitiesDataProvider.GetCities(Convert.ToInt32(country));
                cmb.DataBindItems();
            }
        }
        void cmbCity_OnCallback(object source, CallbackEventArgsBase e) {
            FillCityCombo(source as ASPxComboBox, e.Parameter);
        }   
    }
}
