<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Mon Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <h1 class="login-title">Connexion</h1>
                <p class="login-subtitle">Accédez à votre compte</p>
            </div>

            <!-- Messages d'alerte -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    <span class="alert-icon">⚠</span>
                    ${error}
                </div>
            </c:if>
            <c:if test="${param.registered == '1'}">
                <div class="alert alert-success">
                    <span class="alert-icon">✓</span>
                    Inscription réussie. Veuillez vous connecter.
                </div>
            </c:if>

            <!-- Formulaire de connexion -->
            <form method="post" action="login" class="login-form">
                <div class="form-group">
                    <label for="email" class="form-label">Adresse email</label>
                    <input type="email" id="email" name="email" class="form-input" 
                           placeholder="votre@email.com" required>
                </div>

                <div class="form-group">
                    <label for="password" class="form-label">Mot de passe</label>
                    <input type="password" id="password" name="password" class="form-input" 
                           placeholder="Votre mot de passe" required>
                </div>

                <button type="submit" class="btn btn-primary btn-full">
                    Se connecter
                </button>
            </form>

            <div class="login-footer">
                <p class="register-link">
                    Pas encore de compte ? 
                    <a href="register" class="link">Créer un compte</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>