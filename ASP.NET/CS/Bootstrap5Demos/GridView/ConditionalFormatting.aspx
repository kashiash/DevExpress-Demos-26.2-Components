<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_ConditionalFormatting" Codebehind="ConditionalFormatting.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="RowFormatting">
        <dx:BootstrapGridView ID="GridViewRowFormatting" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapGridViewDataColumn FieldName="Freight" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice" >
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:GridViewFormatConditionHighlight FieldName="Discount" Expression="[Discount] > 0" Format="GreenFillWithDarkGreenText" ApplyToRow="true" />
                <dx:GridViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText"  ApplyToRow="true" />
            </FormatConditions>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CellFormatting">
        <dx:BootstrapGridView ID="GridViewCellFormatting" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapGridViewDataColumn FieldName="Freight" SortOrder="Descending" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice" >
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:GridViewFormatConditionHighlight FieldName="Discount" Expression="[Discount] > 0" Format="GreenFillWithDarkGreenText" />
                <dx:GridViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText" />
                <dx:GridViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="ItalicText" />
                <dx:GridViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="RedText" />
                <dx:GridViewFormatConditionColorScale FieldName="Quantity" Format="BlueWhiteRed" />
                <dx:GridViewFormatConditionIconSet FieldName="Quantity" Format="Ratings4" />
                <dx:GridViewFormatConditionIconSet FieldName="Total" Format="Arrows5Colored" />
            </FormatConditions>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
</asp:Content>
