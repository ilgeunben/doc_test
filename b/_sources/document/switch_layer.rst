.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.switch_layer
=====================

.. class:: Document
   :no-index:

    .. method:: switch_layer(number, as_default=False)

        * New in v1.18.3

        Switch to a document view as defined by the optional layer's configuration number. This is temporary, except if established as default.

        :arg int number: config number as returned by :meth:`Document.layer_configs`.
        :arg bool as_default: make this the default configuration.

        Activates the ON / OFF states of OCGs as defined in the identified layer. If ``as_default=True``, then additionally all layers, including the standard one, are merged and the result is written back to the standard layer, and **all optional layers are deleted**.



.. include:: ../footer.rst
