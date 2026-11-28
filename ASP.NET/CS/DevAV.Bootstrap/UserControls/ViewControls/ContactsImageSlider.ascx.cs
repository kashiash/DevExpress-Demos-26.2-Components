using System;
using System.Linq;
using DevExpress.DevAV;
using DevExpress.Web;
using DevExpress.Web.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_ViewControls_ContactsImageSlider : DetailUserControl {
        protected Customer SelectedCustomer { get { return DataProvider.Customers.FirstOrDefault(c => c.Id == OwnerPage.SelectedItemID); } }

        public override void Update() {
            var customer = SelectedCustomer;
            if(customer != null)
                ImageSlider.DataSource = customer.Employees;
            ImageSlider.DataBind();
        }

        protected string GetThumbnailImageUrl(ImageSliderItemTemplateContainer container) {
            var customerEmployee = (CustomerEmployee)container.Item.DataItem;
            return ResolveClientUrl(DemoUtils.ImageLoader.CustomerEmployeeImageVirtPath(customerEmployee.Id));
        }
    }
}
