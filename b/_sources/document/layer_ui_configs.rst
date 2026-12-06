.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.layer_ui_configs
=========================

.. class:: Document
   :no-index:

    .. method:: layer_ui_configs()

        * New in v1.18.3

        Show the visibility status of optional content that is modifiable by the user interface of supporting PDF viewers.

            * Only reports items contained in the currently selected layer configuration.

            * The meaning of the dictionary keys is as follows:
            
                - *depth:* item's nesting level in the `/Order` array
                - *locked:* true if cannot be changed via user interfaces
                - *number:* running sequence number
                - *on:* item state
                - *text:* text string or name field of the originating OCG
                - *type:* one of "label" (set by a text string), "checkbox" (set by a single OCG) or "radiobox" (set by a set of connected OCGs)


.. include:: ../footer.rst
