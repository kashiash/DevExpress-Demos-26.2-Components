Imports System
Imports System.IO
Imports System.Web
Imports System.Web.UI
Imports DevExpress.Security
Imports DevExpress.XtraGauges.Base

Namespace DevExpress.Web.Demos
    Partial Public Class StylesPage
        Inherits Page

        Protected ReadOnly Property GaugeContainer() As IGaugeContainer
            Get
                Return gaugeControl
            End Get
        End Property
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GaugeContainer.ForceClearOnRestore = True
            Dim stylesDir As String = MapPath("~/App_Data/Styles")
            Dim stylePath As String = MapPath(VirtualPathUtility.Combine("~/App_Data/Styles/", CStr(style.Value)))
            If SafePath.IsRooted(stylesDir, stylePath) AndAlso File.Exists(stylePath) Then
                GaugeContainer.RestoreLayoutFromXml(stylePath)
            End If
            style.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
