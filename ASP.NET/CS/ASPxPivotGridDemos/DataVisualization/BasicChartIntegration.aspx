<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ChartsIntegration_GeneralOptions" Codebehind="BasicChartIntegration.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />
    <asp:UpdatePanel runat="server" ID="updatePanel1">
        <ContentTemplate>
            <div runat="server" id="ControlAreaBlock" class="control-area">
                <dx:ASPxPivotGrid ID="ASPxPivotGrid" runat="server" DataSourceID="SalesPersonsDataSource"
                    EnableCallBacks="false" OnPreRender="ASPxPivotGrid_PreRender" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
                    Width="100%">
                    <Fields>
                        <dx:PivotGridField ID="fieldExtendedPrice" Area="DataArea"
                            AreaIndex="0" Caption="Extended Price">
                            <DataBindingSerializable>
                                <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                            </DataBindingSerializable>
                        </dx:PivotGridField>
                        <dx:PivotGridField ID="fieldCategoryName" Area="RowArea"
                            AreaIndex="0" Caption="Category Name">
                            <DataBindingSerializable>
                                <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                            </DataBindingSerializable>
                        </dx:PivotGridField>
                        <dx:PivotGridField ID="fieldOrderMonth" Area="ColumnArea" AreaIndex="0" Caption="Order Month" >
                            <DataBindingSerializable>
                                <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateMonth" />
                            </DataBindingSerializable>
                        </dx:PivotGridField>
                        <dx:PivotGridField ID="fieldOrderYear" Area="FilterArea" AreaIndex="0" Caption="Order Year" >
                            <DataBindingSerializable>
                                <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                            </DataBindingSerializable>
                        </dx:PivotGridField>
                    </Fields>
                    <OptionsView HorizontalScrollBarMode="Auto" />
                    <OptionsChartDataSource DataProvideMode="UseCustomSettings" />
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
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
                    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
                    <Items>
                        <dx:LayoutGroup Caption="Chart Settings">
                            <Items>
                                <dx:LayoutItem Caption="Chart Type">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxComboBox ID="ChartType" runat="server" OnValueChanged="ChartType_ValueChanged" Width="240" 
                                                AutoPostBack="True" ValueType="System.String">
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Generate Series from Columns">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCheckBox runat="server" AutoPostBack="True"
                                                ID="ChartDataVertical" OnCheckedChanged="ChartDataVertical_CheckedChanged" Wrap="False" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Show Point Labels">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCheckBox ID="PointLabels" runat="server" OnCheckedChanged="PointLabels_CheckedChanged" 
                                                AutoPostBack="True" Wrap="False" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Show Row Grand Totals">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCheckBox runat="server" Checked="True" AutoPostBack="True"
                                                ID="ShowRowGrandTotals" OnCheckedChanged="ShowRowGrandTotals_CheckedChanged" 
                                                Wrap="False" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Show Column Grand Totals">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxCheckBox runat="server" AutoPostBack="True"
                                                ID="ShowColumnGrandTotals" OnCheckedChanged="ShowColumnGrandTotals_CheckedChanged" 
                                                Wrap="False" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
</asp:Content>
