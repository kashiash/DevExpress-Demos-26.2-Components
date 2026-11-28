Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxComboBox_ItemAppearanceCustomization
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(310)
        End Sub
        Private Function GetItemTooltip(ByVal item As ListEditItem) As String
            Return String.Format("Country: {0}" & ControlChars.CrLf & "City: {1} " & ControlChars.CrLf & "Address: {2}", item.GetFieldValue("Country"), item.GetFieldValue("City"), item.GetFieldValue("Address"))
        End Function
        Protected Sub customersComboBox_ItemTextCellPrepared(ByVal sender As Object, ByVal e As ListBoxItemTextCellPreparedEventArgs)
            If e.Column.FieldName = "ContactName" Then
                Dim contactTitle As String = e.Item.GetFieldValue("ContactTitle").ToString()
                If contactTitle = "Owner" Then
                    e.TextCell.CssClass &= " owner"
                    e.TextCell.ToolTip = "Owner"
                End If
            End If
            If e.Column.FieldName = "Phone" Then
                e.TextCell.CssClass &= " phone"
            End If

        End Sub
        Protected Sub customersComboBox_ItemRowPrepared(ByVal sender As Object, ByVal e As ListBoxItemRowPreparedEventArgs)
            e.Row.ToolTip = GetItemTooltip(e.Item)
        End Sub
    End Class
End Namespace
