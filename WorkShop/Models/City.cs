using System;
using System.Collections.Generic;

namespace ReadCity.Models;

public partial class City
{
    public int IdCity { get; set; }

    public string? Name { get; set; }

    public virtual ICollection<Street> Streets { get; set; } = new List<Street>();
}
