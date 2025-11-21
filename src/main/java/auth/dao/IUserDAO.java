package auth.dao;

import auth.model.User;

public interface IUserDAO {
    User findByEmail(String email);
    User findByUsername(String username);
    void save(User user);
}
