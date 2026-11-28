<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveEditCardLayout" Codebehind="Adaptivity_AdaptiveEditCardLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapCardView ID="CardViewAdaptiveEditCard" runat="server" DataSourceID="DataSourceEditingEditForm" KeyFieldName="EmployeeID">
    <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
    <Columns>
        <dx:BootstrapCardViewTextColumn FieldName="FirstName" />
        <dx:BootstrapCardViewTextColumn FieldName="LastName" />
        <dx:BootstrapCardViewTextColumn FieldName="Title" />
        <dx:BootstrapCardViewDateColumn FieldName="BirthDate" />
        <dx:BootstrapCardViewMemoColumn FieldName="Notes">
            <PropertiesMemoEdit Rows="4"></PropertiesMemoEdit>
        </dx:BootstrapCardViewMemoColumn>
    </Columns>
    <CardLayoutProperties>
        <Items>
            <dx:BootstrapCardViewCommandLayoutItem ShowEditButton="true" HorizontalAlign="Right" ColSpanSm="12" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" ColSpanSm="6" />
            <dx:BootstrapCardViewColumnLayoutItem ColumnName="Notes" ColSpanSm="12" />
        </Items>
    </CardLayoutProperties>
    <SettingsEditing>
        <FormLayoutProperties>
            <Items>
                <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" ColSpanSm="6" />
                <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" ColSpanSm="6"/>
                <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" ColSpanSm="6"/>
                <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" ColSpanSm="6"/>
                <dx:BootstrapCardViewColumnLayoutItem ColumnName="Notes" ColSpanSm="12"/>
                <dx:BootstrapEditModeCommandLayoutItem HorizontalAlign="Right" ColSpanSm="12"/>
            </Items>
        </FormLayoutProperties>
    </SettingsEditing>
    <SettingsPager ItemsPerPage="1" NumericButtonCount="4" EnableAdaptivity="true"></SettingsPager>
    <SettingsLayout CardColSpanMd="12" />
    <%--BeginHide--%>
    <CssClasses Control="grid-borderless" />
    <%--EndHide--%>
</dx:BootstrapCardView>
<%--BeginHide--%>
<demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
</demo:InMemoryDemoDataSource>
<ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Employees">
</ef:EntityDataSource>
<%--EndHide--%>
