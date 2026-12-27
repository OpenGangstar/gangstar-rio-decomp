/* _ZN14FileSystemBaseD1Ev
 * FileSystemBase::~FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17400
 * Address: 0x0052edc0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase; source candidate from embedded path
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Alias symbol indices: 17400
 * Status: analysis listing
 */

0052edc0 <_ZN14FileSystemBaseD1Ev>:
  52edc0:	e59f3024 	ldr	r3, [pc, #36]	; 52edec <_ZN14FileSystemBaseD1Ev+0x2c>
  52edc4:	e59f1024 	ldr	r1, [pc, #36]	; 52edf0 <_ZN14FileSystemBaseD1Ev+0x30>
  52edc8:	e08f3003 	add	r3, pc, r3
  52edcc:	e59f2020 	ldr	r2, [pc, #32]	; 52edf4 <_ZN14FileSystemBaseD1Ev+0x34>
  52edd0:	e7931001 	ldr	r1, [r3, r1]
  52edd4:	e7932002 	ldr	r2, [r3, r2]
  52edd8:	e3a03000 	mov	r3, #0	; 0x0
  52eddc:	e2822008 	add	r2, r2, #8	; 0x8
  52ede0:	e5802000 	str	r2, [r0]
  52ede4:	e5813000 	str	r3, [r1]
  52ede8:	e12fff1e 	bx	lr
  52edec:	009566dc 	.word	0x009566dc
  52edf0:	00000dcc 	.word	0x00000dcc
  52edf4:	00002e9c 	.word	0x00002e9c
