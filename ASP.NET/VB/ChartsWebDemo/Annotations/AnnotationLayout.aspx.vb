Imports System
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Partial Public Class AnnotationLayout
        Inherits ChartBasePage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim annotation As ImageAnnotation = CType(WebChartControl1.AnnotationRepository.GetElementByName("Mars"), ImageAnnotation)
            annotation.Image.ImageUrl = "~/Content/Demo/Mars.png"
        End Sub
    End Class
End Namespace
