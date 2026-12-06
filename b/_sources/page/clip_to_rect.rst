.. include:: ../header.rst


Page.clip_to_rect
=================

.. class:: Page
   :no-index:

   .. method:: clip_to_rect(rect)

      PDF only: Permanently remove page content outside the given rectangle. This is similar to :meth:`Page.set_cropbox`, but the page's rectangle will not be changed, only the content outside the rectangle will be removed.

      :arg rect_like rect: The rectangle to clip to. Must be finite and its intersection with the page must not be empty.

      The method works best for text: All text on the page will be removed (decided by single character) that has no intersection with the rectangle. For vector graphics, the method will remove all paths that have no intersection with the rectangle. For images, the method will remove all images that have no intersection with the rectangle. Vectors and images **having** an intersection with the rectangle, will be kept in their entirety.

      The method roughly has the same effect as if four redactions had been applied that cover the rectangle's outside.

      * New in v1.26.4.


.. include:: ../footer.rst
