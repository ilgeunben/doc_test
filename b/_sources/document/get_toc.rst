.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.get_toc
================

.. class:: Document
   :no-index:

    .. method:: get_toc(simple=True)

        Creates a table of contents (TOC) out of the document's outline chain.

        :arg bool simple: Indicates whether a simple or a detailed TOC is required. If ``False``, each item of the list also contains a dictionary with :ref:`linkDest` details for each outline entry.

        :rtype: list

        :returns: a list of lists. Each entry has the form *[lvl, title, page, dest]*. Its entries have the following meanings:

        * *lvl* -- hierarchy level (positive *int*). The first entry is always 1. Entries in a row are either **equal**, **increase** by 1, or **decrease** by any number.
        * *title* -- title (*str*)
        * *page* -- 1-based source page number (*int*). `-1` if no destination or outside document.
        * *dest* -- (*dict*) included only if *simple=False*. Contains details of the TOC item as follows:

            - kind: destination kind, see :ref:`linkDest Kinds`.
            - file: filename if kind is :data:`LINK_GOTOR` or :data:`LINK_LAUNCH`.
            - page: target page, 0-based, :data:`LINK_GOTOR` or :data:`LINK_GOTO` only.
            - to: position on target page (:ref:`Point`).
            - zoom: (float) zoom factor on target page.
            - xref: :data:`xref` of the item (0 if no PDF).
            - color: item color in PDF RGB format `(red, green, blue)`, or omitted (always omitted if no PDF).
            - bold: true if bold item text or omitted. PDF only.
            - italic: true if italic item text, or omitted. PDF only.
            - collapse: true if sub-items are folded, or omitted. PDF only.
            - nameddest: target name if kind=4. PDF only. (New in 1.23.7.)



.. include:: ../footer.rst
