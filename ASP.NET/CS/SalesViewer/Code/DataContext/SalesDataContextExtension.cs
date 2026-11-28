using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.Entity;
using System.Data.Linq;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using DevExpress.Internal;

namespace DataContext {
    public partial class SalesContext {

        public static bool IsDatabasePopulated() {
            using(var dataContext = new SalesContext())
                return dataContext.IsDatabaseTablesPopulated();
        }
        public static void PopulateDatabaseIfNecessary() {
            if(!IsDatabasePopulated()) {
                DataGenerator dataGenerator = new DataGenerator((percentage) => {
                    DatabasePopulatingProgressPercentValue = percentage;
                });
                dataGenerator
                    .MapTableToSeedMethod(c => c.Regions, d => d.CreateRegions())
                    .MapTableToSeedMethod(c => c.Cities, d => d.CreateCities())
                    .MapTableToSeedMethod(c => c.Channels, d => d.CreateChannels())
                    .MapTableToSeedMethod(c => c.Sectors, d => d.CreateSectors())
                    .MapTableToSeedMethod(c => c.Contacts, d => d.CreateContacts())
                    .MapTableToSeedMethod(c => c.Customers, d => d.CreateCustomers())
                    .MapTableToSeedMethod(c => c.Plants, d => d.CreatePlants())
                    .MapTableToSeedMethod(c => c.Products, d => d.CreateProducts())
                    .MapTableToSeedMethod(c => c.Sales, d => d.CreateSales())
                    .Generate();
            }
        }
        public static int DatabasePopulatingProgressPercentValue { get; private set; }

        bool IsDatabaseTablesPopulated() {
            bool hasAnyData = Regions.Any() && Cities.Any() && Channels.Any() && Sectors.Any() && Contacts.Any() &&
                    Customers.Any() && Plants.Any() && Products.Any() && Sales.Any();
            return hasAnyData && Sales.Any(s => s.SaleDate.Year == DateTime.Today.Year);
        }
    }
}
