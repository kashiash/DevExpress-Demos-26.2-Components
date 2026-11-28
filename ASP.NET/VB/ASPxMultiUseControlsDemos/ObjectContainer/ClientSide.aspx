<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ObjectContainer_ClientSide" Codebehind="ClientSide.aspx.vb" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function SelectAllCountryInFlash(checked) {
        var action = checked ? "check" : "uncheck";

            var countries = document.getElementById("countries");
            if (countries != null) {
                for (var i = 0; i < countries.getElementsByTagName('input').length; i++) {
                    var name = countries.getElementsByTagName('input')[i].getAttribute('id');
                    SelectCountryInHtml(name, action);
                    SelectCountryInFlash(name);
                }
            }
        }
        function SelectCountryInFlash(name, checked) {
            var action = checked ? "checked" : "unchecked";
            OCFlashMap.SetVariable("_root.worker.area", name);
            OCFlashMap.SetVariable("_root.worker.command", action);
            OCFlashMap.SetVariable("_root.worker.checker", action);
        }
        function SelectCountryInHtml(name, action) {
            var country = window[name];
            if (country != null) {
                country.SetChecked(action == "check");
            }
        }
        function InitMap() {
            var map = document.getElementById("map");
            if (map != null) {
                for (var i = 0; i < map.getElementsByTagName('input').length; i++) {
                    var name = map.getElementsByTagName('input')[i].getAttribute('id');
                    SelectCountryInHtml(name, "uncheck");
                }
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxObjectContainer ID="ASPxObjectContainer1" runat="server" ObjectUrl="~/ObjectContainer/Files/SouthAmerica.swf"
        ObjectType="Flash" ClientInstanceName="OCFlashMap" EnableClientSideAPI="True"
        Height="553px" Width="353px">
        <ObjectProperties SWLiveConnect="True" />
        <ClientSideEvents FlashScriptCommand="function(s, e) { DXEventMonitor.Trace(s, e, 'FlashScriptCommand'); SelectCountryInHtml(e.args, e.command); }"
            Init="function(s, e) { InitMap(); }" />
    </dx:ASPxObjectContainer>
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="FlashScriptCommand" EventLogWidth="280" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Image Area Settings">
                <Items>
                    <dx:LayoutItem Caption="Argentina">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="argentina" runat="server" CheckState="Unchecked" ClientInstanceName="argentina">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('argentina', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Bolivia">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="bolivia" runat="server" CheckState="Unchecked" ClientInstanceName="bolivia">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('bolivia', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Brazil">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="brazil" runat="server" CheckState="Unchecked" ClientInstanceName="brazil">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('brazil', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Chile">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chile" runat="server" CheckState="Unchecked" ClientInstanceName="chile">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('chile', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Colombia">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="colombia" runat="server" CheckState="Unchecked" ClientInstanceName="colombia">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('colombia', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Ecuador">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="ecuador" runat="server" CheckState="Unchecked" ClientInstanceName="ecuador">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('ecuador', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Guyana">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="guyana" runat="server" CheckState="Unchecked" ClientInstanceName="guyana">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('guyana', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="French Guyana">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="french" runat="server" CheckState="Unchecked" ClientInstanceName="french">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('french', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Paraguay">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="paraguay" runat="server" CheckState="Unchecked" ClientInstanceName="paraguay">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('paraguay', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>        
                    <dx:LayoutItem Caption="Peru">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="peru" runat="server" CheckState="Unchecked" ClientInstanceName="peru">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('peru', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Suriname">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="suriname" runat="server" CheckState="Unchecked" ClientInstanceName="suriname">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('suriname', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Uruguay">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="uruguay" runat="server" CheckState="Unchecked" ClientInstanceName="uruguay">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('uruguay', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>    
                    <dx:LayoutItem Caption="Venezuela">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="venezuela" runat="server" CheckState="Unchecked" ClientInstanceName="venezuela">
                                    <ClientSideEvents CheckedChanged="function(s, e) { SelectCountryInFlash('venezuela', s.GetChecked()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>    
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>


</asp:Content>