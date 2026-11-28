<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveCardsLayout" Codebehind="Adaptivity_AdaptiveCardsLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapCardView ID="CardViewAdaptiveCards" runat="server" DataSourceID="DataSourceEditingEditForm" KeyFieldName="EmployeeID">
    <SettingsLayout CardColSpanMd="4" CardColSpanSm="6" />
    <Columns>
        <dx:BootstrapCardViewTextColumn FieldName="FirstName" />
        <dx:BootstrapCardViewTextColumn FieldName="LastName" />
        <dx:BootstrapCardViewTextColumn FieldName="Title" />
        <dx:BootstrapCardViewDateColumn FieldName="BirthDate" />
    </Columns>
    <SettingsPager ItemsPerPage="6" NumericButtonCount="4" EnableAdaptivity="true"></SettingsPager>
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
