#If NET
using System.Collections.Generic;
using DevExpress.AI.Demos.Models;

namespace DevExpress.AI.Demos.Services.AGUIServerTools {
    public interface IAGUIServerToolsOrderRepository {
        IReadOnlyList<OrderSummary> GetOrders();
        OrderDetails GetOrderDetails(string orderId);
        DeletedOrderResult DeleteOrder(string orderId);
    }
}
#End If
