.. include:: ../header.rst


Page.get_textpage
=================

.. class:: Page
   :no-index:

   .. index::
      pair: flags; get_textpage
      pair: clip; get_textpage

   .. method:: get_textpage(clip=None, flags=3)

      Create a :ref:`TextPage` for the page.

      :arg int flags: indicator bits controlling the content available for subsequent text extractions and searches -- see the parameter of :meth:`Page.get_text`.

      :arg rect-like clip: restrict extracted text to this area. (New in v1.17.7)

      :returns: :ref:`TextPage`

      |history_begin|

      * New in v1.16.5
      * Changed in v1.17.7: introduced `clip` parameter.

      |history_end|



.. include:: ../footer.rst
