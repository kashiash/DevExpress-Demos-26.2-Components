<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_CompactLayout" Codebehind="CompactLayout.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxRadioButtonList ID="LayoutMode" runat="server" AutoPostBack="True" RepeatDirection="Horizontal" Border-BorderStyle="None" >
                <Items>
                    <dx:ListEditItem Value="0" Text="Compact Layout" Selected="True" />
                    <dx:ListEditItem Value="1" Text="Full Layout" />
                </Items>
            </dx:ASPxRadioButtonList>
        </div>
    </div>
</asp:Content>
<asp:Content runat="server" ID="CssContent" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        div span input {
            margin-left: 10px;
        }
    </style>
</asp:Content>
<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="ContentHolder">
    <script>
        function onPivotInit(s, e) {
            if(typeof (pivotCustomizationControl) == 'undefined')
                return;
            setTimeout(function() {
                if(s.GetMainDiv().clientHeight > 400)
                    pivotCustomizationControl.SetHeight(s.GetMainElement().offsetHeight);
                else
                    pivotCustomizationControl.SetHeight(400);
            }, 100);
        }
    </script>
    <dx:ASPxRoundPanel runat="server" ID="ASPxRoundPanel3" HeaderText="Complex Pivot Table">
        <PanelCollection>
            <dx:PanelContent ID="PanelContent1" runat="server">
                <table>
                    <tr>
                        <td style="padding-right: 8px;">
                            <dx:ASPxPivotCustomizationControl ID="ASPxPivotCustomizationControl1" ClientInstanceName="pivotCustomizationControl"
                                runat="server" Layout="BottomPanelOnly2by2" AllowedLayouts="BottomPanelOnly1by4, BottomPanelOnly2by2, StackedDefault, StackedSideBySide"
                                AllowSort="true" AllowFilter="true" />
                        </td>
                        <td>
                            <dx:ASPxPivotGrid ID="ASPxPivotGrid1" ClientInstanceName="ASPxPivotGrid1" runat="server"
                                DataSourceID="SalesPersonsDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%" Height="500px">
                                <Styles>
                                    <FieldValueStyle Wrap="False" />
                                </Styles>
                                <Fields>
                                    <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Country" ID="fieldCountry">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="Country" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Category Name" ID="fieldCategoryName">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="RowArea" AreaIndex="2" Caption="Product Name" ID="fieldProductName">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="ProductName" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="RowArea" AreaIndex="3" Caption="Customer" ID="fieldSalesPerson">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="Sales_Person" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="RowArea" AreaIndex="4" Caption="Order Year" ID="fieldOrderYear">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Order Quarter"
                                        ID="fieldOrderQuarter" >
                                        <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Quantity" ID="fieldQuantity">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="Quantity" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                    <dx:PivotGridField Area="FilterArea" AreaIndex="0" Caption="UnitPrice" ID="fieldUnitPrice">
                                        <DataBindingSerializable>
                                            <dx:DataSourceColumnBinding ColumnName="UnitPrice" />
                                        </DataBindingSerializable>
                                    </dx:PivotGridField>
                                </Fields>
                                <OptionsPager Visible="false" />
                                <OptionsView HorizontalScrollBarMode="Auto" VerticalScrollBarMode="Auto" RowTotalsLocation="Tree" ShowTotalsForSingleValues="True"
                                    ShowColumnHeaders="False" ShowDataHeaders="False" ShowFilterHeaders="False" ShowRowHeaders="False" />
                                <OptionsCustomization CustomizationFormStyle="Excel2007" />
                                <ClientSideEvents Init="onPivotInit" />
                            </dx:ASPxPivotGrid>
                        </td>
                    </tr>
                </table>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <ef:EntityDataSource ID="SalesPersonsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
