<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_AdaptiveLayout" Codebehind="Adaptivity_AdaptiveLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapGridView ID="GridViewAdaptiveLayout" runat="server"  DataSourceID="DataSourceAdaptiveLayout" KeyFieldName="ProductID" EnableRowsCache="false">
    <SettingsAdaptivity AdaptivityMode="HideDataCellsWindowLimit" HideDataCellsAtWindowInnerWidth="600" AdaptiveDetailColumnCount="1" />
    <%--BeginCollapse--%>
    <Settings ShowFooter="true" />
    <SettingsDataSecurity AllowEdit="true" />
    <SettingsEditing Mode="EditForm"></SettingsEditing>            
    <%--EndCollapse--%>
    <%--BeginHide--%>
    <CssClasses Control="grid-borderless" />
    <%--EndHide--%>
    <Columns>
        <dx:BootstrapGridViewCommandColumn ShowEditButton="true" Width="50" />
        <dx:BootstrapGridViewTextColumn FieldName="ProductName">
        </dx:BootstrapGridViewTextColumn>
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
    <settingspager PageSize="9" NumericButtonCount="6">
        <PageSizeItemSettings Visible="true" Items="2,9,15,30,50" />
    </settingspager>
    <%--EndCollapse--%>
</dx:BootstrapGridView>
<%--BeginHide--%>
<demo:DemoDataSource runat="server" ID="DataSourceAdaptiveLayout" IdentityKey="ProductID" DataSourceID="ProductsDataSource"></demo:DemoDataSource>
<ef:EntityDataSource runat="server" ID="ProductsDataSource"
    ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True"
    EntitySetName="Products">
</ef:EntityDataSource>
<ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
    EntitySetName="Categories"></ef:EntityDataSource>
<%--EndHide--%>
