/* _ZN14FileSystemBaseD2Ev
 * FileSystemBase::~FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15829
 * Address: 0x0052ed88  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase; source candidate from embedded path
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Alias symbol indices: 15829
 * Status: analysis listing
 */

0052ed88 <_ZN14FileSystemBaseD2Ev>:
  52ed88:	e59f3024 	ldr	r3, [pc, #36]	; 52edb4 <_ZN14FileSystemBaseD2Ev+0x2c>
  52ed8c:	e59f1024 	ldr	r1, [pc, #36]	; 52edb8 <_ZN14FileSystemBaseD2Ev+0x30>
  52ed90:	e08f3003 	add	r3, pc, r3
  52ed94:	e59f2020 	ldr	r2, [pc, #32]	; 52edbc <_ZN14FileSystemBaseD2Ev+0x34>
  52ed98:	e7931001 	ldr	r1, [r3, r1]
  52ed9c:	e7932002 	ldr	r2, [r3, r2]
  52eda0:	e3a03000 	mov	r3, #0	; 0x0
  52eda4:	e2822008 	add	r2, r2, #8	; 0x8
  52eda8:	e5802000 	str	r2, [r0]
  52edac:	e5813000 	str	r3, [r1]
  52edb0:	e12fff1e 	bx	lr
  52edb4:	00956714 	.word	0x00956714
  52edb8:	00000dcc 	.word	0x00000dcc
  52edbc:	00002e9c 	.word	0x00002e9c
