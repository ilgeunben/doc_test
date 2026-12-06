.. include:: ../header.rst


Page.add_caret_annot
====================

.. class:: Page
   :no-index:

   .. method:: add_caret_annot(point)

      PDF only: Add a caret icon. A caret annotation is a visual symbol normally used to indicate the presence of text edits on the page.

      :arg point_like point: the top left point of a 20 x 20 rectangle containing the MuPDF-provided icon.

      :rtype: :ref:`Annot`
      :returns: the created annotation. Stroke color blue = (0, 0, 1), no fill color support.

      .. image:: ../images/img-caret-annot.*
         :scale: 70

      |history_begin|

      * New in v1.16.0

      |history_end|


.. include:: ../footer.rst
