<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Adaptivity_CssAdaptivity" Codebehind="Adaptivity_CssAdaptivity.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapGridView ID="GridViewCssAdaptivity" runat="server"  DataSourceID="DataSourceCssAdaptivity" KeyFieldName="ProductID" EnableRowsCache="false">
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
        <dx:BootstrapGridViewTextColumn FieldName="QuantityPerUnit" >
            <CssClasses DataCell="d-none d-sm-table-cell icon-column" HeaderCell="d-none d-sm-table-cell" FooterCell="d-none d-sm-table-cell" />
        </dx:BootstrapGridViewTextColumn>
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice" Width="100px">
            <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                <ValidationSettings RequiredField-IsRequired="true" />
            </PropertiesSpinEdit>
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewSpinEditColumn FieldName="UnitsInStock" Width="110px">
            <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
        </dx:BootstrapGridViewSpinEditColumn>
        <dx:BootstrapGridViewCheckColumn FieldName="Discontinued" Width="100px">
            <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
            <CssClasses DataCell="d-none d-sm-table-cell" HeaderCell="d-none d-sm-table-cell" FooterCell="d-none d-sm-table-cell" />
        </dx:BootstrapGridViewCheckColumn>
    </Columns>
    <%--BeginCollapse--%>
    <TotalSummary>
        <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count"/>
    </TotalSummary>
    <settingspager PageSize="14" NumericButtonCount="6" >
        <PageSizeItemSettings Visible="true" Items="8,14,30,50,100" />
    </settingspager>
    <%--EndCollapse--%>
    <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-sm-block" />
</dx:BootstrapGridView>
<%--BeginHide--%>
<demo:DemoDataSource runat="server" ID="DataSourceCssAdaptivity" IdentityKey="ProductID" DataSourceID="ProductsDataSource"></demo:DemoDataSource>
<ef:EntityDataSource runat="server" ID="ProductsDataSource"
    ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
    EnableDelete="True" EnableInsert="True" EnableUpdate="True"
    EntitySetName="Products">
</ef:EntityDataSource>
<ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
    EntitySetName="Categories"></ef:EntityDataSource>
<%--EndHide--%>
