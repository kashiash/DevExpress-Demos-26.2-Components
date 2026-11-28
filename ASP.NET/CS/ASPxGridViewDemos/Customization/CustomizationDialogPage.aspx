<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Customization_CustomizationDialogPage" Codebehind="CustomizationDialogPage.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Customization Dialog - ASP.NET GridView Control</title>
    <style>
        body, form {
            padding: 0;
            margin: 0;
            min-height: 200px;
            min-width: 150px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="ProductsDataSource" EnableRowsCache="false" Width="100%">
            <Columns>
                <dx:GridViewDataTextColumn FieldName="ProductName">
                    <Settings AutoFilterCondition="Contains" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" SortIndex="0" SortOrder="Ascending" AdaptivePriority="1">
                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueField="CategoryID" TextField="CategoryName" ValueType="System.Int32" />
                    <Settings AllowHeaderFilter="True" AllowAutoFilter="False" SortMode="DisplayText" />
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" AdaptivePriority="1" />
                <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" SortIndex="1" SortOrder="Ascending" Width="150">
                    <PropertiesSpinEdit DisplayFormatString="c" MinValue="0" MaxValue="60000" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn FieldName="UnitsInStock" Width="150">
                    <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataCheckColumn FieldName="Discontinued" GroupIndex="0" Width="150"/>
            </Columns>
            <Settings ShowFilterRow="true" ShowFilterRowMenu="true" ShowGroupPanel="true" UseFixedTableLayout="true" />
            <SettingsBehavior AutoExpandAllGroups="true" />
            <SettingsPager PageSize="20" NumericButtonCount="6" />
            <SettingsDataSecurity AllowInsert="false" AllowEdit="false" AllowDelete="false" />
            <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="true" />
            <SettingsCustomizationDialog Enabled="true" />
            <Toolbars>
                <dx:GridViewToolbar Position="Top" ItemAlign="Right">
                    <Items>
                        <dx:GridViewToolbarItem Command="ShowCustomizationDialog" />
                    </Items>
                </dx:GridViewToolbar>
            </Toolbars>
            <Styles>
                <Cell Wrap="False" />
            </Styles>
        </dx:ASPxGridView>
        <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
        <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
    </form>
</body>
</html>
