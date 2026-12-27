/* _ZN14FileSystemBaseC2Ev
 * FileSystemBase::FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35391
 * Address: 0x0052ed20  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase; source candidate from embedded path
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Alias symbol indices: 35391
 * Status: analysis listing
 */

0052ed20 <_ZN14FileSystemBaseC2Ev>:
  52ed20:	e59f3020 	ldr	r3, [pc, #32]	; 52ed48 <_ZN14FileSystemBaseC2Ev+0x28>
  52ed24:	e59fc020 	ldr	ip, [pc, #32]	; 52ed4c <_ZN14FileSystemBaseC2Ev+0x2c>
  52ed28:	e08f3003 	add	r3, pc, r3
  52ed2c:	e59f201c 	ldr	r2, [pc, #28]	; 52ed50 <_ZN14FileSystemBaseC2Ev+0x30>
  52ed30:	e793c00c 	ldr	ip, [r3, ip]
  52ed34:	e7932002 	ldr	r2, [r3, r2]
  52ed38:	e2822008 	add	r2, r2, #8	; 0x8
  52ed3c:	e5802000 	str	r2, [r0]
  52ed40:	e58c0000 	str	r0, [ip]
  52ed44:	e12fff1e 	bx	lr
  52ed48:	0095677c 	.word	0x0095677c
  52ed4c:	00000dcc 	.word	0x00000dcc
  52ed50:	00002e9c 	.word	0x00002e9c
