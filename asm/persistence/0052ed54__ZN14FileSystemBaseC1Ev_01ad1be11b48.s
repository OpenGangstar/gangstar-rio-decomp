/* _ZN14FileSystemBaseC1Ev
 * FileSystemBase::FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27797
 * Address: 0x0052ed54  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase; source candidate from embedded path
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Alias symbol indices: 27797
 * Status: analysis listing
 */

0052ed54 <_ZN14FileSystemBaseC1Ev>:
  52ed54:	e59f3020 	ldr	r3, [pc, #32]	; 52ed7c <_ZN14FileSystemBaseC1Ev+0x28>
  52ed58:	e59fc020 	ldr	ip, [pc, #32]	; 52ed80 <_ZN14FileSystemBaseC1Ev+0x2c>
  52ed5c:	e08f3003 	add	r3, pc, r3
  52ed60:	e59f201c 	ldr	r2, [pc, #28]	; 52ed84 <_ZN14FileSystemBaseC1Ev+0x30>
  52ed64:	e793c00c 	ldr	ip, [r3, ip]
  52ed68:	e7932002 	ldr	r2, [r3, r2]
  52ed6c:	e2822008 	add	r2, r2, #8	; 0x8
  52ed70:	e5802000 	str	r2, [r0]
  52ed74:	e58c0000 	str	r0, [ip]
  52ed78:	e12fff1e 	bx	lr
  52ed7c:	00956748 	.word	0x00956748
  52ed80:	00000dcc 	.word	0x00000dcc
  52ed84:	00002e9c 	.word	0x00002e9c
