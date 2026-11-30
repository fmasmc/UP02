using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class Order
{
    public int IdOrder { get; set; }

    public DateOnly? OrderDate { get; set; }

    public DateOnly? OrderDeliveryDate { get; set; }

    public int? IdOrderPointAdress { get; set; }

    public int? IdUser { get; set; }

    public int? RetrievalCode { get; set; }

    public int? IdStatus { get; set; }

    public virtual OrdersPointAdress? IdOrderPointAdressNavigation { get; set; }

    public virtual OrderStatus? IdStatusNavigation { get; set; }

    public virtual User? IdUserNavigation { get; set; }

    public virtual ICollection<ProductsInOrder> ProductsInOrders { get; set; } = new List<ProductsInOrder>();
}
