Imports System
Imports System.Web
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_Live
        Inherits Page

        Protected Function GetIconImageUrl(ByVal container As GridViewDataItemTemplateContainer) As String
            Dim quote As Quote = CType(grid.GetRow(container.VisibleIndex), Quote)
'#pragma warning disable DX0025 ' not a path (no path traversal)
            Return String.Format("Images/{0}{1}Theme.svg",If(quote.Change >= 0, "Up", "Down"),If(ASPxWebControl.GlobalTheme <> "Office365Dark", "Light", "Dark"))
'#pragma warning restore DX0025
        End Function

        Protected Function GetPercentageText(ByVal container As GridViewDataItemTemplateContainer) As String
            Dim quote As Quote = CType(grid.GetRow(container.VisibleIndex), Quote)
            Return HttpUtility.HtmlEncode(quote.Change.ToString("P"))
        End Function

    End Class
End Namespace
