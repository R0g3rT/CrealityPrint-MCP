# MCP-Mod: expat wird unter MSVC nur statisch gebaut (EXPAT_SHARED_LIBS=OFF), der
# installierte Header erwartet ohne XML_STATIC aber eine DLL (__declspec(dllimport)).
# Folge: wxWidgets (wxrc) und CrealityPrint finden __imp_XML_* nicht. Den Schalter
# daher direkt in den installierten Header schreiben (idempotent).
file(READ "${HEADER}" _content)
string(FIND "${_content}" "MCP-Mod: XML_STATIC" _pos)
if (_pos EQUAL -1)
    file(WRITE "${HEADER}" "/* MCP-Mod: XML_STATIC - statische expat-Bibliothek (siehe deps/EXPAT/expat-static-header.cmake) */\n#ifndef XML_STATIC\n#define XML_STATIC\n#endif\n${_content}")
endif ()
