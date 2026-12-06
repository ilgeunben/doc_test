.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.metadata
=================

.. class:: Document
   :no-index:

    .. attribute:: metadata

    Contains the document's meta data as a Python dictionary or `None` (if *is_encrypted=True* and *needPass=True*). Keys are *format*, *encryption*, *title*, *author*, *subject*, *keywords*, *creator*, *producer*, *creationDate*, *modDate*, *trapped*. All item values are strings or `None`.

    Except *format* and *encryption*, for PDF documents, the key names correspond in an obvious way to the PDF keys */Creator*, */Producer*, */CreationDate*, */ModDate*, */Title*, */Author*, */Subject*, */Trapped* and */Keywords* respectively.

    - *format* contains the document format (e.g. 'PDF-1.6', 'XPS', 'EPUB').

    - *encryption* either contains `None` (no encryption), or a string naming an encryption method (e.g. *'Standard V4 R4 128-bit RC4'*). Note that an encryption method may be specified **even if** *needs_pass=False*. In such cases not all permissions will probably have been granted. Check :attr:`Document.permissions` for details.

    - If the date fields contain valid data (which need not be the case at all!), they are strings in the PDF-specific timestamp format "D:<TS><TZ>", where

        - <TS> is the 12 character ISO timestamp *YYYYMMDDhhmmss* (*YYYY* - year, *MM* - month, *DD* - day, *hh* - hour, *mm* - minute, *ss* - second), and

        - <TZ> is a time zone value (time interval relative to GMT) containing a sign ('+' or '-'), the hour (*hh*), and the minute (*'mm'*, note the apostrophes!).

    - A Paraguayan value might hence look like *D:20150415131602-04'00'*, which corresponds to the timestamp April 15, 2015, at 1:16:02 pm local time Asuncion.

    :type: dict

    .. Attribute:: name

    Contains the *filename* or *filetype* value with which *Document* was created.

    :type: str

    .. Attribute:: page_count

    Contains the number of pages of the document. May return 0 for documents with no pages. Function `len(doc)` will also deliver this result.

    :type: int

    .. Attribute:: chapter_count

    * New in v1.17.0

    Contains the number of chapters in the document. Always at least 1. Relevant only for document types with chapter support (EPUB currently). Other documents will return 1.

    :type: int

    .. Attribute:: last_location

    * New in v1.17.0

    Contains (chapter, pno) of the document's last page. Relevant only for document types with chapter support (EPUB currently). Other documents will return `(0, page_count - 1)` and `(0, -1)` if it has no pages.

    :type: int

    .. Attribute:: FormFonts

    A list of form field font names defined in the */AcroForm* object. `None` if not a PDF.

    :type: list


.. include:: ../footer.rst
