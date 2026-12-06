.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.__init__
=================

.. class:: Document
   :no-index:

    .. index::
        pair: filename; open
        pair: stream; open
        pair: filetype; open
        pair: rect; open
        pair: width; open
        pair: height; open
        pair: fontsize; open
        pair: open; Document
        pair: filename; Document
        pair: stream; Document
        pair: filetype; Document
        pair: rect; Document
        pair: width; Document
        pair: height; Document
        pair: fontsize; Document

    .. method:: __init__(self, filename=None, stream=None, filetype=None, archive=None, rect=None, width=0, height=0, fontsize=11)

        Create a ``Document`` object.

        * With default parameters, a **new empty PDF** document will be created.
        * If ``stream`` is given, then the document is created from memory.
        * If ``stream`` is `None`, then a document is created from the file given by ``filename``.

        :arg str,pathlib filename: A UTF-8 string or ``pathlib.Path`` object containing a file path. The document type is always determined from the file content.  The ``filetype`` parameter is ignored, except when content inspection was unsuccessful. This is regularly the case for plain text types like "txt", "html", "xml" etc. with a wrong or missing file extension.

        :arg bytes,bytearray,BytesIO stream: A memory area containing file data. The document type is always detected from the data content. The ``filetype`` parameter is ignored, except when content inspection was unsuccessful. This is regularly the case for plain text types like "txt", "html", "xml" etc.

        :arg str filetype: A string specifying the type of document. This is only ever needed when file content inspection fails. Text types like "txt", "html", "xml" etc. cannot be disambiguated by their content. When such files are provided in memory or being provided with the wrong file extension, this parameter **must** be used.

        :arg Archive archive: An optional :ref:`Archive` object to use as a source for resources like fonts and images. *(new in v1.28.0)*

        :arg rect_like rect: A rectangle specifying the desired page size. This parameter is only meaningful for documents with a variable page layout ("reflowable" documents), like e-books, MD or HTML, and ignored otherwise. If specified, it must be a non-empty, finite rectangle with top-left coordinates (0, 0). Together with parameter :data:`fontsize`, each page will be accordingly laid out and hence also determine the number of pages.

        :arg float width: May be used together with ``height`` as an alternative to ``rect`` to specify layout information.

        :arg float height: May be used together with ``width`` as an alternative to ``rect`` to specify layout information.

        :arg float fontsize: the default :data:`fontsize` for reflowable document types. This parameter is ignored if none of the parameters ``rect`` or ``width`` and ``height`` are specified. Will be used to calculate the page layout.

        :raises TypeError: if the *type* of any parameter does not conform.
        :raises FileNotFoundError: if the file / path cannot be found. Re-implemented as subclass of `RuntimeError`.
        :raises EmptyFileError: if the file / path is empty or the `bytes` object in memory has zero length. A subclass of `FileDataError` and `RuntimeError`.
        :raises ValueError: if an unknown file type is explicitly specified.
        :raises FileDataError: if the document has an invalid structure for the given type -- or is no file at all (but e.g. a folder). A subclass of `RuntimeError`.

        :return: A document object. If the document cannot be created, an exception is raised in the above sequence. Note that PyMuPDF-specific exceptions, `FileNotFoundError`, `EmptyFileError` and `FileDataError` are intercepted if you check for `RuntimeError`.

        In case of problems you can see more detail in the internal messages store: `print(pymupdf.TOOLS.mupdf_warnings())` (which will be emptied by this call, but you can also prevent this -- consult :meth:`Tools.mupdf_warnings`).


        Overview of possible forms, note: :meth:`open` is a synonym of :meth:`Document`::

            # from a file
            doc = pymupdf.open("some.xps")
            # handle wrong extension
            doc = pymupdf.open("some.file", filetype="xps")  # assert expected type
            doc = pymupdf.open("some.file", filetype="txt")  # treat as plain text

            # from memory
            doc = pymupdf.open(stream=mem_area)  # works for any supported type
            doc = pymupdf.open(stream=unknown_type, filetype="txt")  # treat as plain text

            # new empty PDF
            doc = pymupdf.open()
            doc = pymupdf.open(None)
            doc = pymupdf.open("")

        .. note::

            Raster images with a wrong (but supported) file extension **are no problem**. MuPDF will determine the correct image type when file **content** is actually accessed and will process it without complaint.

            See :ref:`supported file types <Supported_File_Types>` for more information.

        The Document class can be also be used as a **context manager**. Exiting the content manager will close the document automatically.

            >>> import pymupdf
            >>> with pymupdf.open(...) as doc:
                    for page in doc: print(f"page {page.number}")
            page 0
            page 1
            page 2
            page 3
            >>> doc.is_closed
            True
            >>>



.. include:: ../footer.rst
