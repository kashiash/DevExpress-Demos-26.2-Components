using System;
using System.Data;
using System.Web.UI;
using DevExpress.Web;
using System.Linq;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_ClientAPI : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(240);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(650);
            if (!IsPostBack) {
                CmbCountry.Value = "Mexico";
                FillCityCombo("Mexico");
            }
        }
        protected void CmbCity_Callback(object source, CallbackEventArgsBase e) {
            FillCityCombo(e.Parameter);
        }

        protected void FillCityCombo(string countryName) {
            if (string.IsNullOrEmpty(countryName)) return;

            using(var context = new WorldCitiesContext()) {
                var country = context.Countries.SingleOrDefault(c => c.CountryName == countryName);
                CmbCity.DataSource = context.Cities.Where(c => c.Country.CountryName == countryName).OrderBy(c => c.CityName).ToList();
                CmbCity.DataBind();
                CmbCity.Value = country.City.CityName;
            }
        }
    }
}
