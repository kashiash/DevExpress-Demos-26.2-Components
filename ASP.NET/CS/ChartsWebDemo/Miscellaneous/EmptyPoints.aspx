<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.EmptyPoints" Codebehind="EmptyPoints.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True">
        <Titles>
            <dx:ChartTitle Text="Weather in Washington for July" Visibility="True"></dx:ChartTitle>
        </Titles>
        <Crosshairoptions ShowOnlyInFocusedPane="False"></Crosshairoptions>
        <Legend Visibility="False"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Wind" ArgumentScaleType="DateTime" LabelsVisibility="True" ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S}: {V} m/s" ValueDataMembersSerializable="Wind"/>
            <dx:Series Name="Pressure" LabelsVisibility="True" ArgumentScaleType="DateTime" ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S}: {V} mmHG" ValueDataMembersSerializable="Pressure">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView AxisYName="Secondary AxisY 1" PaneName="Pane 1"/>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Temperature" LabelsVisibility="True" ArgumentScaleType="DateTime" ArgumentDataMember="ReportDate" ValueDataMembersSerializable="DayTemperature">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView AxisYName="Secondary AxisY 2" PaneName="Pane 2"/>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="1">
                </AxisX>
                <AxisY title-text="Wind, m/s" title-visibility="True" visibleinpanesserializable="-1">
                    <wholerange alwaysshowzerolevel="False" />
                </AxisY>
                <SecondaryAxesY>
                    <dx:SecondaryAxisY Alignment="Near" AxisID="0" Name="Secondary AxisY 1" Title-Text="Pressure, mmHg" Title-Visibility="True" VisibleInPanesSerializable="0">
                        <WholeRange alwaysshowzerolevel="False" />
                        <Gridlines visible="True"/>
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY Alignment="Near" AxisID="1" Name="Secondary AxisY 2" Title-Text="Temperature, °C" Title-Visibility="True" VisibleInPanesSerializable="1">
                        <WholeRange alwaysshowzerolevel="False" />
                        <Gridlines visible="True"/>
                    </dx:SecondaryAxisY>
                </SecondaryAxesY>
                <Panes>
                    <dx:XYDiagramPane Name="Pane 1" PaneID="0"/>
                    <dx:XYDiagramPane Name="Pane 2" PaneID="1"/>
                </Panes>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <items>
            <dx:LayoutGroup Caption="Series Settings">
                <items>
                    <dx:LayoutItem Caption="Series Views">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList ID="rbViewTypes" runat="server" SelectedIndex="0">
                                    <Paddings Padding="0"/>
                                    <Border BorderWidth="0"/>
                                    <Items>
                                        <dx:ListEditItem Text="Point, Step Line and Area" Value="0"/>
                                        <dx:ListEditItem Text="Line, Bar and Range Bar" Value="1"/>
                                        <dx:ListEditItem Text="Spline, Step Area and Range Area" Value="2"/>
                                    </Items>
                                    <ClientSideEvents selectedindexchanged="function(s, e) { chart.PerformCallback(&quot;ViewTypes&quot;); }" />
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Empty Points">
                <items>
                    <dx:LayoutItem Caption="Display Points">
                        <layoutitemnestedcontrolcollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbCustomStyle" runat="server" Checked="True">
                                    <ClientSideEvents checkedchanged="function(s, e) { chart.PerformCallback(&quot;CustomStyle&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </layoutitemnestedcontrolcollection>
                    </dx:LayoutItem>
                </items>
            </dx:LayoutGroup>
        </items>
    </dx:ASPxFormLayout>
</asp:Content>
