<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TagBinding" Codebehind="TagBinding.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="704px" RenderFormat="Svg"
        SaveStateOnCallbacks="False" DataSourceID="AccessDataSource1"
        OnCustomDrawSeriesPoint="WebChartControl1_CustomDrawSeriesPoint" ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True">
        <SeriesSerializable>
            <dx:Series Name="Area of Countries" ArgumentDataMember="Country" ValueDataMembersSerializable="Area" SeriesPointsSorting="Descending" SeriesPointsSortingKey="Value_1" FilterString="[Area] > 5000.0f">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView ColorEach="True"></dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Area of Countries"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.nationmaster.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">                    
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1" Title-Text="Millions of Square Kilometers" Title-Visibility="True">                    
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/countriesDB.mdb"
        SelectCommand="SELECT [Country], [OfficialName], [Area] FROM [Countries]">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" >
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
