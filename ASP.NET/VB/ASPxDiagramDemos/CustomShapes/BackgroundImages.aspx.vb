Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class CustomShapes_BackgroundImages
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Diagram.Import(File.ReadAllText(MapPath("~/App_Data/diagram-hardware.json")))
            End If
        End Sub
    End Class
End Namespace
