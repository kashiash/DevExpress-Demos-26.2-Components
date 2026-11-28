<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveEditFormLayout" Codebehind="Adaptivity_AdaptiveEditFormLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapGridView ID="GridViewAdaptiveEditForm" runat="server" DataSourceID="DataSourceEditingEditForm" 
    KeyFieldName="EmployeeID" EnableRowsCache="False" PreviewFieldName="Notes">
    <%--BeginCollapse--%>
    <Settings ShowPreview="true" />
    <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
    <SettingsBehavior AllowEllipsisInText="true" />
    <%--EndCollapse--%>
    <%--BeginHide--%>
    <CssClasses Control="grid-borderless" />
    <%--EndHide--%>
    <Columns>
        <dx:BootstrapGridViewCommandColumn ShowEditButton="true" Width="60px" />
        <dx:BootstrapGridViewTextColumn FieldName="FirstName" />
        <dx:BootstrapGridViewTextColumn FieldName="LastName" />
        <dx:BootstrapGridViewTextColumn FieldName="Title" />
        <dx:BootstrapGridViewDateColumn FieldName="BirthDate" Width="100px" />
        <dx:BootstrapGridViewMemoColumn FieldName="Notes" Visible="false">
            <PropertiesMemoEdit Rows="4"></PropertiesMemoEdit>
        </dx:BootstrapGridViewMemoColumn>
    </Columns>
    <SettingsEditing>
        <FormLayoutProperties>
            <Items>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="FirstName" ColSpanSm="6"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="LastName" ColSpanSm="6"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Title" ColSpanSm="6"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="BirthDate" ColSpanSm="6"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Notes" ColSpanSm="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapEditModeCommandLayoutItem HorizontalAlign="Right"></dx:BootstrapEditModeCommandLayoutItem>
            </Items>
        </FormLayoutProperties>
    </SettingsEditing>
</dx:BootstrapGridView>
<%--BeginHide--%>
<demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
</demo:InMemoryDemoDataSource>
<ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Employees">
</ef:EntityDataSource>
<%--EndHide--%>
