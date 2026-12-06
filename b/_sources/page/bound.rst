.. include:: ../header.rst


Page.bound
==========

.. class:: Page
   :no-index:

   .. method:: bound()

      Determine the rectangle of the page. Same as property :attr:`Page.rect`. For PDF documents this **usually** also coincides with :data:`mediabox` and :data:`cropbox`, but not always. For example, if the page is rotated, then this is reflected by this method -- the :attr:`Page.cropbox` however will not change.

      :rtype: :ref:`Rect`


.. include:: ../footer.rst
