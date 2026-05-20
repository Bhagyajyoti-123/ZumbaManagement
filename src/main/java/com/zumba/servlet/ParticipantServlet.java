package com.zumba.servlet;

import com.zumba.dao.ParticipantDAO;
import com.zumba.model.Participant;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/ParticipantController")
public class ParticipantServlet extends HttpServlet {

    private final ParticipantDAO dao = new ParticipantDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {
                Participant p = new Participant(
                    Integer.parseInt(req.getParameter("pid")),
                    req.getParameter("name"),
                    req.getParameter("phone"),
                    req.getParameter("email"),
                    Integer.parseInt(req.getParameter("bid"))
                );
                dao.addParticipant(p);
                res.sendRedirect("ParticipantController?action=list");

            } else if ("update".equals(action)) {
                Participant p = new Participant(
                    Integer.parseInt(req.getParameter("pid")),
                    req.getParameter("name"),
                    req.getParameter("phone"),
                    req.getParameter("email"),
                    Integer.parseInt(req.getParameter("bid"))
                );
                dao.updateParticipant(p);
                res.sendRedirect("ParticipantController?action=list");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("list".equals(action) || action == null) {
                List<Participant> participants = dao.getAllParticipants();
                req.setAttribute("participants", participants);
                req.getRequestDispatcher("/jsp/participant-list.jsp").forward(req, res);

            } else if ("delete".equals(action)) {
                int pid = Integer.parseInt(req.getParameter("pid"));
                dao.deleteParticipant(pid);
                res.sendRedirect("ParticipantController?action=list");

            } else if ("edit".equals(action)) {
                int pid = Integer.parseInt(req.getParameter("pid"));
                Participant p = dao.getParticipantById(pid);
                req.setAttribute("participant", p);
                req.getRequestDispatcher("/jsp/update-participant.jsp").forward(req, res);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
