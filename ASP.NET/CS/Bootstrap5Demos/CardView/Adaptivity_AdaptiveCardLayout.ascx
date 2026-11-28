<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveCardLayout" Codebehind="Adaptivity_AdaptiveCardLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapCardView ID="CardViewAdaptiveCard" runat="server" DataSourceID="DataSourceEditingEditForm" KeyFieldName="EmployeeID">
    <Columns>
        <dx:BootstrapCardViewTextColumn FieldName="FirstName" />
        <dx:BootstrapCardViewTextColumn FieldName="LastName" />
        <dx:BootstrapCardViewTextColumn FieldName="Title" />
        <dx:BootstrapCardViewDateColumn FieldName="BirthDate" />
        <dx:BootstrapCardViewMemoColumn FieldName="Notes" />
    </Columns>
    <CardLayoutProperties>
        <Items>
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="Notes" ColSpanSm="12" />
        </Items>
    </CardLayoutProperties>    
    <SettingsPager ItemsPerPage="1" NumericButtonCount="4" EnableAdaptivity="true"></SettingsPager>
    <SettingsLayout CardColSpanMd="12" />
    <%--BeginHide--%>
    <CssClasses Control="grid-borderless" />
    <%--EndHide--%>
</dx:BootstrapCardView>
<%--BeginHide--%>
<demo:DemoDataSource runat="server" ID="DataSourceEditingEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
</demo:DemoDataSource>
<ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees">
</ef:EntityDataSource>
<%--EndHide--%>
