<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Selection_MultipleCellSelection" Codebehind="MultipleCellSelection.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <script>
        function onSpreadsheetInit(s, e) {
            var statusBarHeight = document.getElementsByClassName('statusbar')[0].clientHeight;            
            s.SetHeight(grid.GetHeight() - statusBarHeight);
        }
    </script>
    <dx:ASPxFormLayout ID="FormLayout" runat="server" Width="100%" ColumnCount="2" UseDefaultPaddings="false">
        <SettingsItems ShowCaption="False" />
        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
        <Items>
            <dx:LayoutItem Width="65%">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxGridView ID="Grid" runat="server" ClientInstanceName="grid" DataSourceID="DemoDataSource1" KeyFieldName="ProductID" EnableRowsCache="false">
                            <Styles>
                                <StatusBar HorizontalAlign="Left" CssClass="statusbar" />                                                                
                            </Styles>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells" AllowOnlyOneAdaptiveDetailExpanded="true" AllowHideDataCellsByColumnMinWidth="true" />                            
                            <SettingsEditing Mode="Batch">
                                <BatchEditSettings EditMode="Row" StartEditAction="FocusedCellClick" EnableMultipleCellSelection="true" />
                            </SettingsEditing>
                            <Columns>
                                <dx:GridViewDataTextColumn FieldName="ProductName" />                                
                                <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name">
                                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
                                </dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" Width="100">
                                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                                        <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                                    </PropertiesSpinEdit>
                                </dx:GridViewDataSpinEditColumn>
                            </Columns>
                            <Settings VerticalScrollableHeight="498" />
                            <SettingsContextMenu Enabled="true">
                                <RowMenuItemVisibility ExportMenu-Visible="false" NewRow="false" EditRow="false" DeleteRow="false" Refresh="false"/>                                
                            </SettingsContextMenu>
                        </dx:ASPxGridView>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Width="35%">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" ShowSheetTabs="false" ShowFormulaBar="false" RibbonMode="None">
                            <ClientSideEvents Init="onSpreadsheetInit" />
                        </dx:ASPxSpreadsheet>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="true" EnableUpdate="true"
        EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
