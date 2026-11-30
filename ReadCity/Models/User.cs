using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class User
{
    public int? IdUserRole { get; set; }

    public string? UserSurname { get; set; }

    public string? UserName { get; set; }

    public string? UserPatronymic { get; set; }

    public string? Login { get; set; }

    public string? Password { get; set; }

    public int IdUser { get; set; }

    public virtual UserRole? IdUserRoleNavigation { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
