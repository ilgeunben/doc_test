.. include:: ../header.rst


Page.remove_rotation
====================

.. class:: Page
   :no-index:

   .. method:: remove_rotation()

      PDF only: Set page rotation to 0 while maintaining appearance and page content.

      :returns: The inverted matrix used to achieve this change. If the page was not rotated (rotation 0), :ref:`Identity` is returned. The method automatically recomputes the rectangles of any annotations, links and widgets present on the page.

         This method may come in handy when e.g. used with :meth:`Page.show_pdf_page`.


.. include:: ../footer.rst
