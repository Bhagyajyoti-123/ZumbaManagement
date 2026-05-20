package com.zumba.servlet;

import com.zumba.dao.BatchDAO;
import com.zumba.model.Batch;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/BatchController")
public class BatchServlet extends HttpServlet {

    private final BatchDAO dao = new BatchDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {
                Batch b = new Batch(
                    Integer.parseInt(req.getParameter("bid")),
                    req.getParameter("batchName"),
                    req.getParameter("timing")
                );
                dao.addBatch(b);
                res.sendRedirect("BatchController?action=list");

            } else if ("update".equals(action)) {
                Batch b = new Batch(
                    Integer.parseInt(req.getParameter("bid")),
                    req.getParameter("batchName"),
                    req.getParameter("timing")
                );
                dao.updateBatch(b);
                res.sendRedirect("BatchController?action=list");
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
                List<Batch> batches = dao.getAllBatches();
                req.setAttribute("batches", batches);
                req.getRequestDispatcher("/jsp/batch-list.jsp").forward(req, res);

            } else if ("delete".equals(action)) {
                int bid = Integer.parseInt(req.getParameter("bid"));
                dao.deleteBatch(bid);
                res.sendRedirect("BatchController?action=list");

            } else if ("edit".equals(action)) {
                int bid = Integer.parseInt(req.getParameter("bid"));
                Batch b = dao.getBatchById(bid);
                req.setAttribute("batch", b);
                req.getRequestDispatcher("/jsp/update-batch.jsp").forward(req, res);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
