using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class User
{
    public int? Role { get; set; }

    public string? SecondName { get; set; }

    public string? FirstName { get; set; }

    public string? LastName { get; set; }

    public string? Login { get; set; }

    public string? Password { get; set; }

    public int IdUser { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual Role? RoleNavigation { get; set; }
}
