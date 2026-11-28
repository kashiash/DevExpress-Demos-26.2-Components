Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class NavBar_DataBinding
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500)
            XmlDataSource1.XPath = CStr(ddlXPath.SelectedItem.Value)
            lblXPath.Text = XmlDataSource1.XPath
            ddlXPath.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
