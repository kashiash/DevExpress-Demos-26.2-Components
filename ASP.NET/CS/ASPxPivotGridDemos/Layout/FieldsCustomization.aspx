<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.FieldsCustomizationDemo" Codebehind="FieldsCustomization.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onCustomizationFieldsVisibleChanged(s, e) {
            if(button != null && pivotGrid != null) {
                button.SetText((pivotGrid.GetCustomizationFieldsVisibility() ? "Hide" : "Show") + " Customization Window");
            }
        }
        function onShowButtonClick(s, e) {
            pivotGrid.ChangeCustomizationFieldsVisibility();
        }
    </script>
    <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" DataSourceID="SalesPersonsDataSource"
        CustomizationFieldsVisible="True" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        OptionsCustomization-AllowDrag="true" OptionsCustomization-AllowDragInCustomizationForm="true"
        CustomizationFieldsLeft="600" CustomizationFieldsTop="300"
        ClientInstanceName="pivotGrid" Width="100%" ClientIDMode="AutoID">
        <Fields>
            <dx:PivotGridField ID="fieldOrderDate1" Area="RowArea" AreaIndex="1" Caption="Order Quarter" DisplayFolder="Date">
                <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldCategoryName" Area="RowArea" AreaIndex="0" Caption="Category Name"
                DisplayFolder="Products">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldCountry" Area="ColumnArea" AreaIndex="0" DisplayFolder="Geography">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Country" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="OrderAmount" Area="DataArea" AreaIndex="0" Caption="Order Amount"
                DisplayFolder="Orders\\Calculated Fields">
                <DataBindingSerializable>
                    <dx:ExpressionDataBinding Expression="[UnitPrice] * [Quantity]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldQuantity" Area="DataArea" AreaIndex="1" DisplayFolder="Orders">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Quantity" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="OrderYear" AreaIndex="0" Caption="Order Year" DisplayFolder="Date" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldProductName" AreaIndex="1" Caption="Product Name"
                Visible="False" DisplayFolder="Products">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldSalesPerson" AreaIndex="1" Caption="Sales Person"
                Visible="False" DisplayFolder="Sales Person">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Sales_Person" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsCustomization CustomizationWindowHeight="500" CustomizationExcelWindowHeight="700" CustomizationExcelWindowWidth="500" />
        <OptionsView HorizontalScrollBarMode="Auto" />
        <OptionsFilter NativeCheckBoxes="False" />
        <OptionsPager RowsPerPage="7" />
        <ClientSideEvents CustomizationFieldsVisibleChanged="onCustomizationFieldsVisibleChanged" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" 
        EntitySetName="SalesPersons" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Customization Window Settings">
                <Items>
                    <dx:LayoutItem Caption="Style">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="FieldListStyle" runat="server" AutoPostBack="True" Width="300" SelectedIndex="0" ValueType="System.String"
                                    OnSelectedIndexChanged="FieldListStyle_SelectedIndexChanged">
                                    <Items>
                                        <dx:ListEditItem Text="Simple" Value="Simple" Selected="True" />
                                        <dx:ListEditItem Text="Excel2007" Value="Excel2007" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Layout" Name="Layout" ClientVisible="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="FieldListLayout" runat="server" AutoPostBack="True" SelectedIndex="0" ValueType="System.String"
                                    OnSelectedIndexChanged="FieldListLayout_SelectedIndexChanged" Width="300">
                                    <Items>
                                        <dx:ListEditItem Text="Fields Section and Areas Section Stacked" Value="StackedDefault"
                                            Selected="True" />
                                        <dx:ListEditItem Text="Fields Section and Areas Section Side-By-Side" Value="StackedSideBySide" />
                                        <dx:ListEditItem Text="Fields Section Only" Value="TopPanelOnly" />
                                        <dx:ListEditItem Text="Areas Section Only (2 by 2)" Value="BottomPanelOnly2by2" />
                                        <dx:ListEditItem Text="Areas Section Only (1 by 4)" Value="BottomPanelOnly1by4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
                <Items>
                    <dx:LayoutItem Caption="Allow Dragging Fields in Pivot Grid">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowDrag" runat="server" Checked="True"
                                    AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Allow Dragging Fields">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowDragCF" runat="server"
                                    Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Allow Filter Fields">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowFilterCF" runat="server"
                                    Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Allow Sort Fields">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="allowSortCF" runat="server"
                                    Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="ASPxButton1" runat="server" AutoPostBack="False" EnableClientSideAPI="True" Width="240px"
                                    Text="Show Customization Window" ClientInstanceName="button">
                                    <ClientSideEvents Click="onShowButtonClick" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
