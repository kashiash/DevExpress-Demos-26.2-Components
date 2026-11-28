<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_ColumnCustomization" Codebehind="ColumnCustomization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ColumnMoving">
        <dx:BootstrapGridView ID="GridViewColumnMoving" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID" >
            <SettingsBehavior ProcessColumnMoveOnClient="true" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="HireDate" />
                <%--EndCollapse--%>
            </Columns>
            <%--BeginHide--%>
            <SettingsPager PageSize="5"></SettingsPager>
            <%--EndHide--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ColumnResizing">
        <dx:BootstrapGridView ID="GridViewColumnResizing" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowEllipsisInText="true" />
            <SettingsResizing ColumnResizeMode="NextColumn" />
            <Settings ColumnMinWidth="50" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <%--EndCollapse--%>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <SettingsPager PageSize="5" NumericButtonCount="6"></SettingsPager>
            <%--EndHide--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderBands">
        <dx:BootstrapGridView ID="GridViewHeaderBands" runat="server" AutoGenerateColumns="false" KeyFieldName="OrderID" 
            DataSourceID="InvoicesDataSource">
            <Columns>
                <dx:BootstrapGridViewTextColumn FieldName="Salesperson" Caption="Sales Person" />
                <dx:BootstrapGridViewBandColumn Caption="Order">
                    <Columns>
                        <dx:BootstrapGridViewBandColumn Caption="Company">
                            <Columns>
                                <dx:BootstrapGridViewTextColumn FieldName="CompanyName" Caption="Name" />
                                <dx:BootstrapGridViewTextColumn FieldName="Country" />
                                <dx:BootstrapGridViewTextColumn FieldName="Region" />
                            </Columns>
                        </dx:BootstrapGridViewBandColumn>
                        <dx:BootstrapGridViewDateColumn FieldName="OrderDate" Caption="Date" />
                        <dx:BootstrapGridViewBandColumn Caption="Product">
                            <Columns>
                                <dx:BootstrapGridViewTextColumn FieldName="ProductName" Caption="Name" />
                                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                                    <PropertiesTextEdit DisplayFormatString="c" /> 
                                </dx:BootstrapGridViewTextColumn>
                            </Columns>
                        </dx:BootstrapGridViewBandColumn>
                        <dx:BootstrapGridViewTextColumn FieldName="Quantity" Caption="Qty" />
                    </Columns>
                    <CssClasses HeaderCell="text-center"></CssClasses>
                </dx:BootstrapGridViewBandColumn>
            </Columns>
            <%--BeginCollapse--%>
            <Settings ShowGroupPanel="true" />
            <SettingsPager PageSize="5" NumericButtonCount="6"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataCellBands">
        <dx:BootstrapGridView ID="GridViewDataCellBands" runat="server" DataSourceID="HomesDataSource">
            <SettingsBehavior ColumnMoveMode="ThroughHierarchy" />
            <Columns>
                <dx:BootstrapGridViewImageColumn FieldName="PhotoUrl" Caption="Photo">
                    <PropertiesImage ImageWidth="220" />
                </dx:BootstrapGridViewImageColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Address">
                    <Columns>
                        <dx:BootstrapGridViewDataColumn FieldName="Features">
                            <Columns>
                                <dx:BootstrapGridViewDataColumn FieldName="Beds" />
                                <dx:BootstrapGridViewDataColumn FieldName="Baths" />
                                <dx:BootstrapGridViewDataColumn FieldName="HouseSize" />
                                <dx:BootstrapGridViewDataColumn FieldName="YearBuilt">
                                    <CssClasses DataCell="text-end" />
                                </dx:BootstrapGridViewDataColumn>
                            </Columns>
                        </dx:BootstrapGridViewDataColumn>
                        <dx:BootstrapGridViewSpinEditColumn FieldName="Price">
                            <PropertiesSpinEdit DisplayFormatString="c0" />
                            <CssClasses DataCell="fw-bold text-center" />
                        </dx:BootstrapGridViewSpinEditColumn>
                    </Columns>
                    <CssClasses DataCell="fw-bold" />
                </dx:BootstrapGridViewDataColumn>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager PageSize="2" NumericButtonCount="6"></SettingsPager>
            <CssClasses HeaderRow="text-center" />
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.Salesperson, i.Country, i.UnitPrice, i.Region, i.OrderDate, i.ProductName, i.Quantity FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" OrderBy="it.OrderDate">
    </ef:EntityDataSource>
    <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
</asp:Content>
