<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- 输出设置 -->
    <xsl:output method="text" encoding="UTF-8"/>

    <!-- 匹配根元素 -->
    <xsl:template match="/coursePractice">
        <!-- 遍历每个学生 -->
        <xsl:for-each select="students/student">
            <!-- 定义变量：总分与平均分 -->
            <xsl:variable name="total" select="sum(scores/score)"/>
            <xsl:variable name="avg" select="$total div count(scores/score)"/>

            <!-- 输出 -->
            <xsl:value-of select="concat(
                name, ' — total = ',
                format-number($total, '0.0'),
                ' ; average (rounded) = ',
                round($avg)
            )"/>
            <xsl:text>&#10;</xsl:text> <!-- 换行 -->
            <xsl:value-of  ="name" select=""
            <xsl:variable name="total" select="sum(scores/score)"/>
            <xsl:variable name="avg" select="$total div count(scores/score)"/>
            <xsl:value-of select="concat(
            name, '-email = ',
            format-number($total,'0.00'),
            '; -average = ',
            round($avg)
            )"/>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
