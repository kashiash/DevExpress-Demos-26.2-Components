<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_RowCustomization" Codebehind="RowCustomization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="PreviewRow">
        <dx:BootstrapGridView ID="GridViewPreviewRow" runat="server" DataSourceID="EmployeesDataSource" 
            KeyFieldName="EmployeeID" PreviewFieldName="Notes">
            <Settings ShowPreview="True" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="HireDate" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager PageSize="5"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Striped">
        <dx:BootstrapGridView ID="GridViewStriped" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBootstrap Striped="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>            
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RowHotTrack">
        <dx:BootstrapGridView ID="GridViewRowHotTrack" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior EnableRowHotTrack="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CellMerging">
        <dx:BootstrapGridView ID="GridViewCellMerging" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowCellMerge="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="Country" SortIndex="0" SortOrder="Ascending" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers">
    </ef:EntityDataSource>
</asp:Content>
