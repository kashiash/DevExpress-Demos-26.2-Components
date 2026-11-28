using System.Collections.Generic;
using System.Web;
using System.Web.SessionState;

namespace DevExpress.Web.Demos.Bootstrap {
    public class Country {
        public int CountryID { get; set; }
        public string CountryName { get; set; }
        public string IsoAlpha3Code { get; set; }
        public string Region { get; set; }
        public string Subregion { get; set; }
        internal void Assign(Country countryData) {
            CountryID = countryData.CountryID;
            CountryName = countryData.CountryName;
            IsoAlpha3Code = countryData.IsoAlpha3Code;
            Region = countryData.Region;
            Subregion = countryData.Subregion;
        }
    }

    public class CountryProvider {
        HttpSessionState Session {
            get { return HttpContext.Current.Session; }
        }

        const string CountryProviderSessionName = "DXCountryProviderData";

        public List<Country> GetCountries() {
            if(Session[CountryProviderSessionName] == null)
                Session[CountryProviderSessionName] = CreateCountryData();
            return (List<Country>)Session[CountryProviderSessionName];
        }

        List<Country> CreateCountryData() {
            List<Country> countries = new List<Country>();
            countries.Add(new Country() { CountryID = 1, CountryName = "Afghanistan", IsoAlpha3Code = "AFG", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 3, CountryName = "Albania", IsoAlpha3Code = "ALB", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 4, CountryName = "Algeria", IsoAlpha3Code = "DZA", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 6, CountryName = "Andorra", IsoAlpha3Code = "AND", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 7, CountryName = "Angola", IsoAlpha3Code = "AGO", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 10, CountryName = "Antigua and Barb.", IsoAlpha3Code = "ATG", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 11, CountryName = "Argentina", IsoAlpha3Code = "ARG", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 12, CountryName = "Armenia", IsoAlpha3Code = "ARM", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 15, CountryName = "Australia", IsoAlpha3Code = "AUS", Region = "Oceania", Subregion = "Australia and New Zealand" });
            countries.Add(new Country() { CountryID = 16, CountryName = "Austria", IsoAlpha3Code = "AUT", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 17, CountryName = "Azerbaijan", IsoAlpha3Code = "AZE", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 18, CountryName = "Bahamas", IsoAlpha3Code = "BHS", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 19, CountryName = "Bahrain", IsoAlpha3Code = "BHR", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 20, CountryName = "Bangladesh", IsoAlpha3Code = "BGD", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 21, CountryName = "Barbados", IsoAlpha3Code = "BRB", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 22, CountryName = "Belarus", IsoAlpha3Code = "BLR", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 23, CountryName = "Belgium", IsoAlpha3Code = "BEL", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 24, CountryName = "Belize", IsoAlpha3Code = "BLZ", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 25, CountryName = "Benin", IsoAlpha3Code = "BEN", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 27, CountryName = "Bhutan", IsoAlpha3Code = "BTN", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 28, CountryName = "Bolivia", IsoAlpha3Code = "BOL", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 29, CountryName = "Bosnia and Herz.", IsoAlpha3Code = "BIH", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 30, CountryName = "Botswana", IsoAlpha3Code = "BWA", Region = "Africa", Subregion = "Southern Africa" });
            countries.Add(new Country() { CountryID = 32, CountryName = "Brazil", IsoAlpha3Code = "BRA", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 34, CountryName = "Brunei", IsoAlpha3Code = "BRN", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 35, CountryName = "Bulgaria", IsoAlpha3Code = "BGR", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 36, CountryName = "Burkina Faso", IsoAlpha3Code = "BFA", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 37, CountryName = "Burundi", IsoAlpha3Code = "BDI", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 38, CountryName = "Cambodia", IsoAlpha3Code = "KHM", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 39, CountryName = "Cameroon", IsoAlpha3Code = "CMR", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 40, CountryName = "Canada", IsoAlpha3Code = "CAN", Region = "Americas", Subregion = "Northern America" });
            countries.Add(new Country() { CountryID = 43, CountryName = "Central African Rep.", IsoAlpha3Code = "CAF", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 44, CountryName = "Chad", IsoAlpha3Code = "TCD", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 45, CountryName = "Chile", IsoAlpha3Code = "CHL", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 46, CountryName = "China", IsoAlpha3Code = "CHN", Region = "Asia", Subregion = "Eastern Asia" });
            countries.Add(new Country() { CountryID = 47, CountryName = "Colombia", IsoAlpha3Code = "COL", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 48, CountryName = "Comoros", IsoAlpha3Code = "COM", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 49, CountryName = "Congo", IsoAlpha3Code = "COG", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 51, CountryName = "Costa Rica", IsoAlpha3Code = "CRI", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 52, CountryName = "Côte d'Ivoire", IsoAlpha3Code = "CIV", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 53, CountryName = "Croatia", IsoAlpha3Code = "HRV", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 54, CountryName = "Cuba", IsoAlpha3Code = "CUB", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 56, CountryName = "Cyprus", IsoAlpha3Code = "CYP", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 57, CountryName = "Czech Rep.", IsoAlpha3Code = "CZE", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 58, CountryName = "Dem. Rep. Congo", IsoAlpha3Code = "COD", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 59, CountryName = "Dem. Rep. Korea", IsoAlpha3Code = "PRK", Region = "Asia", Subregion = "Eastern Asia" });
            countries.Add(new Country() { CountryID = 60, CountryName = "Denmark", IsoAlpha3Code = "DNK", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 61, CountryName = "Djibouti", IsoAlpha3Code = "DJI", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 62, CountryName = "Dominica", IsoAlpha3Code = "DMA", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 63, CountryName = "Dominican Rep.", IsoAlpha3Code = "DOM", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 64, CountryName = "Ecuador", IsoAlpha3Code = "ECU", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 65, CountryName = "Egypt", IsoAlpha3Code = "EGY", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 66, CountryName = "El Salvador", IsoAlpha3Code = "SLV", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 67, CountryName = "Eq. Guinea", IsoAlpha3Code = "GNQ", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 68, CountryName = "Eritrea", IsoAlpha3Code = "ERI", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 69, CountryName = "Estonia", IsoAlpha3Code = "EST", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 70, CountryName = "Ethiopia", IsoAlpha3Code = "ETH", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 73, CountryName = "Fiji", IsoAlpha3Code = "FJI", Region = "Oceania", Subregion = "Melanesia" });
            countries.Add(new Country() { CountryID = 74, CountryName = "Finland", IsoAlpha3Code = "FIN", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 77, CountryName = "France", IsoAlpha3Code = "FRA", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 78, CountryName = "Gabon", IsoAlpha3Code = "GAB", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 79, CountryName = "Gambia", IsoAlpha3Code = "GMB", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 80, CountryName = "Georgia", IsoAlpha3Code = "GEO", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 81, CountryName = "Germany", IsoAlpha3Code = "DEU", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 82, CountryName = "Ghana", IsoAlpha3Code = "GHA", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 83, CountryName = "Greece", IsoAlpha3Code = "GRC", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 85, CountryName = "Grenada", IsoAlpha3Code = "GRD", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 87, CountryName = "Guatemala", IsoAlpha3Code = "GTM", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 89, CountryName = "Guinea", IsoAlpha3Code = "GIN", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 90, CountryName = "Guinea-Bissau", IsoAlpha3Code = "GNB", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 91, CountryName = "Guyana", IsoAlpha3Code = "GUY", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 92, CountryName = "Haiti", IsoAlpha3Code = "HTI", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 94, CountryName = "Honduras", IsoAlpha3Code = "HND", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 96, CountryName = "Hungary", IsoAlpha3Code = "HUN", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 97, CountryName = "Iceland", IsoAlpha3Code = "ISL", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 98, CountryName = "India", IsoAlpha3Code = "IND", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 100, CountryName = "Indonesia", IsoAlpha3Code = "IDN", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 101, CountryName = "Iran", IsoAlpha3Code = "IRN", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 102, CountryName = "Iraq", IsoAlpha3Code = "IRQ", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 103, CountryName = "Ireland", IsoAlpha3Code = "IRL", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 105, CountryName = "Israel", IsoAlpha3Code = "ISR", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 106, CountryName = "Italy", IsoAlpha3Code = "ITA", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 107, CountryName = "Jamaica", IsoAlpha3Code = "JAM", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 108, CountryName = "Japan", IsoAlpha3Code = "JPN", Region = "Asia", Subregion = "Eastern Asia" });
            countries.Add(new Country() { CountryID = 110, CountryName = "Jordan", IsoAlpha3Code = "JOR", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 111, CountryName = "Kazakhstan", IsoAlpha3Code = "KAZ", Region = "Asia", Subregion = "Central Asia" });
            countries.Add(new Country() { CountryID = 112, CountryName = "Kenya", IsoAlpha3Code = "KEN", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 113, CountryName = "Kiribati", IsoAlpha3Code = "KIR", Region = "Oceania", Subregion = "Micronesia" });
            countries.Add(new Country() { CountryID = 114, CountryName = "Korea", IsoAlpha3Code = "KOR", Region = "Asia", Subregion = "Eastern Asia" });
            countries.Add(new Country() { CountryID = 116, CountryName = "Kuwait", IsoAlpha3Code = "KWT", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 117, CountryName = "Kyrgyzstan", IsoAlpha3Code = "KGZ", Region = "Asia", Subregion = "Central Asia" });
            countries.Add(new Country() { CountryID = 118, CountryName = "Lao PDR", IsoAlpha3Code = "LAO", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 119, CountryName = "Latvia", IsoAlpha3Code = "LVA", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 120, CountryName = "Lebanon", IsoAlpha3Code = "LBN", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 121, CountryName = "Lesotho", IsoAlpha3Code = "LSO", Region = "Africa", Subregion = "Southern Africa" });
            countries.Add(new Country() { CountryID = 122, CountryName = "Liberia", IsoAlpha3Code = "LBR", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 123, CountryName = "Libya", IsoAlpha3Code = "LBY", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 124, CountryName = "Liechtenstein", IsoAlpha3Code = "LIE", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 125, CountryName = "Lithuania", IsoAlpha3Code = "LTU", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 126, CountryName = "Luxembourg", IsoAlpha3Code = "LUX", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 128, CountryName = "Macedonia", IsoAlpha3Code = "MKD", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 129, CountryName = "Madagascar", IsoAlpha3Code = "MDG", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 130, CountryName = "Malawi", IsoAlpha3Code = "MWI", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 131, CountryName = "Malaysia", IsoAlpha3Code = "MYS", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 132, CountryName = "Maldives", IsoAlpha3Code = "MDV", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 133, CountryName = "Mali", IsoAlpha3Code = "MLI", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 134, CountryName = "Malta", IsoAlpha3Code = "MLT", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 135, CountryName = "Marshall Is.", IsoAlpha3Code = "MHL", Region = "Oceania", Subregion = "Micronesia" });
            countries.Add(new Country() { CountryID = 136, CountryName = "Mauritania", IsoAlpha3Code = "MRT", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 137, CountryName = "Mauritius", IsoAlpha3Code = "MUS", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 138, CountryName = "Mexico", IsoAlpha3Code = "MEX", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 139, CountryName = "Micronesia", IsoAlpha3Code = "FSM", Region = "Oceania", Subregion = "Micronesia" });
            countries.Add(new Country() { CountryID = 140, CountryName = "Moldova", IsoAlpha3Code = "MDA", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 141, CountryName = "Monaco", IsoAlpha3Code = "MCO", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 142, CountryName = "Mongolia", IsoAlpha3Code = "MNG", Region = "Asia", Subregion = "Eastern Asia" });
            countries.Add(new Country() { CountryID = 143, CountryName = "Montenegro", IsoAlpha3Code = "MNE", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 145, CountryName = "Morocco", IsoAlpha3Code = "MAR", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 146, CountryName = "Mozambique", IsoAlpha3Code = "MOZ", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 147, CountryName = "Myanmar", IsoAlpha3Code = "MMR", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 150, CountryName = "Namibia", IsoAlpha3Code = "NAM", Region = "Africa", Subregion = "Southern Africa" });
            countries.Add(new Country() { CountryID = 151, CountryName = "Nauru", IsoAlpha3Code = "NRU", Region = "Oceania", Subregion = "Micronesia" });
            countries.Add(new Country() { CountryID = 152, CountryName = "Nepal", IsoAlpha3Code = "NPL", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 153, CountryName = "Netherlands", IsoAlpha3Code = "NLD", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 155, CountryName = "New Zealand", IsoAlpha3Code = "NZL", Region = "Oceania", Subregion = "Australia and New Zealand" });
            countries.Add(new Country() { CountryID = 156, CountryName = "Nicaragua", IsoAlpha3Code = "NIC", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 157, CountryName = "Niger", IsoAlpha3Code = "NER", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 158, CountryName = "Nigeria", IsoAlpha3Code = "NGA", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 161, CountryName = "Norway", IsoAlpha3Code = "NOR", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 162, CountryName = "Oman", IsoAlpha3Code = "OMN", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 163, CountryName = "Pakistan", IsoAlpha3Code = "PAK", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 164, CountryName = "Palau", IsoAlpha3Code = "PLW", Region = "Oceania", Subregion = "Micronesia" });
            countries.Add(new Country() { CountryID = 166, CountryName = "Panama", IsoAlpha3Code = "PAN", Region = "Americas", Subregion = "Central America" });
            countries.Add(new Country() { CountryID = 167, CountryName = "Papua New Guinea", IsoAlpha3Code = "PNG", Region = "Oceania", Subregion = "Melanesia" });
            countries.Add(new Country() { CountryID = 168, CountryName = "Paraguay", IsoAlpha3Code = "PRY", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 169, CountryName = "Peru", IsoAlpha3Code = "PER", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 170, CountryName = "Philippines", IsoAlpha3Code = "PHL", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 172, CountryName = "Poland", IsoAlpha3Code = "POL", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 173, CountryName = "Portugal", IsoAlpha3Code = "PRT", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 175, CountryName = "Qatar", IsoAlpha3Code = "QAT", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 176, CountryName = "Romania", IsoAlpha3Code = "ROU", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 177, CountryName = "Russia", IsoAlpha3Code = "RUS", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 178, CountryName = "Rwanda", IsoAlpha3Code = "RWA", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 182, CountryName = "Saint Lucia", IsoAlpha3Code = "LCA", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 183, CountryName = "Samoa", IsoAlpha3Code = "WSM", Region = "Oceania", Subregion = "Polynesia" });
            countries.Add(new Country() { CountryID = 184, CountryName = "San Marino", IsoAlpha3Code = "SMR", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 185, CountryName = "São Tomé and Principe", IsoAlpha3Code = "STP", Region = "Africa", Subregion = "Central Africa" });
            countries.Add(new Country() { CountryID = 186, CountryName = "Saudi Arabia", IsoAlpha3Code = "SAU", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 187, CountryName = "Senegal", IsoAlpha3Code = "SEN", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 188, CountryName = "Serbia", IsoAlpha3Code = "SRB", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 189, CountryName = "Seychelles", IsoAlpha3Code = "SYC", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 191, CountryName = "Sierra Leone", IsoAlpha3Code = "SLE", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 192, CountryName = "Singapore", IsoAlpha3Code = "SGP", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 194, CountryName = "Slovakia", IsoAlpha3Code = "SVK", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 195, CountryName = "Slovenia", IsoAlpha3Code = "SVN", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 196, CountryName = "Solomon Is.", IsoAlpha3Code = "SLB", Region = "Oceania", Subregion = "Melanesia" });
            countries.Add(new Country() { CountryID = 197, CountryName = "Somalia", IsoAlpha3Code = "SOM", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 199, CountryName = "South Africa", IsoAlpha3Code = "ZAF", Region = "Africa", Subregion = "Southern Africa" });
            countries.Add(new Country() { CountryID = 200, CountryName = "Spain", IsoAlpha3Code = "ESP", Region = "Europe", Subregion = "Southern Europe" });
            countries.Add(new Country() { CountryID = 201, CountryName = "Sri Lanka", IsoAlpha3Code = "LKA", Region = "Asia", Subregion = "Southern Asia" });
            countries.Add(new Country() { CountryID = 202, CountryName = "St. Kitts and Nevis", IsoAlpha3Code = "KNA", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 204, CountryName = "St. Vin. and Gren.", IsoAlpha3Code = "VCT", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 207, CountryName = "Sudan", IsoAlpha3Code = "SDN", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 208, CountryName = "Suriname", IsoAlpha3Code = "SUR", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 209, CountryName = "Swaziland", IsoAlpha3Code = "SWZ", Region = "Africa", Subregion = "Southern Africa" });
            countries.Add(new Country() { CountryID = 210, CountryName = "Sweden", IsoAlpha3Code = "SWE", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 211, CountryName = "Switzerland", IsoAlpha3Code = "CHE", Region = "Europe", Subregion = "Western Europe" });
            countries.Add(new Country() { CountryID = 212, CountryName = "Syria", IsoAlpha3Code = "SYR", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 214, CountryName = "Tajikistan", IsoAlpha3Code = "TJK", Region = "Asia", Subregion = "Central Asia" });
            countries.Add(new Country() { CountryID = 215, CountryName = "Tanzania", IsoAlpha3Code = "TZA", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 216, CountryName = "Thailand", IsoAlpha3Code = "THA", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 217, CountryName = "Timor-Leste", IsoAlpha3Code = "TLS", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 218, CountryName = "Togo", IsoAlpha3Code = "TGO", Region = "Africa", Subregion = "Western Africa" });
            countries.Add(new Country() { CountryID = 219, CountryName = "Tonga", IsoAlpha3Code = "TON", Region = "Oceania", Subregion = "Polynesia" });
            countries.Add(new Country() { CountryID = 220, CountryName = "Trinidad and Tobago", IsoAlpha3Code = "TTO", Region = "Americas", Subregion = "Caribbean" });
            countries.Add(new Country() { CountryID = 221, CountryName = "Tunisia", IsoAlpha3Code = "TUN", Region = "Africa", Subregion = "Northern Africa" });
            countries.Add(new Country() { CountryID = 222, CountryName = "Turkey", IsoAlpha3Code = "TUR", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 223, CountryName = "Turkmenistan", IsoAlpha3Code = "TKM", Region = "Asia", Subregion = "Central Asia" });
            countries.Add(new Country() { CountryID = 226, CountryName = "Uganda", IsoAlpha3Code = "UGA", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 227, CountryName = "Ukraine", IsoAlpha3Code = "UKR", Region = "Europe", Subregion = "Eastern Europe" });
            countries.Add(new Country() { CountryID = 228, CountryName = "United Arab Emirates", IsoAlpha3Code = "ARE", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 229, CountryName = "United Kingdom", IsoAlpha3Code = "GBR", Region = "Europe", Subregion = "Northern Europe" });
            countries.Add(new Country() { CountryID = 230, CountryName = "United States", IsoAlpha3Code = "USA", Region = "Americas", Subregion = "Northern America" });
            countries.Add(new Country() { CountryID = 231, CountryName = "Uruguay", IsoAlpha3Code = "URY", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 232, CountryName = "Uzbekistan", IsoAlpha3Code = "UZB", Region = "Asia", Subregion = "Central Asia" });
            countries.Add(new Country() { CountryID = 233, CountryName = "Vanuatu", IsoAlpha3Code = "VUT", Region = "Oceania", Subregion = "Melanesia" });
            countries.Add(new Country() { CountryID = 235, CountryName = "Venezuela", IsoAlpha3Code = "VEN", Region = "Americas", Subregion = "South America" });
            countries.Add(new Country() { CountryID = 236, CountryName = "Vietnam", IsoAlpha3Code = "VNM", Region = "Asia", Subregion = "South-Eastern Asia" });
            countries.Add(new Country() { CountryID = 239, CountryName = "Yemen", IsoAlpha3Code = "YEM", Region = "Asia", Subregion = "Western Asia" });
            countries.Add(new Country() { CountryID = 240, CountryName = "Zambia", IsoAlpha3Code = "ZMB", Region = "Africa", Subregion = "Eastern Africa" });
            countries.Add(new Country() { CountryID = 241, CountryName = "Zimbabwe", IsoAlpha3Code = "ZWE", Region = "Africa", Subregion = "Eastern Africa" });
            return countries;
        }
    }
}
