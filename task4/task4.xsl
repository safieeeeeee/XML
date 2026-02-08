<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:strip-space elements="*"/>

  <xsl:param name="root-parent" select="'0'"/>

  <xsl:template match="/">
    <items>
      <xsl:apply-templates select="ul/li"/>
    </items>
  </xsl:template>

  <xsl:template match="li">
    <item>
      <xsl:attribute name="id">
        <xsl:value-of select="@data-id"/>
      </xsl:attribute>
      <xsl:attribute name="parentid">
        <xsl:choose>
          <xsl:when test="ancestor::li[1]">
            <xsl:value-of select="ancestor::li[1]/@data-id"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="$root-parent"/>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:attribute>
      <xsl:attribute name="author">
        <xsl:value-of select="normalize-space(b)"/>
      </xsl:attribute>
      <xsl:value-of select="normalize-space(span)"/>
    </item>
    <xsl:apply-templates select="ul/li"/>
  </xsl:template>
</xsl:stylesheet>
