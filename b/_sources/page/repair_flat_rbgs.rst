.. include:: ../header.rst


Page.repair_flat_rbgs
=====================

.. class:: Page
   :no-index:

   .. method:: repair_flat_rbgs()

      PDF only: Repair *"flat"* radio button groups on the page. When multiple radio button widgets share the same field name, have no ``/Parent`` pointer, and there is no Form Field with a ``/Kids`` array, then these widgets are considered to represent a "flat" Radio Button Group. Although discouraged by the PDF specification, some tools still generate this RBG variant and many PDF viewers support it.

      The method converts all flat RBGs on the page to the standard format without impacting the page's appearance or the behavior of the groups or widgets.

      |history_begin|

      * New in v2.0

      |history_end|



.. include:: ../footer.rst
