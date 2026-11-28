<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarFullStackedSideBySideSeries" Codebehind="BarFullStackedSideBySideSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False" ToolTipEnabled="False"
        SeriesDataMember="GenderAge"
        OnBoundDataChanged="WebChartControl1_BoundDataChanged" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Country" ValueDataMembersSerializable="Population" LabelsVisibility="True"
            CrosshairLabelPattern="{S}<br/>{V:0,,.00} million">
            <ViewSerializable>
                <dx:SideBySideFullStackedBarSeriesView></dx:SideBySideFullStackedBarSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:FullStackedBarSeriesLabel TextPattern="{VP:P0}">
                </dx:FullStackedBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend AlignmentHorizontal="Center" AlignmentVertical="BottomOutside" BackColor="Transparent" Direction="LeftToRight" MaxHorizontalPercentage="70">
            <Border Visibility="False" />
        </Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Population: Age Structure"></dx:ChartTitle>
            <dx:ChartTitle Text="Data estimate for mid-2016" DXFont="Tahoma, 12pt"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.cia.gov" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram >
                <AxisX Title-Text="Countries" VisibleInPanesSerializable="-1">
                </AxisX>
                <AxisY Title-Text="Percent" VisibleInPanesSerializable="-1" Interlaced="True">
<VisualRange AutoSideMargins="False" SideMarginsValue="0"></VisualRange>
                    <WholeRange Auto="False" MinValueSerializable="0" MaxValueSerializable="1" AutoSideMargins="False" SideMarginsValue="0" ></WholeRange>
                    <Label TextPattern="{V:P0}">
                    </Label>
                </AxisY>
                <defaultpane>
                    <stackedbartotallabel textpattern="Total
{TV:0,,.0}">
                    </stackedbartotallabel>
                </defaultpane>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <SettingsItemCaptions VerticalAlign="Middle" />
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Group Series by">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList SelectedIndex="0" RepeatColumns="2" ID="rbGroupBy" runat="server">
                                    <Paddings Padding="0"/>
                                    <Border BorderWidth="0"/>
                                    <Items>
                                        <dx:ListEditItem Text="Sex" Value="Sex" />
                                        <dx:ListEditItem Text="Age" Value="Age" />
                                    </Items>
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;&quot;); }" />
                                </dx:ASPxRadioButtonList>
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
                                        chbValueAsPercent.SetEnabled(chbShowLabels.GetChecked());
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="chbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ValuesAsPercent&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Total Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowTotalLabels" runat="server" ClientInstanceName="chbShowTotalLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowTotalLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>