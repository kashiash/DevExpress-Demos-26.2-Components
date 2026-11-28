<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ChartsIntegration_CustomChartData" Codebehind="CustomChartIntegration.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel runat="server" ID="updatePanel1">
        <ContentTemplate>
            <dx:ASPxPivotGrid ID="ASPxPivotGrid" runat="server" DataSourceID="SalesPersonsDataSource"
                OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" EnableCallBacks="False" OnCustomChartDataSourceData="ASPxPivotGrid_CustomChartDataSourceData"
                OptionsView-ShowFilterHeaders="False"  Width="830px">
                <Fields>
                    <dx:PivotGridField ID="fieldExtendedPrice" Area="DataArea"
                        AreaIndex="0" Caption="Extended Price" Options-AllowDrag="False">
                        <Options AllowDrag="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                    <dx:PivotGridField ID="fieldCategoryName" Area="RowArea"
                        AreaIndex="0" Caption="Category Name" Options-AllowDrag="False">
                        <Options AllowDrag="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                    <dx:PivotGridField ID="fieldProductName" Area="RowArea" AreaIndex="1"
                        Caption="Product Name" Options-AllowDrag="False">
                        <Options AllowDrag="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="ProductName" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                    <dx:PivotGridField ID="fieldYear" Area="ColumnArea" AreaIndex="0" Caption="Year" Options-AllowDrag="False"
                        GroupIndex="0" InnerGroupIndex="0" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False"
                        Options-ShowTotals="False" AllowedAreas="ColumnArea" >
                        <Options AllowDrag="False" ShowCustomTotals="False" ShowGrandTotal="False" ShowTotals="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                    <dx:PivotGridField ID="fieldQuarter" Area="ColumnArea" AreaIndex="1" Caption="Quarter"
                        Options-AllowDrag="False" GroupIndex="0" InnerGroupIndex="1" Options-ShowCustomTotals="False"
                        Options-ShowGrandTotal="False" Options-ShowTotals="False" AllowedAreas="ColumnArea" >
                        <Options AllowDrag="False" ShowCustomTotals="False" ShowGrandTotal="False" ShowTotals="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                    <dx:PivotGridField ID="fieldMonth" Area="ColumnArea" AreaIndex="2" Caption="Month"
                        Options-AllowDrag="False" GroupIndex="0" InnerGroupIndex="2" Options-ShowCustomTotals="False"
                        Options-ShowGrandTotal="False" Options-ShowTotals="False" AllowedAreas="ColumnArea" >
                        <Options AllowDrag="False" ShowCustomTotals="False" ShowGrandTotal="False" ShowTotals="False" />
                        <DataBindingSerializable>
                            <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateMonth" />
                        </DataBindingSerializable>
                    </dx:PivotGridField>
                </Fields>
                <Groups>
                    <dx:PivotGridWebGroup />
                </Groups>
                <OptionsView HorizontalScrollBarMode="Auto" />
                <OptionsChartDataSource FieldValuesProvideMode="Value" ProvideColumnCustomTotals="False"
                    ProvideColumnGrandTotals="False" ProvideColumnTotals="False" ProvideRowTotals="false"
                    ProvideRowGrandTotals="False" ProvideDataByColumns="False" DataProvideMode="UseCustomSettings" />
            </dx:ASPxPivotGrid>
            <dxcharts:WebChartControl ID="WebChart" runat="server" DataSourceID="ASPxPivotGrid"
                Width="830px" Height="300px" SeriesDataMember="Series" CssClass="TopMargin">
                <Legend MaxHorizontalPercentage="30"></Legend>
                <SeriesTemplate ArgumentDataMember="Arguments" ValueDataMembersSerializable="Values">
                    <ViewSerializable>
                        <dxcharts:SideBySideBarSeriesView />
                    </ViewSerializable>
                    <LabelSerializable>
                        <dxcharts:SideBySideBarSeriesLabel>
                            <FillStyle>
                                <OptionsSerializable>
                                    <dxcharts:SolidFillOptions />
                                </OptionsSerializable>
                            </FillStyle>
                            <PointOptionsSerializable>
                                <dxcharts:PointOptions />
                            </PointOptionsSerializable>
                        </dxcharts:SideBySideBarSeriesLabel>
                    </LabelSerializable>
                </SeriesTemplate>
                <DiagramSerializable>
                    <dxcharts:XYDiagram>
                        <AxisX VisibleInPanesSerializable="-1">
                            <Label Staggered="True" />
                        </AxisX>
                        <AxisY VisibleInPanesSerializable="-1">
                        </AxisY>
                    </dxcharts:XYDiagram>
                </DiagramSerializable>
                <FillStyle>
                    <OptionsSerializable>
                        <dxcharts:SolidFillOptions />
                    </OptionsSerializable>
                </FillStyle>
                <Legend MaxHorizontalPercentage="30" />
                <BorderOptions Visibility="False"></BorderOptions>
            </dxcharts:WebChartControl>
        </ContentTemplate>
    </asp:UpdatePanel>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Pivot Grid Settings">
                <Items>
                    <dx:LayoutItem Caption="Row Field Value Export Rule">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="RowValueExport" runat="server" AutoPostBack="True" 
                                    ValueType="System.String" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Export as zero Cell Values less than">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                 <dx:ASPxSpinEdit ID="CellValueThreshold" runat="server" AutoPostBack="True"  />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Chart Settings">
                <Items>
                    <dx:LayoutItem Caption="Chart Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ChartType" runat="server" OnValueChanged="ChartType_ValueChanged" 
                                    AutoPostBack="True" ValueType="System.String" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Point Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="PointLabels" runat="server" OnCheckedChanged="PointLabels_CheckedChanged" 
                                    AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
