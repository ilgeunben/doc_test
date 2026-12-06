.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.delete_pages
=====================

.. class:: Document
   :no-index:

    .. method:: delete_pages(*args, **kwds)

        * Changed in v1.18.13: more flexibility specifying pages to delete.
        * Changed in v1.18.14: support Python's `del` statement.

        PDF only: Delete multiple pages given as 0-based numbers.

        **Format 1:** Use keywords. Represents the old format. A contiguous range of pages is removed.
        * "from_page": first page to delete. Zero if omitted.
        * "to_page": last page to delete. Last page in document if omitted. Must not be less then "from_page".

        **Format 2:** Two page numbers as positional parameters. Handled like Format 1.

        **Format 3:** One positional integer parameter. Equivalent to :meth:`Page.delete_page`.

        **Format 4:** One positional parameter of type *list*, *tuple* or *range()* of page numbers. The items of this sequence may be in any order and may contain duplicates.

        **Format 5:** *(New in v1.18.14)* Using the Python `del` statement and index / slice notation is now possible.

        .. note::

            *(Changed in v1.14.17, optimized in v1.17.7)* In an effort to maintain a valid PDF structure, this method and :meth:`delete_page` will also deactivate items in the table of contents which point to deleted pages. "Deactivation" here means, that the bookmark will point to nowhere and the title will be shown grayed-out by supporting PDF viewers. The overall TOC structure is left intact.

            It will also remove any **links on remaining pages** which point to a deleted one. This action may have an extended response time for documents with many pages.

            Following examples will all delete pages 500 through 519:

            * `doc.delete_pages(500, 519)`
            * `doc.delete_pages(from_page=500, to_page=519)`
            * `doc.delete_pages((500, 501, 502, ... , 519))`
            * `doc.delete_pages(range(500, 520))`
            * `del doc[500:520]`
            * `del doc[(500, 501, 502, ... , 519)]`
            * `del doc[range(500, 520)]`

            For the :ref:`AdobeManual` the above takes about 0.6 seconds, because the remaining 1290 pages must be cleaned from invalid links.

            In general, the performance of this method is dependent on the number of remaining pages -- **not** on the number of deleted pages: in the above example, **deleting all pages except** those 20, will need much less time.



.. include:: ../footer.rst
