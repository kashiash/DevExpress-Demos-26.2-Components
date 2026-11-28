<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_ConditionalFormatting" Codebehind="ConditionalFormatting.aspx.cs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CardFormatting">
        <dx:BootstrapCardView ID="CardViewCardFormatting" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice" >
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapCardViewSpinEditColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:CardViewFormatConditionHighlight FieldName="Discount" Expression="[Discount] > 0" Format="GreenFillWithDarkGreenText" ApplyToCard="true" />
                <dx:CardViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText"  ApplyToCard="true" />
            </FormatConditions>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="8" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />            
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemFormatting">
        <dx:BootstrapCardView ID="CardViewItemFormatting" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapCardViewColumn FieldName="Freight" SortOrder="Descending" Visible="false" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice" >
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapCardViewSpinEditColumn>
                <dx:BootstrapCardViewColumn FieldName="Quantity" />
                <dx:BootstrapCardViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:CardViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText" />
                <dx:CardViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="ItalicText" />
                <dx:CardViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="RedText" />
                <dx:CardViewFormatConditionIconSet FieldName="Quantity" Format="Ratings4" />
                <dx:CardViewFormatConditionIconSet FieldName="Total" Format="Arrows5Colored" />
            </FormatConditions>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="8" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />            
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
</asp:Content>
