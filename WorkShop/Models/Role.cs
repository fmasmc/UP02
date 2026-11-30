using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class Role
{
    public string? Name { get; set; }

    public int IdRole { get; set; }

    public virtual ICollection<User> Users { get; set; } = new List<User>();
}
