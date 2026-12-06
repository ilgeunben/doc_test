.. include:: ../header.rst


Page.add_circle_annot
=====================

.. class:: Page
   :no-index:

   .. method:: add_circle_annot(rect)

      PDF only: Add a rectangle, resp. circle annotation.

      :arg rect_like rect: the rectangle in which the circle or rectangle is drawn, must be finite and not empty. If the rectangle is not equal-sided, an ellipse is drawn.

      :rtype: :ref:`Annot`
      :returns: the created annotation. It is drawn with line (stroke) color red = (1, 0, 0), line width 1, fill color is supported.


   Redactions
   ~~~~~~~~~~~


.. include:: ../footer.rst
