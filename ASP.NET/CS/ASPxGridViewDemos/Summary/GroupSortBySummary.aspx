<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Summary_SoryBySummary" Codebehind="GroupSortBySummary.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxHiddenField runat="server" ID="hiddenFieldState" ClientInstanceName="hfState"></dx:ASPxHiddenField>
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="InvoicesDataSource"
        KeyFieldName="OrderID" OnCustomUnboundColumnData="grid_CustomUnboundColumnData" OnInit="grid_Init" OnAfterPerformCallback="grid_AfterPerformCallback" Width="100%">
        <ClientSideEvents BeginCallback="function (s, e) { hfState.Set('GroupSummarySortState', s.cpGroupInfoSortState); }" />
        <Columns>
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" GroupIndex="1" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" GroupIndex="0" />
            <dx:GridViewDataColumn FieldName="UnitPrice" />
            <dx:GridViewDataColumn FieldName="Quantity" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal" SortOrder="Ascending">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </GroupSummary>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
</asp:Content>
