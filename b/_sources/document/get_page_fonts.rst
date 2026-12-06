.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.get_page_fonts
=======================

.. class:: Document
   :no-index:

    .. method:: get_page_fonts(pno, full=False)

        PDF only: Return a list of all fonts (directly or indirectly) referenced by the page object definition.

        :arg int pno: page number, 0-based, `-∞ < pno < page_count`.
        :arg bool full: whether to also include the referencer's :data:`xref`. If ``True``, the returned items are one entry longer. Use this option if you need to know, whether the page directly references the font. In this case the last entry is 0. If the font is referenced by an `/XObject` of the page, you will find its :data:`xref` here.

        :rtype: list

        :returns: a list of fonts referenced by the object definition of the page. Each entry looks like:

        `(xref, ext, type, basefont, name, encoding, referencer)`

            * ``xref`` (*int*) is the font object number (may be zero if the PDF uses one of the builtin fonts directly)
            * ``ext`` (*str*) font file extension (e.g. "ttf", see :ref:`FontExtensions`)
            * ``type`` (*str*) is the font type (like "Type1" or "TrueType" etc.)
            * ``basefont`` (*str*) is the base font name,
            * ``name`` (*str*) is the symbolic name, by which the font is referenced
            * ``encoding`` (*str*) the font's character encoding if different from its built-in encoding (:ref:`AdobeManual`, p. 254):
            * ``referencer`` (*int* optional) the :data:`xref` of the referencer. Zero if directly referenced by the page, otherwise the xref of an XObject. Only present if *full=True*.

        Example::

            >>> pprint(doc.get_page_fonts(0, full=False))
            [(12, 'ttf', 'TrueType', 'FNUUTH+Calibri-Bold', 'R8', ''),
            (13, 'ttf', 'TrueType', 'DOKBTG+Calibri', 'R10', ''),
            (14, 'ttf', 'TrueType', 'NOHSJV+Calibri-Light', 'R12', ''),
            (15, 'ttf', 'TrueType', 'NZNDCL+CourierNewPSMT', 'R14', ''),
            (16, 'ttf', 'Type0', 'MNCSJY+SymbolMT', 'R17', 'Identity-H'),
            (17, 'cff', 'Type1', 'UAEUYH+Helvetica', 'R20', 'WinAnsiEncoding'),
            (18, 'ttf', 'Type0', 'ECPLRU+Calibri', 'R23', 'Identity-H'),
            (19, 'ttf', 'Type0', 'TONAYT+CourierNewPSMT', 'R27', 'Identity-H')]

        .. note::
            * This list has no duplicate entries: the combination of :data:`xref`, *name* and *referencer* is unique.
            * In general, this is a true superset of the fonts actually in use by this page. The PDF creator may e.g. have specified some global list, of which each page make only partial use.
            * Be aware that font names returned by some variants of :meth:`Page.get_text` (respectively :ref:`TextPage` methods) need not (exactly) equal the base font name shown here. Reasons for any differences include:

            - This method always shows any subset prefixes (the pattern ``ABCDEF+``), whereas text extractions do not do this by default.
            - Text extractions use the base library to access the font name, which has a length cap of 31 bytes and generally interrogates the font file binary to access the name. Method ``get_page_fonts()`` however looks at the PDF definition source.
            - Text extractions work for all supported document types in exactly the same way -- not just for PDFs. Consequently they do not contain PDF-specifics.


.. include:: ../footer.rst
