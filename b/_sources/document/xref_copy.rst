.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.xref_copy
==================

.. class:: Document
   :no-index:

    .. method:: Document.xref_copy(source, target, *, keep=None)

        * New in v1.19.5

        PDF Only: Make ``target`` xref an exact copy of ``source``. If ``source`` is a :data:`stream`, then this data is also copied.

        :arg int source: the source :data:`xref`. It must be an existing **dictionary** object.
        :arg int target: the target xref. Must be an existing **dictionary** object. If the xref has just been created, make sure to initialize it as a PDF dictionary with the minimum specification ``<<>>``.
        :arg list keep: an optional list of top-level keys in ``target``, that should not be removed in preparation of the copy process.

        .. note::

            * This method has much in common with Python's *dict* method `copy()`.
            * Both xref numbers must represent existing dictionaries.
            * Before data is copied from *source*, all *target* dictionary keys are deleted. You can specify exceptions from this in the ``keep`` list. If *source* however has a same-named key, its value will still replace the target.
            * If ``source`` is a :data:`stream` object, then these data will also be copied over, and ``target`` will be converted to a stream object.
            * A typical use case is to replace or remove an existing image without using redaction annotations. Example scripts can be seen `in this PyMuPDF Utilities example <https://github.com/pymupdf/PyMuPDF-Utilities/tree/master/examples/replace-image>`_.


.. include:: ../footer.rst
