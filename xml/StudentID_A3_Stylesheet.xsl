<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- Output method: XHTML -->
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Root template -->
    <xsl:template match="/">
        <html>
            <head>
                <title>Scout Badges - Available for Cubs</title>
                <style>
                    body {
                    font-family: Arial, sans-serif;
                    margin: 20px;
                    background-color: #f5f5f5;
                    }
                    h1 {
                    color: #2c3e50;
                    text-align: center;
                    border-bottom: 3px solid #3498db;
                    padding-bottom: 10px;
                    }
                    h2 {
                    color: #34495e;
                    margin-top: 30px;
                    background-color: #3498db;
                    color: white;
                    padding: 10px;
                    border-radius: 5px;
                    }
                    table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 20px;
                    background-color: white;
                    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
                    }
                    th {
                    background-color: #2c3e50;
                    color: white;
                    padding: 12px;
                    text-align: left;
                    }
                    td {
                    padding: 10px;
                    border-bottom: 1px solid #ddd;
                    }
                    tr:hover {
                    background-color: #f0f0f0;
                    }
                    .available {
                    color: green;
                    font-weight: bold;
                    }
                    .not-available {
                    color: red;
                    font-weight: bold;
                    }
                    .activity {
                    background-color: #e8f5e9;
                    }
                    .development {
                    background-color: #fff3e0;
                    }
                    .footer {
                    margin-top: 40px;
                    padding: 20px;
                    background-color: #34495e;
                    color: white;
                    text-align: center;
                    border-radius: 5px;
                    }
                    .badge-count {
                    text-align: center;
                    font-size: 18px;
                    margin: 20px 0;
                    padding: 15px;
                    background-color: #3498db;
                    color: white;
                    border-radius: 5px;
                    }
                </style>
            </head>
            <body>
                <h1>Scout Badges Information System</h1>
                <h2>Badges Available for Cub Scouts</h2>

                <!-- Badge Count Display -->
                <div class="badge-count">
                    Total Badges Available for Cubs: <xsl:value-of select="count(badges/badge[levels/availability[@level='cub' and text()='Available']])"/>
                </div>

                <!-- Activity Badges Section -->
                <h2>Activity Badges</h2>
                <table>
                    <tr>
                        <th>Badge ID</th>
                        <th>Badge n</th>
                        <th>Description</th>
                        <th>Beaver Status</th>
                        <th>Cub Status</th>
                        <th>Scout Status</th>
                    </tr>
                    <!-- Filter: Only Activity Badges available for Cubs, sorted by name -->
                    <xsl:for-each select="badges/badge[@type='activity' and levels/availability[@level='cub' and text()='Available']]">
                        <xsl:sort select="name" order="ascending"/>
                        <tr class="activity">
                            <td><xsl:value-of select="@id"/></td>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="description"/></td>
                            <!-- Conditional Display for Beaver Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='beaver' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                            <!-- Conditional Display for Cub Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='cub' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                            <!-- Conditional Display for Scout Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='scout' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>

                <!-- Development Badges Section -->
                <h2>Development Badges</h2>
                <table>
                    <tr>
                        <th>Badge ID</th>
                        <th>Badge n</th>
                        <th>Description</th>
                        <th>Beaver Status</th>
                        <th>Cub Status</th>
                        <th>Scout Status</th>
                    </tr>
                    <!-- Filter: Only Development Badges available for Cubs, sorted by name -->
                    <xsl:for-each select="badges/badge[@type='development' and levels/availability[@level='cub' and text()='Available']]">
                        <xsl:sort select="name" order="ascending"/>
                        <tr class="development">
                            <td><xsl:value-of select="@id"/></td>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="description"/></td>
                            <!-- Conditional Display for Beaver Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='beaver' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                            <!-- Conditional Display for Cub Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='cub' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                            <!-- Conditional Display for Scout Status -->
                            <td>
                                <xsl:choose>
                                    <xsl:when test="levels/availability[@level='scout' and text()='Available']">
                                        <span class="available">✓ Available</span>
                                    </xsl:when>
                                    <xsl:otherwise>
                                        <span class="not-available">✗ Not Available</span>
                                    </xsl:otherwise>
                                </xsl:choose>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>

                <!-- Footer Information -->
                <div class="footer">
                    <h3>About This System</h3>
                    <p>This page displays Scout badges that are available for Cub Scouts.</p>
                    <p>Badges are categorized into Activity Badges (green background) and Development Badges (orange background).</p>
                    <p>Data is filtered to show only badges available at Cub level and sorted alphabetically by badge name.</p>
                    <p style="margin-top: 20px; font-size: 12px;">
                        © 2024 Scout Association Badge Information System<br/>
                        Generated using XSLT Transformation Technology<br/>
                        Assessment 3 - XML and Web Technologies
                    </p>
                </div>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>