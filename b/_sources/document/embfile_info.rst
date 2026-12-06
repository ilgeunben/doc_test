.. include:: ../header.rst

.. |PyMuPDFLayoutMode_Ignored| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;"><a href="functions.html#use_layout">use_layout()</a> must be <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Valid| raw:: html

    <span></span>

.. |PyMuPDFLayoutMode_EmptyList| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>

.. |PyMuPDFLayoutMode_Unavailable| raw:: html

    <cite style="font-size:12px;color:#c0c0c0;background:transparent;border:1px solid #c0c0c0;border-radius:5px;padding:3px;">Only if <a href="functions.html#use_layout">use_layout()</a> is <span style="font-family:monospace;">False</span></cite>



Document.embfile_info
=====================

.. class:: Document
   :no-index:

    .. method:: embfile_info(item)

        * Changed in v1.18.13

        PDF only: Retrieve information of an embedded file given by its number or by its name.

        :arg int/str item: index or name of entry. An integer must be in `range(embfile_count())`.

        :rtype: dict
        :returns: a dictionary with the following keys:

            * ``name`` -- (*str*) name under which this entry is stored
            * ``filename`` -- (*str*) filename
            * ``ufilename`` -- (*unicode*) filename
            * ``description`` -- (*str*) description
            * ``size`` -- (*int*) original file size
            * ``length`` -- (*int*) compressed file length
            * ``creationDate`` -- (*str*) date-time of item creation in PDF format
            * ``modDate`` -- (*str*) date-time of last change in PDF format
            * ``collection`` -- (*int*) :data:`xref` of the associated PDF portfolio item if any, else zero.
            * ``checksum`` -- (*str*) a hashcode of the stored file content as a hexadecimal string. Should be MD5 according to PDF specifications, but be prepared to see other hashing algorithms.


.. include:: ../footer.rst
