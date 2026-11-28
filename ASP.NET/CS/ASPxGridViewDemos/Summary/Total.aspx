<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Summary_Total" Codebehind="Total.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="InvoicesDataSource"
        KeyFieldName="OrderID" OnCustomUnboundColumnData="grid_CustomUnboundColumnData"
        Width="100%" AutoGenerateColumns="false">
        <Columns>
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" />
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataColumn FieldName="Quantity" Name="Quantity" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                <FooterCellStyle ForeColor="Brown" />
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowFooter="true" />
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
            <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Min" />
            <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Average" />
            <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Max" />
        </TotalSummary>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" 
        CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
</asp:Content>
