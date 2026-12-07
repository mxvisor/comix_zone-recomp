
; 0x403DA4 needs FL_CARRY | FL_PARITY | FL_ADJUST | FL_ZERO | FL_SIGN | FL_OVERFLOW across a region boundary
loc_403DC6,0x3F,0x00 ; jne    0x403da4
loc_403D9F,0x3F,0x3F ; mov    ecx,0x140
loc_403DA4,0x00,0x3F ; xchg   edi,esi


; 0x403D9F needs FL_CARRY | FL_PARITY | FL_ADJUST | FL_ZERO | FL_SIGN | FL_OVERFLOW across a region boundary
loc_403DDE,0x3F,0x00 ; jne    0x403d9f
loc_403D9A,0x3F,0x00 ; mov    ebx,0xe0


; 0x4043BF needs FL_CARRY | FL_PARITY | FL_ADJUST | FL_ZERO | FL_SIGN | FL_OVERFLOW across a region boundary
loc_4043DF,0x3F,0x00 ; jne    0x4043bf
loc_4043BD,0x3F,0x00 ; mov    ecx,ebx
loc_4043BF,0x00,0x3F ; xchg   edi,esi


; 0x4043E6 needs FL_CARRY | FL_PARITY | FL_ADJUST | FL_ZERO | FL_SIGN | FL_OVERFLOW across a region boundary
loc_40440E,0x3F,0x00 ; jne    0x4043e6
loc_4043E4,0x3F,0x00 ; mov    ecx,ebx
loc_4043E6,0x00,0x3F ; xchg   edi,esi

; the callback of the effect list (0x406630: call edi, then jne) returns its result in the flags
loc_407627,0x08,0x00 ; ret (after dec word [0x437f90])
loc_40760B,0x08,0x00 ; ret (after dec word [0x437f90]): the same callback of the fade in the other direction (0x4075f0)

; the handlers of the callback objects (list 0x629080): ZF set = the object is deleted (0x406632)
loc_405CA5,0x08,0x00 ; ret of the handler 0x405c6d (after cmp word [esi+0x14], 0x0)
loc_40EE0F,0x08,0x00 ; ret of the handler 0x40edef (after add dword [esi+0xe], 0x3: ZF is clear)

; the tasks of the scheduler list 0x629080 (loc_4065cd creates them): the dispatcher
; 0x406629 does "call edi" and 0x406632 reads ZF (0 = keep, 1 = unlink and free).
; The call is indirect, so SR's flag pass does not see the reader.
loc_404DBC,0x08,0x00 ; ret of the task 0x404db3 (after dec eax: ZF is clear)
loc_405E36,0x08,0x00 ; ret of the task 0x405e14 (after dec ax: ZF is clear)
loc_405E5C,0x08,0x00 ; ret of the task 0x405e54 (after test esi, esi)
loc_406925,0x08,0x00 ; ret of the task 0x40691b (after xor ax, ax: ZF is set)
loc_40E83B,0x08,0x00 ; ret of the task 0x40e7be (after dec eax: ZF is clear)
