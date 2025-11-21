package auth.service;

import auth.model.User;

public interface IUserService {
    boolean register(User user);
    User login(String email, String password);
}
