Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ImageSlider_BinaryImage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            cbFiltering.Theme = DemoHelper.Instance.Theme
            If cbFiltering.SelectedIndex <> 0 Then
                ImagesDataSource.Where = String.Format("it.CategoryID = {0}", cbFiltering.Value)
            End If
        End Sub
    End Class
End Namespace
