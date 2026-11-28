<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarStackedSideBySideSeries" Codebehind="BarStackedSideBySideSeries.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True" ToolTipEnabled="False"
        SeriesDataMember="GenderAge"
        OnBoundDataChanged="WebChartControl1_BoundDataChanged" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Country" ValueDataMembersSerializable="Population" LabelsVisibility="False"
            CrosshairLabelPattern="{S}<br/>{V:0,,.0} million">
            <ViewSerializable>
                <dx:SideBySideStackedBarSeriesView></dx:SideBySideStackedBarSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:FullStackedBarSeriesLabel TextPattern="{V:0,,.000}" ResolveOverlappingMode="Default">
                </dx:FullStackedBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend AlignmentHorizontal="Right" MaxHorizontalPercentage="75">
            <Margins Bottom="10" Left="10" Right="10" Top="10" />
        </Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Population: Age Structure"></dx:ChartTitle>
            <dx:ChartTitle Text="Data estimate for 2020" DXFont="Tahoma, 12pt"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.cia.gov" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Countries" VisibleInPanesSerializable="-1">                   
                </AxisX>
                <AxisY Title-Text="Population, millions" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">
                    <Label TextPattern="{V:0,,}">
                    </Label>
                </AxisY>
                <defaultpane>
                    <stackedbartotallabel textpattern="{G}
{TV:0,,.0}" resolveoverlappingmode="Default" visible="True">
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
                                <dx:ASPxCheckBox ID="chbShowLabel" runat="server" Wrap="False">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Total Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowTotalLabel" runat="server" Wrap="False" Checked="True" CheckState="Checked">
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
