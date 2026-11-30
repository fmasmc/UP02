using System;
using System.Collections.Generic;

namespace ReadCity.ModelsNew;

public partial class UserRole
{
    public string? RoleName { get; set; }

    public int IdRole { get; set; }

    public virtual ICollection<User> Users { get; set; } = new List<User>();
}
