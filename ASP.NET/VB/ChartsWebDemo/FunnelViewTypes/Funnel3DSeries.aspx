<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Funnel3DSeries" Codebehind="Funnel3DSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback1">
        <SeriesSerializable>
            <dx:Series Name="Website Visitor Trend" LegendTextPattern="{A}: {VP:P0}">
                <Points>
                    <dx:SeriesPoint Values="9152" ArgumentSerializable="Visited a Website"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="6870" ArgumentSerializable="Downloaded a Trial"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="5121" ArgumentSerializable="Contacted to Support"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="2224" ArgumentSerializable="Subscribed"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="1670" ArgumentSerializable="Renewed"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:Funnel3DSeriesView PointDistance="10"></dx:Funnel3DSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:Funnel3DSeriesLabel LineLength="40" TextPattern="{A}: {VP:P2}">
                    </dx:Funnel3DSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend AlignmentHorizontal="Right" AlignmentVertical="Bottom"></Legend>
        <BorderOptions Visibility="False"></BorderOptions>
        <Titles>
            <dx:ChartTitle Text="Website Visitor Trend"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:FunnelDiagram3D RotationMatrixSerializable="1;0;0;0;0;0.866025403784439;0.5;0;0;-0.5;0.866025403784439;0;0;0;0;1" RuntimeRotation="True" RuntimeZooming="True" RuntimeScrolling="True"></dx:FunnelDiagram3D>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Point Distance">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxSpinEdit ID="spinPointDistance" runat="server" MinValue="0" MaxValue="30">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;PointDistance&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Hole Radius, %">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spinHoleRadius" runat="server" MinValue="0" MaxValue="100">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;HoleRadius&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Height / Width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbHeightToWidthRatio" runat="server" ClientInstanceName="cmbHeightToWidthRatio">                                                
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;HeightToWidthRatio&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                        cmbLabelPosition.SetEnabled(chbShowLabels.GetChecked());
                                        cmbValueAsPercent.SetEnabled(chbShowLabels.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="cmbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ValueAsPercent&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ClientInstanceName="cmbLabelPosition">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelPosition&quot;); }" />                    
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>