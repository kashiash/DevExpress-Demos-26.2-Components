<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Filtering_HeaderFilter" Codebehind="HeaderFilter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="hFModeCheckBox" runat="server" Checked="true" AutoPostBack="true" Text="Enable CheckedList mode" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" KeyFieldName="OrderID" DataSourceID="InvoicesDataSource" Width="100%"
        AutoGenerateColumns="false" OnBeforeHeaderFilterFillItems="grid_BeforeHeaderFilterFillItems" OnHeaderFilterFillItems="grid_HeaderFilterFillItems">
        <Columns>
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="Country" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataColumn FieldName="Quantity" />
            <dx:GridViewDataTextColumn FieldName="Discount">
                <PropertiesTextEdit DisplayFormatString="p0"/>
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                <FooterCellStyle ForeColor="Brown" />
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowFooter="true" ShowHeaderFilterButton="true" />
        <SettingsPopup>
            <HeaderFilter Height="200">
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
            </HeaderFilter>
        </SettingsPopup>
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </TotalSummary>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" 
        CommandText="SELECT c.CompanyName, i.OrderID, i.Country, i.City, i.UnitPrice, i.Quantity, i.Discount FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId ORDER BY c.CompanyName" />
</asp:Content>
