<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Data_Summaries_TotalSummary" Codebehind="TotalSummary.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="InvoicesDataSource" Width="100%">
        <Rows>
            <dx:VerticalGridTextRow FieldName="ProductName" />
            <dx:VerticalGridCategoryRow Caption="Company info">
                <Rows>
                    <dx:VerticalGridTextRow FieldName="CompanyName" />
                    <dx:VerticalGridTextRow FieldName="Address" />
                    <dx:VerticalGridTextRow FieldName="Country" />
                    <dx:VerticalGridTextRow FieldName="City" />
                </Rows>
            </dx:VerticalGridCategoryRow>
            <dx:VerticalGridCategoryRow Caption="Pricing">
                <Rows>
                    <dx:VerticalGridTextRow FieldName="UnitPrice">
                        <PropertiesTextEdit DisplayFormatString="c" />
                    </dx:VerticalGridTextRow>
                    <dx:VerticalGridTextRow FieldName="Quantity" />
                    <dx:VerticalGridTextRow FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                        <RecordStyle Font-Bold="true" />
                        <PropertiesTextEdit DisplayFormatString="c" />
                    </dx:VerticalGridTextRow>
                </Rows>
            </dx:VerticalGridCategoryRow>
        </Rows>
        <SettingsBehavior AllowRowExpanding="false" />
        <Settings ShowSummaryPanel="true" HorizontalScrollBarMode="Auto" HeaderAreaWidth="150" RecordWidth="150" ShowCategoryIndents="false" />
        <SettingsPager PageSize="10" EnableAdaptivity="true" />
        <TotalSummary>
            <dx:ASPxVerticalGridSummaryItem FieldName="Total" SummaryType="Sum" ValueDisplayFormat="<b>{0:c}</b>" />
        </TotalSummary>
    </dx:ASPxVerticalGrid>
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT c.CompanyName AS CompanyName, i.OrderID, i.Country, i.City, i.Address, i.PostalCode, i.ProductName, i.UnitPrice, i.Quantity, i.Discount FROM Invoices as i INNER JOIN Customers as c ON c.CustomerId = i.CustomerId" />
</asp:Content>
