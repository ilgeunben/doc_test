.. include:: ../header.rst


Page.set_mediabox
=================

.. class:: Page
   :no-index:

   .. method:: set_mediabox(r)

      PDF only: Change the physical page dimension by setting :data:`mediabox` in the page's object definition.

      :arg rect-like r: the new :data:`mediabox` value.

      .. note:: This method also removes the page's other (optional) rectangles (:data:`cropbox`, ArtBox, TrimBox and Bleedbox) to prevent inconsistent situations. This will cause those to assume their default values.

      .. caution:: For non-empty pages this may have undesired effects, because the location of all content depends on this value and will therefore change position or even disappear.

      |history_begin|

      * New in v1.16.13
      * Changed in v1.19.4: remove all other rectangle definitions.

      |history_end|



.. include:: ../footer.rst
