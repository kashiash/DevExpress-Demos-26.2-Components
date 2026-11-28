<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_ResponsiveLayout" Codebehind="Adaptivity_ResponsiveLayout.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapGridView ID="GridViewResponsiveLayout" runat="server"  DataSourceID="DataSourceResponsiveLayout" KeyFieldName="ProductID" EnableRowsCache="false">
    <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="true"></SettingsAdaptivity>
    <%--BeginCollapse--%>
    <Settings ShowFooter="true" />
    <SettingsDataSecurity AllowEdit="true" />
    <SettingsEditing Mode="EditForm"></SettingsEditing>            
    <CssClasses Row="grid-nowrap-row" Control="grid-borderless" />
    <%--EndCollapse--%>
    <Columns>
        <dx:BootstrapGridViewCommandColumn ShowEditButton="true" Width="50" AdaptivePriority="1" />
        <dx:BootstrapGridViewTextColumn FieldName="ProductName">
        </dx:BootstrapGridViewTextColumn>
        <dx:BootstrapGridViewTextColumn FieldName="QuantityPerUnit" AdaptivePriority="1" />
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice" Width="100px">
            <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                <ValidationSettings RequiredField-IsRequired="true" />
            </PropertiesSpinEdit>
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitsInStock" Width="110px">
            <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewCheckColumn FieldName="Discontinued" Width="100px" AdaptivePriority="2">
            <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
        </dx:BootstrapGridViewCheckColumn>
    </Columns>
    <%--BeginCollapse--%>
    <TotalSummary>
        <dx:ASPxSummaryItem SummaryType="Count" FieldName="ProductName" />
    </TotalSummary>
    <settingspager PageSize="16" NumericButtonCount="6">
        <PageSizeItemSettings Visible="true" Items="8,16,30,50,100" />
    </settingspager>
    <%--EndCollapse--%>
</dx:BootstrapGridView>
<%--BeginHide--%>
<demo:DemoDataSource runat="server" ID="DataSourceResponsiveLayout" IdentityKey="ProductID" DataSourceID="ProductsDataSource"></demo:DemoDataSource>
<ef:EntityDataSource runat="server" ID="ProductsDataSource"
    ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True"
    EntitySetName="Products">
</ef:EntityDataSource>
<ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
    EntitySetName="Categories"></ef:EntityDataSource>
<%--EndHide--%>
