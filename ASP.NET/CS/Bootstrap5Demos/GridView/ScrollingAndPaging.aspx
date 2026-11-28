<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_ScrollingAndPaging" Codebehind="ScrollingAndPaging.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="VerticalScrolling">
        <dx:BootstrapGridView ID="GridVerticalScrolling" runat="server" AutoGenerateColumns="False" Width="100%"
            DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
            <Settings VerticalScrollableHeight="300" VerticalScrollBarMode="Auto" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="OrderID" Width="80" />
                <dx:BootstrapGridViewTextColumn FieldName="CustomerID" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="EmployeeID" Caption="Employee">
                    <PropertiesComboBox DataSourceID="EmployeesDataSource" ValueType="System.Int32" ValueField="EmployeeID" TextField="LastName" />
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" Width="100" />
                <dx:BootstrapGridViewTextColumn FieldName="Freight" Width="80" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipName" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCity" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCountry" />
                <%--EndCollapse--%>
            </Columns>            
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-xl-block" Ellipsis="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager PageSize="20" NumericButtonCount="6">
                <Summary Visible="false" />
                <PageSizeItemSettings Visible="true" ShowAllItem="true" />
            </SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HorizontalScrolling">
        <dx:BootstrapGridView ID="GridHorizontalScrolling" runat="server" AutoGenerateColumns="False" Width="100%"
            DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
            <Settings HorizontalScrollBarMode="Auto" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="OrderID" Width="90" />
                <dx:BootstrapGridViewTextColumn FieldName="CustomerID" Width="120" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="EmployeeID" Caption="Employee" Width="120">
                    <PropertiesComboBox DataSourceID="EmployeesDataSource" ValueType="System.Int32" ValueField="EmployeeID" TextField="LastName" />
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" Width="100" />
                <dx:BootstrapGridViewDateColumn FieldName="RequiredDate" Width="130" />
                <dx:BootstrapGridViewDateColumn FieldName="ShippedDate" Width="120" />
                <dx:BootstrapGridViewTextColumn FieldName="Freight" Width="90" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipName" Width="200" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCity" Width="100" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipRegion" Width="120" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipPostalCode" Width="140" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCountry" Width="120" />
                <%--EndCollapse--%>
            </Columns>            
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager PageSize="6" NumericButtonCount="6" />
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="VirtualScrolling">
        <dx:BootstrapGridView ID="GridVirtualScrolling" runat="server" AutoGenerateColumns="False" Width="100%" 
            DataSourceID="OrdersDataSource">
            <Settings VerticalScrollBarMode="Visible" VerticalScrollBarStyle="VirtualSmooth" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="OrderID" Width="80" />
                <dx:BootstrapGridViewTextColumn FieldName="CustomerID" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="EmployeeID" Caption="Employee">
                    <PropertiesComboBox DataSourceID="EmployeesDataSource" ValueType="System.Int32" ValueField="EmployeeID" TextField="LastName" />
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" Width="100" />
                <dx:BootstrapGridViewTextColumn FieldName="Freight" Width="80" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipName" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCity" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCountry" />
                <%--EndCollapse--%>
            </Columns>            
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager PageSize="20" NumericButtonCount="6" />            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="FixedColumns">
        <dx:BootstrapGridView ID="GridFixedColumns" runat="server" Width="100%"
            DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <Settings HorizontalScrollBarMode="Auto" />
            <CssClasses FixedColumn="bg-light text-body" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" Width="200" Fixed="true" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Width="250" Fixed="true" />
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="City" Width="130" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" Width="100" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="1" />
                <dx:BootstrapGridViewDataColumn FieldName="Address" Width="320" />
                <dx:BootstrapGridViewDataColumn FieldName="PostalCode" Width="150" />
                <dx:BootstrapGridViewDataColumn FieldName="Phone" Width="160" />
                <dx:BootstrapGridViewDataColumn FieldName="Fax" Width="160" />
                <%--EndCollapse--%>
            </Columns>            
            <%--BeginHide--%>            
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsBehavior AutoExpandAllGroups="true" />
            <SettingsPager PageSize="6" NumericButtonCount="6" />
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EndlessPaging">
        <dx:BootstrapGridView ID="GridEndlessPaging" runat="server" DataSourceID="OrdersDataSource" Width="100%" KeyFieldName="OrderID">
            <Settings ShowGroupPanel="true" VerticalScrollBarMode="Visible" VerticalScrollableHeight="300" />
            <SettingsPager Mode="EndlessPaging" PageSize="10" />
            <Columns>            
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="ShipName" Width="200" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCity" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipPostalCode" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCountry" />
                <dx:BootstrapGridViewTextColumn FieldName="Freight" />
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" />
                <dx:BootstrapGridViewDateColumn FieldName="ShippedDate" />
                <%--EndCollapse--%>
            </Columns>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Orders" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees" Select="it.EmployeeID, it.LastName" />
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
</asp:Content>
