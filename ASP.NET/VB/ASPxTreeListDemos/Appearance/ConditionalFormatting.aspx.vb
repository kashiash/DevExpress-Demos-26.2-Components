Imports System
Imports System.Drawing
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxTreeList

Namespace DevExpress.Web.Demos
    Partial Public Class Appearance_ConditionalFormatting
        Inherits Page

        Private ReadOnly Property IsDarkTheme() As Boolean
            Get
                Return ASPxWebControl.GlobalTheme = "Office365Dark"
            End Get
        End Property
        Protected Sub treeList_HtmlRowPrepared(ByVal sender As Object, ByVal e As TreeListHtmlRowEventArgs)
            If Object.Equals(e.GetValue("Location"), "Monterey") Then
                e.Row.BackColor = If((Not IsDarkTheme), Color.FromArgb(211, 235, 183), Color.DarkGreen)
            End If
        End Sub

        Protected Sub treeList_HtmlDataCellPrepared(ByVal sender As Object, ByVal e As TreeListHtmlDataCellEventArgs)
            If e.Column.Name = "budget" Then
                Dim value As Decimal = CDec(e.CellValue)
                e.Cell.BackColor = GetBudgetColor(value)
                If value > 1000000D Then
                    e.Cell.Font.Bold = True
                End If
            End If
        End Sub

        Private Function GetBudgetColor(ByVal value As Decimal) As Color
            Dim coeff As Decimal = value / 1000 - 22
            Dim a As Integer = If((Not IsDarkTheme), CInt((0.02165D * coeff)), CInt((0.04D * coeff)))
            Dim b As Integer = If((Not IsDarkTheme), CInt((0.09066D * coeff)), 0)
            Dim gParameter = If((Not IsDarkTheme), 235, 140)
            Dim bParameter = If((Not IsDarkTheme), 177, 0)
            Return Color.FromArgb(255, gParameter - a, bParameter - b)
        End Function
    End Class
End Namespace
