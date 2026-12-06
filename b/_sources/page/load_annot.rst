.. include:: ../header.rst


Page.load_annot
===============

.. class:: Page
   :no-index:

   .. method:: load_annot(ident)

      PDF only: return the annotation identified by *ident*. This may be its unique name (PDF `/NM` key), or its :data:`xref`.

      :arg str,int ident: the annotation name or xref.

      :rtype: :ref:`Annot`
      :returns: the annotation or ``None``.

      .. note:: Methods :meth:`Page.annot_names`, :meth:`Page.annot_xrefs` provide lists of names or xrefs, respectively, from where an item may be picked and loaded via this method.

      |history_begin|

      * New in v1.17.1

      |history_end|


.. include:: ../footer.rst
