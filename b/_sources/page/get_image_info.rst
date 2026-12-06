.. include:: ../header.rst


Page.get_image_info
===================

.. class:: Page
   :no-index:

   .. index::
      pair: hashes; get_image_info
      pair: xrefs; get_image_info

   .. method:: get_image_info(hashes=False, xrefs=False)

      Return a list of meta information dictionaries for all images displayed by the page. This works for all document types.

      :arg bool hashes: Compute the MD5 hashcode for each encountered image, which allows identifying image duplicates. This adds the key `"digest"` to the output, whose value is a 16 byte `bytes` object. (New in v1.18.13)

      :arg bool xrefs: **PDF only.** Try to find the :data:`xref` for each image. Implies `hashes=True`. Adds the `"xref"` key to the dictionary. If not found, the value is 0, which means, the image is either "inline" or its xref is undetectable for some reason. Please note that this option has an extended response time, because the MD5 hashcode will be computed at least two times for each image with an xref. (New in v1.18.13)

      :rtype: list[dict]
      :returns: A list of dictionaries. This includes information for **exactly those** images, that are shown on the page -- including *"inline images"*. The dictionary layout is similar to that of image blocks in `page.get_text("dict")`.

         In contrast to images included in :meth:`Page.get_text`, image **binary content** is not loaded by this method, which drastically reduces memory usage. Another difference is that image detection is not restricted to the visible part of the page or any ``clip`` parameter: method :meth:`Page.get_text` will only extract images **fully contained** in the provided ``clip``.

         =============== ===============================================================
         **Key**             **Value**
         =============== ===============================================================
         number          block number (``int``)
         bbox            image bbox on page, :data:`rect_like`
         width           original image width (``int``)
         height          original image height (``int``)
         cs-name         colorspace name (``str``)
         colorspace      colorspace.n (``int``)
         xres            resolution in x-direction (``int``) [#f10]_
         yres            resolution in y-direction (``int``) [#f10]_
         bpc             bits per component (``int``)
         size            storage occupied by image (``int``)
         digest          MD5 hashcode (``bytes``), if ``hashes`` is true
         xref            image :data:`xref` or 0, if *xrefs* is true
         transform       matrix transforming image rect to bbox, :data:`matrix_like`
         has-mask        whether the image is transparent and has a mask (``bool``)
         =============== ===============================================================

         Multiple occurrences of the same image are always reported. You can detect duplicates by comparing their `digest` values.

      |history_begin|

      * New in v1.18.11
      * Changed in v1.18.13: added image MD5 hashcode computation and :data:`xref` search.

      |history_end|



.. [#f10] This value is always 96, the default of the PDF interpreter. It **does not reflect** the resolution of the image itself. If you need the image's resolution, use the :meth:`Pixmap.xres` and :meth:`Pixmap.yres` attributes of the :ref:`Pixmap` created from the image binary.


.. include:: ../footer.rst
