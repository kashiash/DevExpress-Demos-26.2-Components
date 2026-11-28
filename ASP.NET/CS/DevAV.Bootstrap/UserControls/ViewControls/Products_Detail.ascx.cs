using System;
using System.Web;
using System.Linq;
using System.Web.UI;
using DevExpress.DevAV;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_ViewControls_Products_Detail : DetailUserControl {
        protected Product SelectedProduct { get { return DataProvider.Products.FirstOrDefault(p => p.Id == OwnerPage.SelectedItemID); } }
        public Decimal ProductRating { get { return SelectedProduct != null ? (Decimal)SelectedProduct.ConsumerRating : 0; } }

        public string GetImageSlideUrl(object dataItem) {
            return ResolveClientUrl(DataBinder.Eval(dataItem, "ImageUrl").ToString());
        }
        public override void Update() {
            var product = SelectedProduct;
            if(product == null) {
                DetailsPageControl.Visible = false;
                DetailsHeaderLabel.InnerHtml = "None";
                DetailsLeadEngineerText.InnerHtml = "None";
                DetailsSupportTechText.InnerHtml = "None";
                DetailsDescriptionText.InnerHtml = "None";
                DetailsImage.ImageUrl = string.Empty;
            }
            else {
                DetailsPageControl.Visible = true;
                DetailsHeaderLabel.InnerHtml = HttpUtility.HtmlEncode(product.Name);
                DetailsLeadEngineerText.InnerHtml = HttpUtility.HtmlEncode(product.Engineer.FullName);
                DetailsSupportTechText.InnerHtml = HttpUtility.HtmlEncode(product.Support.FullName);
                DetailsDescriptionText.InnerHtml = HttpUtility.HtmlEncode(product.Description);
                DetailsImage.ImageUrl = DemoUtils.ImageLoader.ProductMainImageVirtPath(product.Id);
                ProductImageSlider.ImageSourceFolder = DemoUtils.ImageLoader.ProductThumbVirtPath(product.Id);
            }
            SalesOpportunitiesChart.SelectedItemID = product != null ? product.Id : DataProvider.emptyEntryID;
        }

        protected void ProductImageUpload_FileUploadComplete(object sender, FileUploadCompleteEventArgs e) {
            DemoUtils.ImageLoader.AddProductImage(SelectedProduct, e.UploadedFile.FileBytes);
        }
    }
}
