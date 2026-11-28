Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Linq.Expressions
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.Data.Linq.Helpers
Imports System.Collections
Imports DevExpress.Data.Filtering
Imports DevExpress.Data.Linq

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_Toolbar
        Inherits System.Web.UI.Page

        Private Const DisplayAllRowsKey As String = "7B04DBE0-9B05-4D3A-97E0-1CA97F70C0F2"
        Protected Property RequireDisplayAllRows() As Boolean
            Get
                If Session(DisplayAllRowsKey) Is Nothing Then
                    Session(DisplayAllRowsKey) = True
                End If
                Return DirectCast(Session(DisplayAllRowsKey), Boolean)
            End Get
            Set(ByVal value As Boolean)
                Session(DisplayAllRowsKey) = value
            End Set
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            VerticalGrid.DataSource = GetHeadphones()
            VerticalGrid.DataBind()
        End Sub

        Protected Sub VerticalGrid_ToolbarItemClick(ByVal source As Object, ByVal e As ASPxGridToolbarItemClickEventArgs)
            Select Case e.Item.Name
                Case "All"
                    RequireDisplayAllRows = True
                    DisplayAllRows()
                    e.Handled = True
                Case "Distinct"
                    RequireDisplayAllRows = False
                    DisplayRowsWithDifferences()
                    e.Handled = True
            End Select
        End Sub

        Protected Function GetHeadphones() As IEnumerable(Of Headphone)
            Return HeadphonesDataProvider.SelectHeadphones().Take(2)
        End Function

        Protected Sub RefreshRowsVisibility()
            If RequireDisplayAllRows Then
                DisplayAllRows()
            Else
                DisplayRowsWithDifferences()
            End If
        End Sub
        Protected Sub DisplayAllRows()
            For Each row As VerticalGridRow In VerticalGrid.Rows
                row.Visible = True
            Next row
        End Sub
        Protected Sub DisplayRowsWithDifferences()
            For Each row In VerticalGrid.DataRows
                row.Visible = GetUniqueValuesForRow(row.FieldName).Count() > 1
            Next row
        End Sub
        Private Shared Converter As ICriteriaToExpressionConverter = New CriteriaToExpressionConverter()
        Private Function GetUniqueValuesForRow(ByVal fieldName As String) As IQueryable
            Dim query = GetHeadphones().AsQueryable().MakeSelect(Converter, New OperandProperty(fieldName))
            Dim queryExpression = Expression.Call(GetType(Queryable), "Distinct", New Type() { query.ElementType }, query.Expression)
            Return query.Provider.CreateQuery(queryExpression)
        End Function
    End Class
End Namespace
