.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.embfile_add
====================

.. class:: Document
   :no-index:

    .. index::
        pair: filename; Document.embfile_add
        pair: ufilename; Document.embfile_add
        pair: desc; Document.embfile_add

    .. method:: embfile_add(name, buffer, filename=None, ufilename=None, desc=None)

        * Changed in v1.14.16: The sequence of positional parameters "name" and "buffer" has been changed to comply with the call pattern of other functions.

        PDF only: Embed a new file. All string parameters except the name may be unicode (in previous versions, only ASCII worked correctly). File contents will be compressed (where beneficial).

        :arg str name: entry identifier, **must not already exist**.
        :arg bytes,bytearray,BytesIO buffer: file contents.

        *(Changed in v1.14.13)* *io.BytesIO* is now also supported.

        :arg str filename: optional filename. Documentation only, will be set to *name* if `None`.
        :arg str ufilename: optional unicode filename. Documentation only, will be set to *filename* if `None`.
        :arg str desc: optional description. Documentation only, will be set to *name* if `None`.

        :rtype: int
        :returns: *(Changed in v1.18.13)* The method now returns the :data:`xref` of the inserted file. In addition, the file object now will be automatically given the PDF keys `/CreationDate` and `/ModDate` based on the current date-time.



.. include:: ../footer.rst
