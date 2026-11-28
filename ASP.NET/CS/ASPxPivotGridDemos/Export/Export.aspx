<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_Printing" Codebehind="Export.aspx.cs" %>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onInit(s, e) {
            var fieldHeaderOptionsPanel = optionsFormLayout.GetItemByName('fieldHeaderOptionsPanel');
            fieldHeaderOptionsPanel.SetVisible(false);
            var fieldValuesOptionsPanel = optionsFormLayout.GetItemByName('fieldValuesOptionsPanel');
            fieldValuesOptionsPanel.SetVisible(false);
            var dataAwareOptionsPanel = optionsFormLayout.GetItemByName('dataAwareOptionsPanel');
            dataAwareOptionsPanel.SetVisible(true);
            checkCustomFormattedValuesAsText.SetEnabled(false);
        }
        function onSelectedIndexChanged(s, e) {
            var selectedIndex = s.GetSelectedIndex(),
                isExportToExcel = selectedIndex == 1,
                isDataAwareExport = selectedIndex == 6;
            var fieldHeaderOptionsPanel = optionsFormLayout.GetItemByName('fieldHeaderOptionsPanel');
            fieldHeaderOptionsPanel.SetVisible(!isDataAwareExport);
            var fieldValuesOptionsPanel = optionsFormLayout.GetItemByName('fieldValuesOptionsPanel');
            fieldValuesOptionsPanel.SetVisible(!isDataAwareExport);
            var dataAwareOptionsPanel = optionsFormLayout.GetItemByName('dataAwareOptionsPanel');
            dataAwareOptionsPanel.SetVisible(isDataAwareExport);
            checkCustomFormattedValuesAsText.SetEnabled(isExportToExcel);
        }
    </script>
    <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" CssClass="dxpgControl"
        DataSourceID="SalesPersonsDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%"
        ClientIDMode="AutoID">
        <Fields>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Country" ID="fieldCountry">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Country" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product" ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category" ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField AreaIndex="0" Caption="Order date" ID="fieldOrderDate1" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="0" Caption="Unit price" ID="fieldUnitPrice" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="UnitPrice" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldQuantity" Area="DataArea" AreaIndex="0" Caption="Quantity">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Quantity" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldDiscount" AreaIndex="0" Caption="Discount" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Discount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldExtendedPrice" Area="DataArea" AreaIndex="1" Caption="Price">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldSalesPerson" Area="ColumnArea" AreaIndex="1" Caption="Sales person">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Sales_Person" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
    <dx:ASPxPivotGridExporter ID="ASPxPivotGridExporter1" runat="server" ASPxPivotGridID="ASPxPivotGrid1" Visible="False" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout" ClientInstanceName="optionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Export Settings">
                <Items>
                    <dx:LayoutItem Caption="Export Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="listExportFormat" runat="server" Style="vertical-align: middle" SelectedIndex="6"
                                    ValueType="System.String" Width="170px">
                                    <Items>
                                        <dx:ListEditItem Text="Pdf" Value="0" />
                                        <dx:ListEditItem Text="Excel" Value="1" />
                                        <dx:ListEditItem Text="Mht" Value="2" />
                                        <dx:ListEditItem Text="Rtf" Value="3" />
                                        <dx:ListEditItem Text="Text" Value="4" />
                                        <dx:ListEditItem Text="Html" Value="5" />
                                        <dx:ListEditItem Text="Excel (Data Aware)" Value="6" />
                                    </Items>
                                    <ClientSideEvents Init="onInit" SelectedIndexChanged="onSelectedIndexChanged" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="ASPxButton3" ClientInstanceName="buttonSaveAs" runat="server" ToolTip="Export and Save"
                                    OnClick="buttonSaveAs_Click" Text="Export" Width="170px" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Data Aware Options" Name="dataAwareOptionsPanel">
                <Items>
                    <dx:LayoutItem Caption="Allow grouping columns/rows">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowGroupingCheckBox" ClientInstanceName="allowGroupingCheckBox" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Allow fixed ColumnArea and RowArea">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowFixedColumns" ClientInstanceName="allowFixedColumns" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Export cell values as display text">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="exportCellValuesAsText" ClientInstanceName="exportCellValuesAsText" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Export raw data">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="exportRawData" ClientInstanceName="exportRawData" runat="server" CheckState="Unchecked" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Field Header Options" Name="fieldHeaderOptionsPanel">
                <Items>
                    <dx:LayoutItem Caption="Print filter field headers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintFilterFieldHeaders" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print column field headers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintColumnFieldHeaders" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print row field headers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintRowFieldHeaders" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print data field headers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintDataFieldHeaders" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Field Values Options" Name="fieldValuesOptionsPanel">
                <Items>
                    <dx:LayoutItem Caption="Print column area on every page">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintColumnAreaOnEveryPage" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Print row area on every page">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkPrintRowAreaOnEveryPage" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Merge values of outer column fields">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkMergeColumnFieldValues" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Merge values of outer row fields">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkMergeRowFieldValues" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Export custom formatted values as text">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="checkCustomFormattedValuesAsText" ClientInstanceName="checkCustomFormattedValuesAsText" runat="server" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
