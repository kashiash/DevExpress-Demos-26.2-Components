<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Shared_EventMonitor" Codebehind="EventMonitor.ascx.vb" %>
<script runat="server">
    Public Property CssClass() As String
</script>
<div class="eventLogPanel mt-3 <%#CssClass%>" data-events="<%#String.Join(",", GetEventNameList())%>" data-control="<%#ControlID%>">
    <div class="eventLog">
        <div class="card">
            <div class="card-body">
            </div>
        </div>
        <button class="btn btn-primary clearbtn" type="button">Clear</button>
    </div>
    <%
    If ShowEventList Then
    %>
    <div class="eventList">
        <h5>Trace Events:</h5>
        <asp:Repeater runat="server" ID="EventRepeater">
            <ItemTemplate>
                <div class="form-check">
                    <label class="form-check-label">
                        <input type="checkbox" name="<%#Container.DataItem%>" checked="checked" class="form-check-input">
                        <%#Container.DataItem.ToString().Replace("_"," ")%>
                    </label>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <%
    End If
    %>
    <div style="clear: both;"></div>
</div>