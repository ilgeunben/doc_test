.. include:: ../header.rst


Page.insert_image
=================

.. class:: Page
   :no-index:

   .. index::
      pair: filename; insert_image
      pair: keep_proportion; insert_image
      pair: overlay; insert_image
      pair: pixmap; insert_image
      pair: rotate; insert_image
      pair: stream; insert_image
      pair: mask; insert_image
      pair: oc; insert_image
      pair: xref; insert_image

   .. method:: insert_image(rect, *, alpha=-1, filename=None, height=0, keep_proportion=True, mask=None, oc=0, overlay=True, pixmap=None, rotate=0, stream=None, width=0, xref=0)

      PDF only: Put an image inside the given rectangle. The image may already
      exist in the PDF or be taken from a pixmap, a file, or a memory area.

      :arg rect_like rect: where to put the image. Must be finite and not empty.
      :arg int alpha: deprecated and ignored.
      :arg str filename:
        name of an image file (all formats supported by MuPDF -- see
        :ref:`ImageFiles`).
      :arg int height:
      :arg bool keep_proportion:
        maintain the aspect ratio of the image.
      :arg bytes,bytearray,io.BytesIO mask:
        image in memory -- to be used as image mask (alpha values) for the base
        image. When specified, the base image must be provided as a filename or
        a stream -- and must not be an image that already has a mask.
      :arg int oc:
        (:data:`xref`) make image visibility dependent on this :data:`OCG`
        or :data:`OCMD`. Ignored after the first of multiple insertions. The
        property is stored with the generated PDF image object and therefore
        controls the image's visibility throughout the PDF.
      :arg overlay: see :ref:`CommonParms`.
      :arg pixmap: a pixmap containing the image.
      :arg int rotate: rotate the image.
        Must be an integer multiple of 90 degrees.
        Positive values rotate anti-clockwise.
        If you need a rotation by an arbitrary angle,
        consider converting the image to a PDF
        (:meth:`Document.convert_to_pdf`)
        first and then use :meth:`Page.show_pdf_page` instead.
      :arg bytes,bytearray,io.BytesIO stream:
        image in memory (all formats supported by MuPDF -- see :ref:`ImageFiles`).
      :arg int width:
      :arg int xref:
        the :data:`xref` of an image already present in the PDF. If given,
        parameters `filename`, `pixmap`, `stream`, `alpha` and `mask` are
        ignored. The page will simply receive a reference to the existing
        image.

      :type pixmap: :ref:`Pixmap`

      :returns:
        The `xref` of the embedded image. This can be used as the `xref`
        argument for very significant performance boosts, if the image is
        inserted again.

      This example puts the same image on every page of a document::

         >>> doc = pymupdf.open(...)
         >>> rect = pymupdf.Rect(0, 0, 50, 50)       # put thumbnail in upper left corner
         >>> img = open("some.jpg", "rb").read()  # an image file
         >>> img_xref = 0                         # first execution embeds the image
         >>> for page in doc:
               img_xref = page.insert_image(rect, stream=img,
                          xref=img_xref,  2nd time reuses existing image
                   )
         >>> doc.save(...)

      .. note::

         1.
           The method detects multiple insertions of the same image (like
           in the above example) and will store its data only on the first
           execution.  This is even true (although less performant), if using
           the default `xref=0`.
         2.
           The method cannot detect if the same image had already been part of
           the file before opening it.

         3.
           You can use this method to provide a background or foreground image
           for the page, like a copyright or a watermark. Please remember, that
           watermarks require a transparent image if put in foreground ...

         4.
           The image may be inserted uncompressed, e.g. if a `Pixmap` is used
           or if the image has an alpha channel. Therefore, consider using
           `deflate=True` when saving the file. In addition, there are ways to
           control the image size -- even if transparency comes into play. Have
           a look at :ref:`RecipesImages_O`.

         5.
           The image is stored in the PDF at its original quality level. This
           may be much better than what you need for your display. Consider
           **decreasing the image size** before insertion -- e.g. by using
           the pixmap option and then shrinking it or scaling it down (see
           :ref:`Pixmap` chapter). The PIL method `Image.thumbnail()` can
           also be used for that purpose. The file size savings can be very
           significant.

         6.
           Another efficient way to display the same image on multiple
           pages is another method: :meth:`show_pdf_page`. Consult
           :meth:`Document.convert_to_pdf` for how to obtain intermediary PDFs
           usable for that method.

      |history_begin|

      * Changed in v1.14.1: By default, the image keeps its aspect ratio.
      * Changed in v1.14.11: Added args `keep_proportion`, `rotate`.
      * Changed in v1.14.13:

        *
          The image is now always placed **centered** in the rectangle, i.e.
          the centers of image and rectangle are equal.
        * Added support for `stream` as `io.BytesIO`.

      * Changed in v1.17.6:
        Insertion rectangle no longer needs to have a non-empty intersection
        with the page's :attr:`Page.cropbox` [#f5]_.
      * Changed in v1.18.1: Added `mask` arg.
      * Changed in v1.18.3: Added `oc` arg.
      * Changed in v1.18.13:

        * Allow providing the image as the xref of an existing one.
        * Added `xref` arg.
        * Return `xref` of stored image.

      * Changed in v1.19.3: deprecate and ignore `alpha` arg.

      |history_end|



.. [#f5] The previous algorithm caused images to be **shrunk** to this intersection. Now the image can be anywhere on :attr:`Page.mediabox`, potentially being invisible or only partially visible if the cropbox (representing the visible page part) is smaller.


.. include:: ../footer.rst
