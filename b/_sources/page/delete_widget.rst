.. include:: ../header.rst


Page.delete_widget
==================

.. class:: Page
   :no-index:

   .. method:: delete_widget(widget)

      PDF only: Delete field from the page and return the next one.

      :arg widget: the widget to be deleted.
      :type widget: :ref:`Widget`

      :rtype: :ref:`Widget`
      :returns: the widget following the deleted one. Please remember that physical removal requires saving to a new file with garbage > 0.

      |history_begin|

      (New in v1.18.4)

      |history_end|



.. include:: ../footer.rst
