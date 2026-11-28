Imports System
Imports System.Xml
Imports System.Threading
Imports DevExpress.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Callback_Example
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)


            If IsCallback Then
                ' Intentionally pauses server-side processing,
                ' to demonstrate the Loading Panel functionality.    
                Thread.Sleep(500)
            End If
        End Sub

        Protected Sub ASPxCallback1_Callback(ByVal sender As Object, ByVal e As CallbackEventArgs)

            Dim xpath_Renamed As String = String.Format("//items/item[@newsID='{0}']", Convert.ToInt32(e.Parameter))
            Dim node As XmlNode = XmlDataSource1.GetXmlDocument().SelectSingleNode(xpath_Renamed)
            If node IsNot Nothing Then
                e.Result = node.Attributes("Description").Value
            End If
        End Sub
    End Class
End Namespace
