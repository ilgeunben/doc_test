.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.convert_to_pdf
=======================

.. class:: Document
   :no-index:

    .. index::
        pair: from_page; Document.convert_to_pdf
        pair: to_page; Document.convert_to_pdf
        pair: rotate; Document.convert_to_pdf

    .. method:: convert_to_pdf(from_page=-1, to_page=-1, rotate=0)

        Create a PDF version of the current document and write it to memory. **All document types** are supported. The parameters have the same meaning as in :meth:`insert_pdf`. In essence, you can restrict the conversion to a page subset, specify page rotation, and revert page sequence.

        :arg int from_page: first page to copy (0-based). Default is first page.

        :arg int to_page: last page to copy (0-based). Default is last page.

        :arg int rotate: rotation angle. Default is 0 (no rotation). Should be *n * 90* with an integer n (not checked).

        :rtype: bytes
        :returns: a Python *bytes* object containing a PDF file image. It is created by internally using `tobytes(garbage=4, deflate=True)`. See :meth:`tobytes`. You can output it directly to disk or open it as a PDF. Here are some examples::

            >>> # convert an XPS file to PDF
            >>> xps = pymupdf.open("some.xps")
            >>> pdfbytes = xps.convert_to_pdf()
            >>>
            >>> # either do this -->
            >>> pdf = pymupdf.open("pdf", pdfbytes)
            >>> pdf.save("some.pdf")
            >>>
            >>> # or this -->
            >>> pdfout = open("some.pdf", "wb")
            >>> pdfout.tobytes(pdfbytes)
            >>> pdfout.close()

            >>> # copy image files to PDF pages
            >>> # each page will have image dimensions
            >>> doc = pymupdf.open()                     # new PDF
            >>> imglist = [ ... image file names ...] # e.g. a directory listing
            >>> for img in imglist:
                    imgdoc=pymupdf.open(img)           # open image as a document
                    pdfbytes=imgdoc.convert_to_pdf()  # make a 1-page PDF of it
                    imgpdf=pymupdf.open("pdf", pdfbytes)
                    doc.insert_pdf(imgpdf)             # insert the image PDF
            >>> doc.save("allmyimages.pdf")

        .. note:: The method uses the same logic as the *mutool convert* CLI. This works very well in most cases -- however, beware of the following limitations.

        * Image files: perfect, no issues detected. However, image transparency is ignored. If you need that (like for a watermark), use :meth:`Page.insert_image` instead. Otherwise, this method is recommended for its much better performance.
        * XPS: appearance very good. Links work fine, outlines (bookmarks) are lost, but can easily be recovered [#f2]_.
        * EPUB, CBZ, FB2: similar to XPS.
        * SVG: medium. Roughly comparable to `svglib <https://github.com/deeplook/svglib>`_.


.. [#f2] However, you **can** use :meth:`Document.get_toc` and :meth:`Page.get_links` (which are available for all document types) and copy this information over to the output PDF. See demo `convert.py <https://github.com/pymupdf/PyMuPDF-Utilities/blob/master/examples/convert-document/convert.py>`_.


.. include:: ../footer.rst
