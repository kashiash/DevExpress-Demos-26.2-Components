using System;
using System.Data;
using System.Collections.Generic;
using System.Web.UI;
using System.Linq;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Mvc;

namespace DevExpress.Web.Demos {
    public partial class GridEditing_CascadingComboBoxes : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!IsPostBack)
                grid.StartEdit(3);
        }

        protected void grid_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e) {
            ASPxGridView gridView = sender as ASPxGridView;
            if(gridView.IsEditing && e.Column.FieldName == "CityId") {
                ASPxComboBox comboboxCity = e.Editor as ASPxComboBox;
                comboboxCity.Callback += cmbCity_OnCallback;
                var currentCountry = gridView.GetRowValues(e.VisibleIndex, "CountryId");
                if(hasValidationErrors)
                    FillCityCombo(comboboxCity, lastValidCountry);
                else 
                    if(e.KeyValue != DBNull.Value && e.KeyValue != null && currentCountry != null && currentCountry != DBNull.Value) {
                        FillCityCombo(comboboxCity, currentCountry.ToString());
                    }
                    else {
                        comboboxCity.DataSourceID = null;
                        comboboxCity.Items.Clear();
                    }
            }
        }
        protected void FillCityCombo(ASPxComboBox cmb, string country) {
            if(string.IsNullOrEmpty(country)) return;

            cmb.DataSourceID = null;
            cmb.DataSource = WorldCitiesDataProvider.GetCities(Convert.ToInt32(country));
            cmb.DataBindItems();
        }
        void cmbCity_OnCallback(object source, CallbackEventArgsBase e) {
            FillCityCombo(source as ASPxComboBox, e.Parameter);
        }

        string lastValidCountry = null;
        bool hasValidationErrors = false;
        protected void grid_RowValidating(object sender, DevExpress.Web.Data.ASPxDataValidationEventArgs e) {
            string newCustomerName = e.NewValues["CustomerName"].ToString();
            if(newCustomerName.Split(new string[] { " " }, StringSplitOptions.RemoveEmptyEntries).Length != 2) {
                e.Errors[(sender as ASPxGridView).Columns["CustomerName"]] = "The customer name should be in the following format: <First Name> <Last Name>";
                hasValidationErrors = true;
                lastValidCountry = e.NewValues["CountryId"].ToString();
            }
        }
    }
}
