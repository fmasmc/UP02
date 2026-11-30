using Microsoft.EntityFrameworkCore;
using ReadCity.ModelsNew;

namespace ReadCity.Repositories;

public class UserRepository
{
    public User? FindByCredentials(string login, string password)
    {
        using var db = new Up02Context();

        return db.Users
            .AsNoTracking()
            .Include(user => user.IdUserRoleNavigation)
            .FirstOrDefault(user => user.Login == login && user.Password == password);
    }
}
