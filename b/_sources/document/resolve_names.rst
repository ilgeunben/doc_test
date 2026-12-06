.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.resolve_names
======================

.. class:: Document
   :no-index:

    .. method:: resolve_names()

        PDF only: Convert destination names into a Python dict.

        :returns:
            A dictionary with the following layout:

            * *key*: (str) the name.
            * *value*: (dict) with the following layout:
                * "page":  target page number (0-based). If no page number found -1.
                * "to": (x, y) target point on page. Currently in PDF coordinates,
                  i.e. point (0,0) is the bottom-left of the page.
                * "zoom": (float) the zoom factor.
                * "dest": (str) only present if the target location on the page has
                  not been provided as "/XYZ" or if no page number was found.
            
            Examples::

                {
                    '__bookmark_1': {'page': 0, 'to': (0.0, 541.0), 'zoom': 0.0},
                    '__bookmark_2': {'page': 0, 'to': (0.0, 481.45), 'zoom': 0.0},
                }

            or::

                {
                    '21154a7c20684ceb91f9c9adc3b677c40': {'page': -1, 'dest': '/XYZ 15.75 1486 0'},
                    ...
                }

        All names found in the catalog under keys "/Dests" and "/Names/Dests" are
        included.

        * New in v1.23.6



.. include:: ../footer.rst
