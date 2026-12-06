.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.set_toc_item
=====================

.. class:: Document
   :no-index:

    .. method:: set_toc_item(idx, dest_dict=None, kind=None, pno=None, uri=None, title=None, to=None, filename=None, zoom=0)

        * New in v1.17.7
        * Changed in v1.18.6

        PDF only: Changes the TOC item identified by its index. Change the item **title**, **destination**, **appearance** (color, bold, italic) or collapsing sub-items -- or to remove the item altogether.

        Use this method if you need specific changes for selected entries only and want to avoid replacing the complete TOC. This is beneficial especially when dealing with large table of contents.

        :arg int idx: the index of the entry in the list created by :meth:`Document.get_toc`.
        :arg dict dest_dict: the new destination. A dictionary like the last entry of an item in `doc.get_toc(False)`. Using this as a template is recommended. When given, **all other parameters are ignored** -- except title.
        :arg int kind: the link kind, see :ref:`linkDest Kinds`. If :data:`LINK_NONE`, then all remaining parameter will be ignored, and the TOC item will be removed -- same as :meth:`Document.del_toc_item`. If None, then only the title is modified and the remaining parameters are ignored. All other values will lead to making a new destination dictionary using the subsequent arguments.
        :arg int pno: the 1-based page number, i.e. a value 1 <= pno <= doc.page_count. Required for LINK_GOTO.
        :arg str uri: the URL text. Required for LINK_URI.
        :arg str title: the desired new title. None if no change.
        :arg point_like to: (optional) points to a coordinate on the target page. Relevant for LINK_GOTO. If omitted, a point near the page's top is chosen.
        :arg str filename: required for LINK_GOTOR and LINK_LAUNCH.
        :arg float zoom: use this zoom factor when showing the target page.

        **Example use:** Change the TOC of the SWIG manual to achieve this:

        Collapse everything below top level and show the chapter on Python support in red, bold and italic::

            >>> import pymupdf
            >>> doc=pymupdf.open("SWIGDocumentation.pdf")
            >>> toc = doc.get_toc(False)  # we need the detailed TOC
            >>> # list of level 1 indices and their titles
            >>> lvl1 = [(i, item[1]) for i, item in enumerate(toc) if item[0] == 1]
            >>> for i, title in lvl1:
                    d = toc[i][3]  # get the destination dict
                    d["collapse"] = True  # collapse items underneath
                    if "Python" in title:  # show the 'Python' chapter
                        d["color"] = (1, 0, 0)  # in red,
                        d["bold"] = True  # bold and
                        d["italic"] = True  # italic
                    doc.set_toc_item(i, dest_dict=d)  # update this toc item
            >>> doc.save("NEWSWIG.pdf",garbage=3,deflate=True)

        In the previous example, we have changed only 42 of the 1240 TOC items of the file.


.. include:: ../footer.rst
