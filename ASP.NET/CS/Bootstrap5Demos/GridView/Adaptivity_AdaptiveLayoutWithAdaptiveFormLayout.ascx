<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveLayoutWithAdaptiveFormLayout" Codebehind="Adaptivity_AdaptiveLayoutWithAdaptiveFormLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapGridView ID="GridViewAdaptiveLayoutWithAFL" runat="server"  DataSourceID="DataSourceAdaptiveLayoutWithFL" KeyFieldName="ProductID" EnableRowsCache="false">
    <SettingsAdaptivity AdaptivityMode="HideDataCellsWindowLimit" HideDataCellsAtWindowInnerWidth="1000">
        <AdaptiveDetailLayoutProperties>
            <Items>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Commands" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="ProductName" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="CategoryID" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="QuantityPerUnit" BeginRow="true" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="UnitsInStock" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="UnitPrice" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Discontinued" ColSpanSm="6" ColSpanXs="12"></dx:BootstrapGridViewColumnLayoutItem>
            </Items>
        </AdaptiveDetailLayoutProperties>
    </SettingsAdaptivity>
    <%--BeginCollapse--%>
    <Settings ShowFooter="true" ShowGroupPanel="true" />
    <SettingsDataSecurity AllowEdit="true" />
    <SettingsEditing Mode="EditForm"></SettingsEditing>            
    <%--EndCollapse--%>
    <%--BeginHide--%>
    <CssClasses Control="grid-borderless" />
    <%--EndHide--%>
    <Columns>
        <dx:BootstrapGridViewCommandColumn ShowEditButton="true" Width="50" Name="Commands" />
        <dx:BootstrapGridViewTextColumn FieldName="ProductName">
        </dx:BootstrapGridViewTextColumn>
        <dx:BootstrapGridViewComboBoxColumn FieldName="CategoryID" Caption="Category Name" GroupIndex="0" >
            <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
        </dx:BootstrapGridViewComboBoxColumn>
        <dx:BootstrapGridViewTextColumn FieldName="QuantityPerUnit"  />
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice" Width="100px">
            <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                <ValidationSettings RequiredField-IsRequired="true" />
            </PropertiesSpinEdit>
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitsInStock" Width="110px">
            <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewCheckColumn FieldName="Discontinued" Width="100px" >
            <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
        </dx:BootstrapGridViewCheckColumn>
    </Columns>
    <%--BeginCollapse--%>
    <TotalSummary>
        <dx:ASPxSummaryItem SummaryType="Count" FieldName="ProductName" />
    </TotalSummary>
    <settingspager PageSize="6" NumericButtonCount="6">
        <PageSizeItemSettings Visible="true" Items="2,6,12,20,50" />
    </settingspager>
    <%--EndCollapse--%>
</dx:BootstrapGridView>
<%--BeginHide--%>
<demo:DemoDataSource runat="server" ID="DataSourceAdaptiveLayoutWithFL" IdentityKey="ProductID" DataSourceID="ProductsDataSource"></demo:DemoDataSource>
<ef:EntityDataSource runat="server" ID="ProductsDataSource"
    ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True"
    EntitySetName="Products">
</ef:EntityDataSource>
<ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
    EntitySetName="Categories"></ef:EntityDataSource>
<%--EndHide--%>
