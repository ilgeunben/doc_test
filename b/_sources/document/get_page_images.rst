.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.get_page_images
========================

.. class:: Document
   :no-index:

    .. method:: get_page_images(pno, full=False)

        PDF only: Return a list of all images (directly or indirectly) referenced by the page.

        :arg int pno: page number, 0-based, `-∞ < pno < page_count`.
        :arg bool full: whether to also include the referencer's :data:`xref` (which is zero if this is the page).

        :rtype: list

        :returns: a list of images **referenced** by this page. Each item looks like:

            `(xref, smask, width, height, bpc, colorspace, alt_colorspace, name, filter, referencer)`

            * ``xref`` (*int*) is the image object number
            * ``smask`` (*int*) is the object number of its soft-mask image
            * ``width`` (*int*) is the image width
            * ``height`` (*int*) is the image height
            * ``bpc`` (*int*) denotes the number of bits per component (normally 8)
            * ``colorspace`` (*str*) a string naming the colorspace (like **DeviceRGB**)
            * ``alt_colorspace`` (*str*) is any alternate colorspace depending on the value of **colorspace**
            * ``name`` (*str*) is the symbolic name by which the image is referenced
            * ``filter`` (*str*) is the decode filter of the image (:ref:`AdobeManual`, pp. 22).
            * ``referencer`` (*int*) the :data:`xref` of the referencer. Zero if directly referenced by the page. Only present if *full=True*.

        .. note:: In general, this is not the list of images that are **actually displayed**. This method only parses several PDF objects to collect references to embedded images. It does not analyse the page's :data:`contents`, where all the actual image display commands are defined. To get this information, please use :meth:`Page.get_image_info`. Also have a look at the discussion in section :ref:`textpagedict`.



.. include:: ../footer.rst
