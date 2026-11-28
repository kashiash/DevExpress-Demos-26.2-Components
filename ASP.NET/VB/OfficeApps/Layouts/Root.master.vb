Imports System
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Layout_Root
        Inherits System.Web.UI.MasterPage

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            RootStyles.Href = Utils.GetResourceWithVersionSuffix("~/Content/Styles/styles.css")
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If TypeOf Page Is PageBase AndAlso Not(TryCast(Page, PageBase)).UseResourceManager Then
                Return
            End If

            Dim styleSheetManager As New ASPxStyleSheetManager()
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.CardView})
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.Editors})
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.Grid})
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.HtmlEditor})
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.NavigationAndLayout})
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.Scheduling})
            styleSheetManagerPlaceHolder.Controls.Add(styleSheetManager)

            Dim scriptManager As New ASPxScriptManager()
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.CardView})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.Editors})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.Grid})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.HtmlEditor})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.NavigationAndLayout})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.Scheduling})
            styleSheetManagerPlaceHolder.Controls.Add(scriptManager)
        End Sub
    End Class
End Namespace
