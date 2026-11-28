Imports DevExpress.Web.Demos
Imports System
Imports System.Globalization
Imports System.Threading
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxSpinEdit_Features
        Inherits Page

        Private ReadOnly Property CultureName() As String
            Get
                Return If(Request.Params("cult") = "it-IT", "it-IT", "en-US")
            End Get
        End Property
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            cmbCultureSelector.SelectedIndex = If(CultureName = "it-IT", 1, 0)
            cmbCultureSelector.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Overrides Sub InitializeCulture()

            Dim culture_Renamed As New CultureInfo(CultureName)
            Thread.CurrentThread.CurrentCulture = culture_Renamed
            Thread.CurrentThread.CurrentUICulture = culture_Renamed
        End Sub
    End Class
End Namespace
