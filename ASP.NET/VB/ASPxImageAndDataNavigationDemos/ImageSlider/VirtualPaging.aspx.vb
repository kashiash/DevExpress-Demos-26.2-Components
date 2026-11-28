Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ImageSlider_VirtualPaging
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            ASPxImageSlider1.DataSource = ImageDataLargeRepository.GetData("~/App_Data/ImageGallery/cities.xml")
            ASPxImageSlider1.DataBind()
        End Sub
    End Class
End Namespace
