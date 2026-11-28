<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SplineAreaFullStackedSeries" Codebehind="SplineAreaFullStackedSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        DataSourceID="chartDataSource" SeriesDataMember="Company" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" LabelsVisibility="False"
            CrosshairLabelPattern="{S}: {V} ({VP:0.00%})">
            <ViewSerializable>
                <dx:FullStackedSplineAreaSeriesView></dx:FullStackedSplineAreaSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:FullStackedAreaSeriesLabel TextPattern="{VP:P0}">
                </dx:FullStackedAreaSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>        
        <Legend Direction="BottomToTop"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Market Share Over Time"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <DateTimeScaleOptions MeasureUnit="Year" GridAlignment="Year"/>
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                    <Label TextPattern="{A:yyyy}">
                    </Label>
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1">
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                    <Label TextPattern="{V:P0}">
                    </Label>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV"  DataObjectTypeName="DevAVDataItem" SelectMethod="GetBranchesSales"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chbValueAsPercent.SetEnabled(chbShowLabels.GetChecked());
                                        chart.PerformCallback(&quot;&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="chbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>