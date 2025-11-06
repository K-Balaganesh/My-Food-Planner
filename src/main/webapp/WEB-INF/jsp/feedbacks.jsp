<%@ page import="java.io.*, javax.xml.parsers.*, javax.xml.xpath.*, org.w3c.dom.*" %>
<%@ page import="javax.xml.transform.*, javax.xml.transform.dom.DOMSource, javax.xml.transform.stream.StreamResult" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Food Project - Feedback</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f9f9f9;
        }

        .form-container {
            max-width: 500px; /* Form stays small */
            margin: 0 auto 30px auto; /* Centered */
        }

        h2 {
            color: #333;
            margin-top: 30px;
            text-align: center;
        }

        form {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        input, textarea {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            width: 100%;
            background: #28a745;
            color: #fff;
            border: none;
            cursor: pointer;
            padding: 10px;
            margin-top: 10px;
            border-radius: 4px;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background: #218838;
        }

        .table-container {
            width: 100%; /* Table container full width */
            overflow-x: auto; /* Scroll horizontally if needed */
            margin-top: 20px;
        }

        table {
            width: 100%; /* Full width table */
            border-collapse: collapse;
            background: #fff;
            table-layout: fixed;
            word-wrap: break-word;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: left;
            font-size: 14px;
        }

        th {
            background: #f2f2f2;
        }

        .highlight {
            background: #d4edda;
        }

        @media (max-width: 600px) {
            th, td {
                font-size: 12px;
                padding: 6px;
            }

            input, textarea, input[type="submit"] {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>Submit Your Feedback</h2>
    <form action="${pageContext.request.contextPath}/feedback" method="post">
        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Subject:</label>
        <input type="text" name="subject" required>

        <label>Comment:</label>
        <textarea name="comment" rows="4" required></textarea>

        <label>Rating (1-5):</label>
        <input type="number" name="rating" min="1" max="5" required>

        <input type="submit" value="Submit Feedback">
    </form>
</div>

<div class="table-container">
    <%
        try {
            String xmlPath = application.getRealPath("feedbacks.xml");
            File xmlFile = new File(xmlPath);

            if (xmlFile.exists()) {
                DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
                DocumentBuilder db = dbf.newDocumentBuilder();
                Document doc = db.parse(xmlFile);

                NodeList allFeedbacks = doc.getElementsByTagName("feedback");

                // Show all feedbacks
                out.println("<h2>All Feedbacks</h2>");
                out.println("<table>");
                out.println("<tr><th>Name</th><th>Email</th><th>Subject</th><th>Comment</th><th>Rating</th></tr>");
                for (int i = 0; i < allFeedbacks.getLength(); i++) {
                    Element fb = (Element) allFeedbacks.item(i);
                    String name = fb.getElementsByTagName("name").item(0).getTextContent();
                    String email = fb.getElementsByTagName("email").item(0).getTextContent();
                    String subject = fb.getElementsByTagName("subject").item(0).getTextContent();
                    String comment = fb.getElementsByTagName("comment").item(0).getTextContent();
                    String rating = fb.getElementsByTagName("rating").item(0).getTextContent();

                    out.println("<tr><td>" + name + "</td><td>" + email + "</td><td>" + subject +
                                "</td><td>" + comment + "</td><td>" + rating + "</td></tr>");
                }
                out.println("</table>");

                // Show feedbacks with rating > 3
                out.println("<h2>Feedbacks with Rating > 3</h2>");
                XPathFactory xpf = XPathFactory.newInstance();
                XPath xpath = xpf.newXPath();
                String expression = "/feedbacks/feedback[rating>3]";
                NodeList highRatings = (NodeList) xpath.evaluate(expression, doc, XPathConstants.NODESET);

                if (highRatings.getLength() > 0) {
                    out.println("<table>");
                    out.println("<tr><th>Name</th><th>Email</th><th>Subject</th><th>Comment</th><th>Rating</th></tr>");
                    for (int i = 0; i < highRatings.getLength(); i++) {
                        Element fb = (Element) highRatings.item(i);
                        String name = fb.getElementsByTagName("name").item(0).getTextContent();
                        String email = fb.getElementsByTagName("email").item(0).getTextContent();
                        String subject = fb.getElementsByTagName("subject").item(0).getTextContent();
                        String comment = fb.getElementsByTagName("comment").item(0).getTextContent();
                        String rating = fb.getElementsByTagName("rating").item(0).getTextContent();

                        out.println("<tr class='highlight'><td>" + name + "</td><td>" + email +
                                    "</td><td>" + subject + "</td><td>" + comment + "</td><td>" +
                                    rating + "</td></tr>");
                    }
                    out.println("</table>");
                } else {
                    out.println("<p>No high-rating feedbacks yet.</p>");
                }
            } else {
                out.println("<p>No feedback available yet.</p>");
            }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>
</div>
</body>
</html>
