package com.pack1;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebServlet;
import javax.servlet.GenericServlet;
import javax.servlet.RequestDispatcher;

@WebServlet("/fs")
public class FirstServlet extends GenericServlet {

    public void service(ServletRequest req, ServletResponse res)
            throws ServletException, IOException {

        // Get parameters from form
        String empName = req.getParameter("Ename");
        String empIdStr = req.getParameter("EId");
        String empSalStr = req.getParameter("ESal");
        String empExpStr = req.getParameter("EmpExp");

        // Null or empty validation
        if (empName == null || empName.trim().isEmpty() ||
            empIdStr == null || empIdStr.trim().isEmpty() ||
            empSalStr == null || empSalStr.trim().isEmpty() ||
            empExpStr == null || empExpStr.trim().isEmpty()) {
            
            res.getWriter().println("❌ Please fill all fields");
            return;
        }

        // Parse values
        int empId = Integer.parseInt(empIdStr);
        double empSal = Double.parseDouble(empSalStr);
        int empExp = Integer.parseInt(empExpStr);

        // Apply 10% bonus if experience > 5 years
        if (empExp > 5) {
            empSal += empSal * 0.10;
        }

        // Print to console (for debugging)
        System.out.println("Ename = " + empName);
        System.out.println("EId = " + empId);
        System.out.println("ESal = " + empSal);
        System.out.println("EmpExp = " + empExp);

        // Set attributes to pass data to view.jsp
        req.setAttribute("empName", empName);
        req.setAttribute("empId", empId);
        req.setAttribute("empSal", empSal);
        req.setAttribute("empExp", empExp);

        // Forward to view.jsp
        RequestDispatcher rd = req.getRequestDispatcher("view.jsp");
        rd.forward(req, res);
    }
}