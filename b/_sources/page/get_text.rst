.. include:: ../header.rst


Page.get_text
=============

.. class:: Page
   :no-index:

   .. index::
      pair: blocks; Page.get_text
      pair: dict; Page.get_text
      pair: clip; Page.get_text
      pair: flags; Page.get_text
      pair: html; Page.get_text
      pair: json; Page.get_text
      pair: rawdict; Page.get_text
      pair: text; Page.get_text
      pair: words; Page.get_text
      pair: xhtml; Page.get_text
      pair: xml; Page.get_text
      pair: textpage; Page.get_text
      pair: sort; Page.get_text
      pair: delimiters; Page.get_text

   .. method:: get_text(option,*, clip=None, flags=None, textpage=None, sort=False, delimiters=None)

      Retrieves the content of a page in a variety of formats. Depending on the ``flags`` value, this may include text, images and several other object types. The method is a wrapper for multiple :ref:`TextPage` methods by choosing the output option `opt` as follows:

      * "text" -- :meth:`TextPage.extractTEXT`, default. Always includes **text only.**
      * "blocks" -- :meth:`TextPage.extractBLOCKS`. Includes text and **may** include image meta information.
      * "words" -- :meth:`TextPage.extractWORDS`. Always includes **text only.**
      * "html" -- :meth:`TextPage.extractHTML`. May include text and images.
      * "xhtml" -- :meth:`TextPage.extractXHTML`. May include text and images.
      * "xml" -- :meth:`TextPage.extractXML`. Always includes **text only.**
      * "dict" -- :meth:`TextPage.extractDICT`. May include text and images.
      * "json" -- :meth:`TextPage.extractJSON`. May include text and images.
      * "rawdict" -- :meth:`TextPage.extractRAWDICT`. May include text and images.
      * "rawjson" -- :meth:`TextPage.extractRAWJSON`. May include text and images.

      :arg str opt: A string indicating the requested format, one of the above. A mixture of upper and lower case is supported.

      :arg rect-like clip: restrict the extraction to this rectangle. If ``None`` (default), the visible part of the page is taken. Any content (text, images) that is **not fully contained** in ``clip`` will be completely omitted. To avoid clipping altogether use ``clip=pymupdf.INFINITE_RECT()``. Only then the extraction will contain all items. This parameter has **no effect** on options "html", "xhtml" and "xml".

      :arg int flags: indicator bits to control whether to include images or how text should be handled with respect to white spaces and :data:`ligatures`. See :ref:`TextPreserve` for available indicators and :ref:`text_extraction_flags` for default settings. (New in v1.16.2)

      :arg textpage: use a previously created :ref:`TextPage`. This reduces execution time **very significantly:** by more than 50% and up to 95%, depending on the extraction option. If specified, the 'flags' and 'clip' arguments are ignored, because they are textpage-only properties. If omitted, a new, temporary textpage will be created.

      :arg bool sort: sort the output by vertical, then horizontal coordinates. In many cases, this should suffice to generate a "natural" reading order. Has no effect on (X)HTML and XML. For options "blocks", "dict", "json", "rawdict", "rawjson", sorting happens by coordinates `(y1, x0)` of the respective block bbox. For options "words" and "text", the text lines are completely re-synthesized to follow the reading sequence and appearance in the document -- which even establishes the original layout to some extent.

      :arg str delimiters: use these characters as *additional* word separators with the "words" output option (ignored otherwise). By default, all white spaces (including non-breaking space `0xA0`) indicate start and end of a word. Now you can specify more characters causing this. For instance, the default will return `"john.doe@outlook.com"` as **one** word. If you specify `delimiters="@."` then the **four** words `"john"`, `"doe"`, `"outlook"`, `"com"` will be returned. Other possible uses include ignoring punctuation characters `delimiters=string.punctuation`. The "word" strings will not contain any delimiting character. (New in v1.23.5)

      :rtype: *str, list, dict*
      :returns: The page's content as a string, a list or a dictionary. Refer to the corresponding :ref:`TextPage` method for details.

      .. note::

        1. You can use this method as a **document conversion tool** from :ref:`any supported document type<Supported_File_Types>` to one of TEXT, HTML, XHTML or XML documents.
        2. The inclusion of text via the *clip* parameter is decided on a by-character level: a character becomes part of the output, if its bbox is contained in `clip`. This **deviates** from the algorithm used in redaction annotations: a character will be **removed if its bbox intersects** any redaction annotation.

      |history_begin|

      * Changed in v1.19.0: added `textpage` parameter
      * Changed in v1.19.1: added `sort` parameter
      * Changed in v1.19.6: added new constants for defining default flags per method.
      * Changed in v1.23.5: added `delimiters` parameter
      * Changed in v1.24.11: changed the effect of `sort_True` for "text" and "words" to closely follow natural reading sequence.

      |history_end|


.. include:: ../footer.rst
