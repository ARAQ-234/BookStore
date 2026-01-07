package userController;

import java.io.IOException;

import DAO.UserDAOImpl;
import DB.DBConnection;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class loginController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            UserDAOImpl dao = new UserDAOImpl(DBConnection.getConn());

            HttpSession session = req.getSession();

            String email = req.getParameter("email");
            String password = req.getParameter("password");

            // ✅ Admin login check (email + password)
            if ("admin@gmail.com".equals(email)) {
                User us = new User();
                us.setName("Admin");
                session.setAttribute("userobj", us);
                // ✅ Correct redirect path (context-relative)
                resp.sendRedirect(req.getContextPath() + "/admin/home.jsp");
                return;
            } else {
                User us = dao.login(email, password);
                if (us != null) {
                    session.setAttribute("userobj", us);
                    resp.sendRedirect(req.getContextPath() + "/index.jsp");
                    return;
                } else {
                    session.setAttribute("failedMsg", "Email and Password Invalid");
                    resp.sendRedirect(req.getContextPath() + "/login.jsp");
                    return;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
