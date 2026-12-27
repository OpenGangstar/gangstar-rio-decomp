/* _ZN11CoverObjectD0Ev
 * CoverObject::~CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30376
 * Address: 0x00486f1c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 30376
 * Status: analysis listing
 */

00486f1c <_ZN11CoverObjectD0Ev>:
  486f1c:	e59f2034 	ldr	r2, [pc, #52]	; 486f58 <_ZN11CoverObjectD0Ev+0x3c>
  486f20:	e59f3034 	ldr	r3, [pc, #52]	; 486f5c <_ZN11CoverObjectD0Ev+0x40>
  486f24:	e08f2002 	add	r2, pc, r2
  486f28:	e92d4010 	push	{r4, lr}
  486f2c:	e7923003 	ldr	r3, [r2, r3]
  486f30:	e1a04000 	mov	r4, r0
  486f34:	e2832f45 	add	r2, r3, #276	; 0x114
  486f38:	e2833008 	add	r3, r3, #8	; 0x8
  486f3c:	e5802004 	str	r2, [r0, #4]
  486f40:	e5803000 	str	r3, [r0]
  486f44:	ebfd0e86 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  486f48:	e1a00004 	mov	r0, r4
  486f4c:	ebfc15c4 	bl	38c664 <_ZdlPv>
  486f50:	e1a00004 	mov	r0, r4
  486f54:	e8bd8010 	pop	{r4, pc}
  486f58:	009fe580 	.word	0x009fe580
  486f5c:	00003148 	.word	0x00003148
