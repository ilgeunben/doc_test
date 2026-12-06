.. include:: ../header.rst


Page.delete_image
=================

.. class:: Page
   :no-index:

   .. index::
      pair: xref; delete_image

   .. method:: delete_image(xref)

      Delete the image at xref. This is slightly misleading: actually the image is being replaced with a small transparent :ref:`Pixmap` using above :meth:`Page.replace_image`. The visible effect however is equivalent.

      :arg int xref: the :data:`xref` of the image.

      This is a **global replacement:** the image will disappear wherever the old one has been displayed throughout the file.

      If you inspect / extract a page's images by methods like :meth:`Page.get_images`,
      :meth:`Page.get_image_info` or :meth:`Page.get_text`,
      the replacing "dummy" image will be detected like so
      `(45, 47, 1, 1, 8, 'DeviceGray', '', 'Im1', 'FlateDecode')`
      and also seem to "cover" the same boundary box on the page.

      |history_begin|

      * New in v1.21.0

      |history_end|



.. include:: ../footer.rst
