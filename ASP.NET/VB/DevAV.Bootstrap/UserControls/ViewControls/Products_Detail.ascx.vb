Imports System
Imports System.Web
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.DevAV
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_ViewControls_Products_Detail
        Inherits DetailUserControl

        Protected ReadOnly Property SelectedProduct() As Product
            Get
                Return DataProvider.Products.FirstOrDefault(Function(p) p.Id = OwnerPage.SelectedItemID)
            End Get
        End Property
        Public ReadOnly Property ProductRating() As Decimal
            Get
                Return If(SelectedProduct IsNot Nothing, CDec(SelectedProduct.ConsumerRating), 0)
            End Get
        End Property

        Public Function GetImageSlideUrl(ByVal dataItem As Object) As String
            Return ResolveClientUrl(DataBinder.Eval(dataItem, "ImageUrl").ToString())
        End Function
        Public Overrides Sub Update()
            Dim product = SelectedProduct
            If product Is Nothing Then
                DetailsPageControl.Visible = False
                DetailsHeaderLabel.InnerHtml = "None"
                DetailsLeadEngineerText.InnerHtml = "None"
                DetailsSupportTechText.InnerHtml = "None"
                DetailsDescriptionText.InnerHtml = "None"
                DetailsImage.ImageUrl = String.Empty
            Else
                DetailsPageControl.Visible = True
                DetailsHeaderLabel.InnerHtml = HttpUtility.HtmlEncode(product.Name)
                DetailsLeadEngineerText.InnerHtml = HttpUtility.HtmlEncode(product.Engineer.FullName)
                DetailsSupportTechText.InnerHtml = HttpUtility.HtmlEncode(product.Support.FullName)
                DetailsDescriptionText.InnerHtml = HttpUtility.HtmlEncode(product.Description)
                DetailsImage.ImageUrl = DemoUtils.ImageLoader.ProductMainImageVirtPath(product.Id)
                ProductImageSlider.ImageSourceFolder = DemoUtils.ImageLoader.ProductThumbVirtPath(product.Id)
            End If
            SalesOpportunitiesChart.SelectedItemID = If(product IsNot Nothing, product.Id, DataProvider.emptyEntryID)
        End Sub

        Protected Sub ProductImageUpload_FileUploadComplete(ByVal sender As Object, ByVal e As FileUploadCompleteEventArgs)
            DemoUtils.ImageLoader.AddProductImage(SelectedProduct, e.UploadedFile.FileBytes)
        End Sub
    End Class
End Namespace
