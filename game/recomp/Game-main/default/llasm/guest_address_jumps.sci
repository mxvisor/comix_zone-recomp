; "jmp/call reg/[mem]" instructions whose register holds an address of the original program's code
; (the jump goes through x86_resolve_guest_code; the bases are in fixup_do_not_interpret_as_code.sci)
loc_40890A ; lea eax,[eax*2+0x40890c]; jmp eax
loc_408961 ; lea eax,[eax*2+0x408963]; jmp eax
loc_40E7BC ; the interpreter: add eax,0x40e7b0; jmp eax

; the bases: these fixups are numbers of the original program
base loc_40890C
base loc_408963
base loc_40E7B0

; the handlers (entry points with labels)
target loc_40E7BE
target loc_40E83C
target loc_40E890
target loc_40E8E4
target loc_40E97E
target loc_40E988
target loc_40E9B5
target loc_40E9C8
target loc_40E9FF
target loc_40EA25
target loc_40EA68
target loc_40EA80
target loc_40EAB0
target loc_40EAD6
target loc_40EAE6
target loc_40EAF6
target loc_40EB00
target loc_40EB15
target loc_40EB23
target loc_40EB34
target loc_40EB8F
target loc_40EBAB
target loc_40EBDA
target loc_40EC00
target loc_40EC0A
target loc_40EC15
target loc_40EC2F
target loc_40EC3C
target loc_40EC4A
target loc_40EC58
target loc_40EC65
target loc_40ECBF
target loc_40ED16
target loc_40ED60
target loc_40ED71
target loc_40EDC8
target loc_40EDD9
target loc_40EDEF
target loc_40EE10
target loc_40890C
target loc_408914
target loc_40891C
target loc_408924
target loc_40892C
target loc_408934
target loc_408963
target loc_40896B
target loc_408973
target loc_40897B
target loc_408983
target loc_40898B
target loc_408993
target loc_40899B
target loc_4089A3
target loc_4089AB
target loc_4089B3
target loc_4089BB
target loc_40EEE1 ; the callback of the stream at 0x40cbc4 (call [ebp]): the fixup there becomes a code pointer

; the handlers of the tasks begin with a head of 15 bytes (test ax, ax / jne / mov edi, [0x6296d0]): the program starts a task
; at the handler + 0xf (0x406b0d, 0x406c38: add eax, 0xf). SR makes every code address a fixup names + 0xf an entry point
; with a label where an instruction begins (SR_guest_address_offset_entries), so the handlers need no "target" lines
loc_406B0D ; add eax, 0xf
loc_406C38 ; add eax, 0xf
