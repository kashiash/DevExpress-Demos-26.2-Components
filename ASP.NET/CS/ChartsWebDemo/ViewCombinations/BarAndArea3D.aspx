<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarAndArea3D" Codebehind="BarAndArea3D.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="Summary" LabelsVisibility="True">
                <Points>
                    <dx:SeriesPoint Values="69.943" ArgumentSerializable="2011"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="143.666" ArgumentSerializable="2012"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="221.515" ArgumentSerializable="2013"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="308.348" ArgumentSerializable="2014"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="401.928" ArgumentSerializable="2015"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:Area3DSeriesView></dx:Area3DSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:Area3DSeriesLabel TextPattern="{V:F2}">
                    </dx:Area3DSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Annual" LabelsVisibility="True">
                <Points>
                    <dx:SeriesPoint Values="69.943" ArgumentSerializable="2011"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="73.723" ArgumentSerializable="2012"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="77.849" ArgumentSerializable="2013"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="86.833" ArgumentSerializable="2014"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="93.58" ArgumentSerializable="2015"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:ManhattanBarSeriesView Transparency="100"></dx:ManhattanBarSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:Bar3DSeriesLabel TextPattern="{V:F2}">
                    </dx:Bar3DSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Microsoft Corp. Annual Revenue"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.microsoft.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram3D RotationMatrixSerializable="0.866025403784439;0.171010071662834;-0.469846310392954;0;0;0.939692620785908;0.342020143325669;0;0.5;-0.296198132726024;0.813797681349374;0;0;0;0;1" ZoomPercent="140" VerticalScrollPercent="5">
                <AxisX>
                     <NumericScaleOptions GridSpacing="1" AutoGrid="False"></NumericScaleOptions>
                </AxisX>
                <AxisY>
                    <Label TextPattern="${V}M"/>
                     
                </AxisY>
            </dx:XYDiagram3D>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Diagram Settings">
                <Items>
                    <dx:LayoutItem Caption="Zoom Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbZoomPercent" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ZoomPercent&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
