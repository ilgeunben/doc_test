.. include:: ../header.rst


Page.insert_textbox
===================

.. class:: Page
   :no-index:

   .. index::
      pair: align; insert_textbox
      pair: border_width; insert_textbox
      pair: color; insert_textbox
      pair: encoding; insert_textbox
      pair: expandtabs; insert_textbox
      pair: fill; insert_textbox
      pair: fontfile; insert_textbox
      pair: fontname; insert_textbox
      pair: fontsize; insert_textbox
      pair: morph; insert_textbox
      pair: overlay; insert_textbox
      pair: render_mode; insert_textbox
      pair: miter_limit; insert_textbox
      pair: rotate; insert_textbox
      pair: stroke_opacity; insert_textbox
      pair: fill_opacity; insert_textbox
      pair: oc; insert_textbox

   .. method:: insert_textbox(rect, buffer, \
                *, \
                align=TEXT_ALIGN_LEFT, \
                border_width=1, \
                color=None, \
                encoding=TEXT_ENCODING_LATIN, \
                expandtabs=8, \
                fill=None, \
                fill_opacity=1, \
                fontfile=None, \
                fontname="helv", \
                fontsize=11, \
                lineheight=None, \
                miter_limit=1, \
                morph=None, \
                oc=0, \
                overlay=True, \
                render_mode=0, \
                rotate=0, \
                set_simple=False, \
                stroke_opacity=1, \
                )

      PDF only: Insert text into the specified :data:`rect_like` *rect*.

      :arg overlay: see :meth:`Shape.commit`.

      For other args, see `Shape.insert_textbox`.

      |history_begin|

      * Changed in v1.18.4

      |history_end|


.. include:: ../footer.rst
