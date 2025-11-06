package foodplanner.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

@WebServlet("/feedback")   // URL mapping
public class FeedbackServlet extends HttpServlet {

    // ✅ Handles GET request (when clicking the Feedback link in navbar)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to JSP page
        request.getRequestDispatcher("/WEB-INF/jsp/feedbacks.jsp").forward(request, response);
    }

    // ✅ Handles POST request (when submitting feedback form)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String comment = request.getParameter("comment");
        String rating = request.getParameter("rating");

        try {
            // Path to feedbacks.xml in webapp root
            String xmlFilePath = getServletContext().getRealPath("feedbacks.xml");
            File xmlFile = new File(xmlFilePath);

            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc;

            // Load existing XML or create new
            if (xmlFile.exists()) {
                doc = db.parse(xmlFile);
            } else {
                doc = db.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            // Create new feedback element
            Element feedback = doc.createElement("feedback");

            Element n = doc.createElement("name");
            n.appendChild(doc.createTextNode(name));
            feedback.appendChild(n);

            Element e = doc.createElement("email");
            e.appendChild(doc.createTextNode(email));
            feedback.appendChild(e);

            Element s = doc.createElement("subject");
            s.appendChild(doc.createTextNode(subject));
            feedback.appendChild(s);

            Element c = doc.createElement("comment");
            c.appendChild(doc.createTextNode(comment));
            feedback.appendChild(c);

            Element r = doc.createElement("rating");
            r.appendChild(doc.createTextNode(rating));
            feedback.appendChild(r);

            // Append feedback to root element
            doc.getDocumentElement().appendChild(feedback);

            // Save updated XML
            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer();
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            DOMSource source = new DOMSource(doc);
            StreamResult result = new StreamResult(xmlFile);
            transformer.transform(source, result);

            // ✅ Redirect to GET → avoids resubmission on refresh
            response.sendRedirect(request.getContextPath() + "/feedback");

        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
}
