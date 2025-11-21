package auth.service;

import java.sql.SQLException;

import auth.dao.IUserDAO;
import auth.dao.UserDAO;
import auth.model.User;

public class UserService implements IUserService {

    private IUserDAO dao;

    public UserService() {
        try {
            dao = new UserDAO();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public boolean register(User user) {
        if (dao.findByEmail(user.getEmail()) != null) return false;
        user.setPasswordHash(PasswordUtils.hashPassword(user.getPasswordHash()));
        dao.save(user);
        return true;
    }

    @Override
    public User login(String email, String password) {
        User user = dao.findByEmail(email);
        if (user == null) return null;
        if (PasswordUtils.verifyPassword(password, user.getPasswordHash()))
            return user;
        return null;
    }
}
