.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.xref_get_keys
======================

.. class:: Document
   :no-index:

    .. method:: xref_get_keys(xref)

        * New in v1.18.7

        PDF only: Return the PDF dictionary keys of the :data:`dictionary` object provided by its xref number.

        :arg int xref: the :data:`xref`. *(Changed in v1.18.10)* Use `-1` to access the special dictionary "PDF trailer".

        :returns: a tuple of dictionary keys present in object :data:`xref`. Examples:

        >>> from pprint import pprint
        >>> import pymupdf
        >>> doc=pymupdf.open("pymupdf.pdf")
        >>> xref = doc.page_xref(0)  # xref of page 0
        >>> pprint(doc.xref_get_keys(xref))  # primary level keys of a page
        ('Type', 'Contents', 'Resources', 'MediaBox', 'Parent')
        >>> pprint(doc.xref_get_keys(-1))  # primary level keys of the trailer
        ('Type', 'Index', 'Size', 'W', 'Root', 'Info', 'ID', 'Length', 'Filter')
        >>>



.. include:: ../footer.rst
