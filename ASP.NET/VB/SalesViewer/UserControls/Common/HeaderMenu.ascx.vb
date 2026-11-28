Imports System
Imports System.Web.UI
Imports MenuItem = DevExpress.Web.MenuItem

Namespace DevExpress.Web.Demos
    Partial Public Class HeaderMenu
        Inherits UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            mainMenu.DataBind()
            If mainMenu.SelectedItem IsNot Nothing AndAlso (Not mainMenu.RootItem.Equals(mainMenu.SelectedItem.Parent)) Then
                mainMenu.SelectedItem.Parent.Text = String.Format("{0}: {1}", mainMenu.SelectedItem.Parent, mainMenu.SelectedItem.Text)
            End If

            Dim helpMenuItem As MenuItem = mainMenu.Items.Add("?", "helpMenuItem")
            helpMenuItem.ItemStyle.CssClass = "helpMenuItem"
        End Sub
    End Class
End Namespace
