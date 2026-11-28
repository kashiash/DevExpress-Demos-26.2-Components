<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DrillDown" Codebehind="DrillDown.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script type="text/javascript">
<!--
    function SetSummaryKindVisible(isVisible) {
        optionsLayout.rootItem.items[0].SetVisible(isVisible);
    }
    //-->
    </script>
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        DataSourceID="chartDataSource"
        ClientInstanceName="chart"
        OnBoundDataChanged="WebChartControl1_BoundDataChanged"
        OnDrillDownStateChanged="WebChartControl1_DrillDownStateChanged"
        SeriesDataMember="ProductCategory"
        ToolTipEnabled="False" CrosshairEnabled="True"
        RenderFormat="Svg">
        <BorderOptions Visibility="False" />
        <CrosshairOptions CrosshairLabelMode="ShowForNearestSeries" ShowArgumentLine="False"/>
        <Titles>
            <dx:ChartTitle Text="DevAV Total Sales"/>
        </Titles>
        <Legend Name="Default Legend"></Legend>
        <SeriesTemplate ArgumentDataMember="Region" ValueDataMembersSerializable="Sales" LabelsVisibility="False" CrosshairLabelPattern="{S}: ${V:N2}">            
            <ViewSerializable>
                <dx:StackedBarSeriesView/>
            </ViewSerializable>
            <QualitativeSummaryOptions SummaryFunction="SUM([Sales])"/>
            <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="Region" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                <QualitativeSummaryOptions SummaryFunction="SUM([Sales])"/>
                <ViewSerializable>
                    <dx:StackedBarSeriesView/>
                </ViewSerializable>
                <ArgumentDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                    <ViewSerializable>
                        <dx:StackedSplineAreaSeriesView Transparency="100"/>
                    </ViewSerializable>
                    <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                        <ViewSerializable>
                            <dx:SplineAreaSeriesView Transparency="100" MarkerVisibility="false"/>
                        </ViewSerializable>
                    </SeriesDrillTemplate>
                </ArgumentDrillTemplate>
                <SeriesDrillTemplate SeriesDataMember="Region" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                    <ViewSerializable>
                        <dx:StackedSplineAreaSeriesView Transparency="100"/>
                    </ViewSerializable>
                    <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                        <ViewSerializable>
                            <dx:SplineAreaSeriesView Transparency="100" MarkerVisibility="false"/>
                        </ViewSerializable>
                    </SeriesDrillTemplate>
                </SeriesDrillTemplate>
                <SeriesPointDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                    <ViewSerializable>
                        <dx:SplineAreaSeriesView Transparency="100" MarkerVisibility="false"/>
                    </ViewSerializable>
                </SeriesPointDrillTemplate>
            </SeriesDrillTemplate>
            <SeriesPointDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                <ViewSerializable>
                    <dx:StackedSplineAreaSeriesView Transparency="100"/>
                </ViewSerializable>
                <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{A:d}: ${V:N2}">
                    <ViewSerializable>
                    <dx:SplineAreaSeriesView Transparency="100" MarkerVisibility="False"/>
                    </ViewSerializable>
                </SeriesDrillTemplate>
            </SeriesPointDrillTemplate>
            <ArgumentDrillTemplate SeriesDataMember="ProductCategory" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                    <ViewSerializable>
                        <dx:StackedSplineAreaSeriesView Transparency="100"/>
                    </ViewSerializable>
                <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{S}: ${V:N2}">
                    <ViewSerializable>
                        <dx:StackedSplineAreaSeriesView Transparency="100"/>
                    </ViewSerializable>
                    <SeriesDrillTemplate SeriesDataMember="ProductName" ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" CrosshairLabelPattern="{A:d}: ${V:N2}">
                        <ViewSerializable>
                            <dx:SplineAreaSeriesView Transparency="100"  MarkerVisibility="False"/>
                        </ViewSerializable>
                    </SeriesDrillTemplate>
                </SeriesDrillTemplate>
            </ArgumentDrillTemplate>
        </SeriesTemplate>
        <DiagramSerializable>
            <dx:XYDiagram Rotated="true">
                <AxisX >
                    <GridLines Visible="True"></GridLines>
                    <Label></Label>  
                </AxisX>
                <AxisY Title-Text="Thousands of USD" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <Label TextPattern = "{V:0,.##}"></Label>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetTotalSales"></asp:ObjectDataSource>
</asp:Content>
