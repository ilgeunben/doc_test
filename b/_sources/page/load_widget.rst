.. include:: ../header.rst


Page.load_widget
================

.. class:: Page
   :no-index:

   .. method:: load_widget(xref)

      PDF only: return the field identified by :data:`xref`.

      :arg int xref: the field's xref.

      :rtype: :ref:`Widget`
      :returns: the field or ``None``.

      .. note:: This is similar to the analogous method :meth:`Page.load_annot` -- except that here only the xref is supported as identifier.

      |history_begin|

      * New in v1.19.6

      |history_end|


.. include:: ../footer.rst
