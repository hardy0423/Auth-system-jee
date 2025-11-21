<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="auth.model.User" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord - Mon Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<body>
    <!-- Header Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-brand">
                <h2>Mon Application</h2>
            </div>
            <div class="nav-menu">
                <span class="user-welcome">Bonjour, <strong>${sessionScope.user.username}</strong></span>
                <div class="user-dropdown">
                    <button class="user-avatar">
                        ${sessionScope.user.username.substring(0, 1).toUpperCase()}
                    </button>
                    <div class="dropdown-content">
                        <a href="#" class="dropdown-item">
                            <span class="dropdown-icon">👤</span>
                            Mon profil
                        </a>
                        <a href="#" class="dropdown-item">
                            <span class="dropdown-icon">⚙️</span>
                            Paramètres
                        </a>
                        <div class="dropdown-divider"></div>
                        <a href="logout" class="dropdown-item logout-item">
                            <span class="dropdown-icon">🚪</span>
                            Se déconnecter
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="dashboard-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <div class="user-info">
                    <div class="user-avatar-large">
                        ${sessionScope.user.username.substring(0, 1).toUpperCase()}
                    </div>
                    <div class="user-details">
                        <h3 class="user-name">${sessionScope.user.username}</h3>
                        <p class="user-email">${sessionScope.user.email}</p>
                    </div>
                </div>
            </div>
            
            <nav class="sidebar-nav">
                <a href="#" class="nav-item active">
                    <span class="nav-icon">🏠</span>
                    Tableau de bord
                </a>
                <a href="#" class="nav-item">
                    <span class="nav-icon">📊</span>
                    Statistiques
                </a>
                <a href="#" class="nav-item">
                    <span class="nav-icon">📝</span>
                    Mes documents
                </a>
                <a href="#" class="nav-item">
                    <span class="nav-icon">👥</span>
                    Utilisateurs
                </a>
                <a href="#" class="nav-item">
                    <span class="nav-icon">🔒</span>
                    Sécurité
                </a>
            </nav>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <div class="content-header">
                <h1>Tableau de bord</h1>
                <p>Bienvenue dans votre espace personnel</p>
            </div>

            <!-- Stats Cards -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon primary">📈</div>
                    <div class="stat-info">
                        <h3 class="stat-value">1,234</h3>
                        <p class="stat-label">Visites aujourd'hui</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon success">✅</div>
                    <div class="stat-info">
                        <h3 class="stat-value">89</h3>
                        <p class="stat-label">Tâches complétées</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-card">
                        <div class="stat-icon warning">⏰</div>
                        <div class="stat-info">
                            <h3 class="stat-value">12</h3>
                            <p class="stat-label">En attente</p>
                        </div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon danger">👥</div>
                    <div class="stat-info">
                        <h3 class="stat-value">256</h3>
                        <p class="stat-label">Utilisateurs</p>
                    </div>
                </div>
            </div>

            <!-- Recent Activity -->
            <div class="content-section">
                <div class="section-header">
                    <h2>Activité récente</h2>
                    <a href="#" class="view-all">Voir tout</a>
                </div>
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-icon">👤</div>
                        <div class="activity-content">
                            <p><strong>Vous</strong> avez créé un nouveau document</p>
                            <span class="activity-time">Il y a 2 minutes</span>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">🔒</div>
                        <div class="activity-content">
                            <p><strong>Vous</strong> avez modifié votre mot de passe</p>
                            <span class="activity-time">Il y a 1 heure</span>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">📧</div>
                        <div class="activity-content">
                            <p><strong>Vous</strong> avez reçu un nouveau message</p>
                            <span class="activity-time">Il y a 3 heures</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="content-section">
                <h2>Actions rapides</h2>
                <div class="actions-grid">
                    <button class="action-btn">
                        <span class="action-icon">➕</span>
                        Nouveau document
                    </button>
                    <button class="action-btn">
                        <span class="action-icon">📊</span>
                        Voir les stats
                    </button>
                    <button class="action-btn">
                        <span class="action-icon">⚙️</span>
                        Paramètres
                    </button>
                    <button class="action-btn">
                        <span class="action-icon">👥</span>
                        Inviter un ami
                    </button>
                </div>
            </div>
        </main>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <p>&copy; 2024 Mon Application. Tous droits réservés.</p>
            <div class="footer-links">
                <a href="#" class="footer-link">Mentions légales</a>
                <a href="#" class="footer-link">Confidentialité</a>
                <a href="#" class="footer-link">Contact</a>
            </div>
        </div>
    </footer>

    <script>
        // Dropdown functionality
        document.querySelector('.user-avatar').addEventListener('click', function(e) {
            e.stopPropagation();
            document.querySelector('.dropdown-content').classList.toggle('show');
        });

        // Close dropdown when clicking outside
        document.addEventListener('click', function() {
            document.querySelector('.dropdown-content').classList.remove('show');
        });

        // Navigation active state
        document.querySelectorAll('.nav-item').forEach(item => {
            item.addEventListener('click', function(e) {
                e.preventDefault();
                document.querySelectorAll('.nav-item').forEach(i => i.classList.remove('active'));
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>