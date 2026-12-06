.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.embfile_upd
====================

.. class:: Document
   :no-index:

    .. index::
        pair: filename; Document.embfile_upd
        pair: ufilename; Document.embfile_upd
        pair: desc; Document.embfile_upd

    .. method:: embfile_upd(item, buffer=None, filename=None, ufilename=None, desc=None)

        PDF only: Change an embedded file given its entry number or name. All parameters are optional. Letting them default leads to a no-operation.

        :arg int/str item: index or name of entry. An integer must be in `range(embfile_count())`.
        :arg bytes,bytearray,BytesIO buffer: the new file content.

        *(Changed in v1.14.13)* *io.BytesIO* is now also supported.

        :arg str filename: the new filename.
        :arg str ufilename: the new unicode filename.
        :arg str desc: the new description.

        *(Changed in v1.18.13)*  The method now returns the :data:`xref` of the file object.

        :rtype: int
        :returns: xref of the file object. Automatically, its `/ModDate` PDF key will be updated with the current date-time.



.. include:: ../footer.rst
