.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.layout
===============

.. class:: Document
   :no-index:

    .. index::
        pair: fontsize; Document.layout
        pair: rect; Document.layout
        pair: width; Document.layout
        pair: height; Document.layout

    .. method:: layout(rect=None, width=0, height=0, fontsize=11)

        Re-paginate ("reflow") the document based on the given page dimension and fontsize. This only affects some document types like e-books and HTML. Ignored if not supported. Supported documents have ``True`` in property :attr:`is_reflowable`.

        :arg rect_like rect: desired page size. Must be finite, not empty and start at point (0, 0).
        :arg float width: use it together with ``height`` as alternative to ``rect``.
        :arg float height: use it together with ``width`` as alternative to ``rect``.
        :arg float fontsize: the desired default fontsize.


.. include:: ../footer.rst
