<%@ Page Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Summary" Codebehind="Summary.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Summary">
        <dx:BootstrapCardView ID="CardViewSummary" runat="server" DataSourceID="InvoicesDataSource">
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="CompanyName" Caption="Company" />
                <dx:BootstrapCardViewTextColumn FieldName="Country" />
                <dx:BootstrapCardViewTextColumn FieldName="City" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="Quantity" />
                <dx:BootstrapCardViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="<b>{0:c}</b>" />
                </dx:BootstrapCardViewTextColumn>
            </Columns> 
            <Settings ShowSummaryPanel="true" />
            <TotalSummary>
                <dx:ASPxCardViewSummaryItem FieldName="Total" SummaryType="Sum" ValueDisplayFormat="<b>{0:c}</b>"/>
            </TotalSummary>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
            CommandText="SELECT c.CompanyName AS CompanyName, i.OrderID, i.Country, i.City, i.UnitPrice, i.Quantity, i.Discount FROM Invoices as i INNER JOIN Customers as c ON c.CustomerId = i.CustomerId" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
