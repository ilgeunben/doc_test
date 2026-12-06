.. include:: ../header.rst


Page.add_stamp_annot
====================

.. class:: Page
   :no-index:

   .. method:: add_stamp_annot(rect, stamp=0)

      PDF only: Add a "rubber stamp" annotation to e.g. indicate the document's intended use ("DRAFT", "CONFIDENTIAL", etc.). The parameter may be either an integer to select text from a predefined array of standard texts or an image.

      :arg rect_like rect: rectangle where to place the annotation.
      :arg multiple stamp: The following options are available:

         * The id number (int) of the stamp text. For available stamps see :ref:`StampIcons`.

         * A string specifying an image file path.

         * A ``bytes``, ``bytearray`` or ``io.BytesIO`` object for an image in memory.

         * A :ref:`Pixmap`.

      1. **Text-based stamps**

         * :attr:`Annot.rect` is automatically calculated as the largest rectangle with an aspect ratio of ``width:height = 3.8`` that fits in the provided ``rect``. Its position is vertically and horizontally centered.
         * The font chosen is "Times Bold" and the text will be upper case.
         * The appearance can be modified using :meth:`Annot.set_opacity` and by setting the "stroke" color. By PDF specification, stamp annotations have no "fill" color.

         .. image:: ../images/img-stampannot.*

      2. **Image-based stamps**

         * The image is scaled to fit into the rectangle `rect` such that the image's center and the center of `rect` coincide. The aspect ratio of the image is preserved, so the image may not fill the entire rectangle. However, at least one of the given rectangle's width or height are fully covered.
         * The annotation can be modified via :meth:`Annot.set_opacity`. This method therefore is a way to display images transparently even if no alpha channel is present.
         * Setting colors has no effect on image stamps.
         * Rotating image-based stamps **is not supported**. Setting the rotation may lead to unexpected results.


.. include:: ../footer.rst
