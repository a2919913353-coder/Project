<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/CnGame">
        <html>
            <head>
                <title>XSL-Example</title>
            </head>
            <body style="text-align: center">
                <h1>
                    <xsl:value-of select="count(Opponent)"/>
                </h1>
                <h1>
                    <xsl:value-of select="Opponent[position() = last()]"/>
                </h1>
                <h1>
                    <xsl:value-of select="Opponent[position() &lt;=2]"/>
                </h1>
                <h1>
                    <xsl:value-of select="count(/rooms/room)"/>
                </h1>
                <h1>
                    <xsl:value-of select="id('R301')"/>
                </h1>
                <h1>
                    <xsl:value-of select="local-name(/ns:Coach  )"/>
                </h1>
                <table border="1" style="text-align: center">
                    <thead>
                        <tr>
                            <td>Team Name</td>
                            <td>Coach</td>
                            <td>Coach Age</td>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="Opponent[position() &lt;= 2]">
                            <tr>
                                <td>
                                    <xsl:value-of select="TeamName"/>
                                </td>
                                <td>
                                    <xsl:value-of select="Coach/CoachName"/>
                                </td>
                                <td>
                                    <xsl:value-of select="Coach/Age"/>
                                </td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>