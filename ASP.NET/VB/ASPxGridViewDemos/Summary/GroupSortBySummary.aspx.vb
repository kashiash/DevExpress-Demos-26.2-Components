Imports System
Imports System.Linq
Imports System.Collections.Generic
Imports System.Web.UI
Imports DevExpress.Data
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Summary_SoryBySummary
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                FillGroupSummarySortInfo(grid)
                grid.JSProperties("cpGroupInfoSortState") = SerializeGroupInfoSortState(grid.GroupSummarySortInfo.ToList())
            End If
        End Sub

        Protected Sub grid_CustomUnboundColumnData(ByVal sender As Object, ByVal e As ASPxGridViewColumnDataEventArgs)
            If e.Column.FieldName = "Total" Then
                Dim price As Decimal = CDec(e.GetListSourceFieldValue("UnitPrice"))
                Dim quantity As Integer = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"))
                e.Value = price * quantity
            End If
        End Sub

        Protected Sub grid_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim gridView = DirectCast(sender, ASPxGridView)
            If hiddenFieldState.Contains("GroupSummarySortState") AndAlso hiddenFieldState("GroupSummarySortState") IsNot Nothing Then
                RestoreGroupInfoSortState(gridView, hiddenFieldState("GroupSummarySortState").ToString())
            End If
        End Sub

        Protected Sub grid_AfterPerformCallback(ByVal sender As Object, ByVal e As ASPxGridViewAfterPerformCallbackEventArgs)
            If e.CallbackName = "SORT" Then
                Dim gridView = DirectCast(sender, ASPxGridView)
                FillGroupSummarySortInfo(gridView)
                gridView.JSProperties("cpGroupInfoSortState") = SerializeGroupInfoSortState(gridView.GroupSummarySortInfo.ToList())
            End If
        End Sub


        Public Sub AddGroupSummarySortInfo(ByVal gridView As ASPxGridView, ByVal sortColumnName As String, ByVal groupColumnName As String, ByVal sortOrder As DevExpress.Data.ColumnSortOrder)
            Dim sortInfo = New ASPxGroupSummarySortInfo()
            sortInfo.SortOrder = sortOrder

            sortInfo.SummaryItem = gridView.GroupSummary(sortColumnName)
            sortInfo.GroupColumn = groupColumnName
            gridView.GroupSummarySortInfo.AddRange(sortInfo)
        End Sub

        Public Sub FillGroupSummarySortInfo(ByVal gridView As ASPxGridView)
            gridView.GroupSummarySortInfo.Clear()
            Dim sortedColumns = gridView.GetSortedColumns()
            Dim groupedColumns = gridView.GetGroupedColumns()

            For Each sortColumn In sortedColumns
                If sortColumn.GroupIndex < 0 AndAlso gridView.GroupSummary(sortColumn.FieldName) IsNot Nothing Then
                    For Each groupColumn In groupedColumns
                        AddGroupSummarySortInfo(gridView, sortColumn.FieldName, groupColumn.FieldName, sortColumn.SortOrder)
                    Next groupColumn
                End If
            Next sortColumn
        End Sub

        Public Function SerializeGroupInfoSortState(ByVal sortInfo As List(Of ASPxGroupSummarySortInfo)) As String
            Dim serializedSortInfoValues As New List(Of String)()
            For Each item In sortInfo
                serializedSortInfoValues.Add(String.Format("{0},{1},{2}", item.GroupColumn, item.SummaryItem.FieldName, item.SortOrder))
            Next item
            Return String.Join("|", serializedSortInfoValues)
        End Function

        Public Sub RestoreGroupInfoSortState(ByVal gridView As ASPxGridView, ByVal serializedString As String)
            Dim serializedSortInfoCollection() As String = serializedString.Split(New Char() { "|"c }, StringSplitOptions.RemoveEmptyEntries)
            For i As Integer = 0 To serializedSortInfoCollection.Length - 1
                Dim serializedSortInfoParams() As String = serializedSortInfoCollection(i).Split(New Char() { ","c }, StringSplitOptions.RemoveEmptyEntries)
                If serializedSortInfoParams.Length > 2 Then
                    AddGroupSummarySortInfo(gridView, serializedSortInfoParams(1), serializedSortInfoParams(0),If(serializedSortInfoParams(2) = "Ascending", DevExpress.Data.ColumnSortOrder.Ascending, DevExpress.Data.ColumnSortOrder.Descending))
                End If
            Next i
        End Sub
    End Class
End Namespace
