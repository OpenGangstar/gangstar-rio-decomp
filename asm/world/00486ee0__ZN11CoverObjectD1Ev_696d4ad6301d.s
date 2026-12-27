/* _ZN11CoverObjectD1Ev
 * CoverObject::~CoverObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5440
 * Address: 0x00486ee0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 5440
 * Status: analysis listing
 */

00486ee0 <_ZN11CoverObjectD1Ev>:
  486ee0:	e59f202c 	ldr	r2, [pc, #44]	; 486f14 <_ZN11CoverObjectD1Ev+0x34>
  486ee4:	e59f302c 	ldr	r3, [pc, #44]	; 486f18 <_ZN11CoverObjectD1Ev+0x38>
  486ee8:	e08f2002 	add	r2, pc, r2
  486eec:	e92d4010 	push	{r4, lr}
  486ef0:	e7923003 	ldr	r3, [r2, r3]
  486ef4:	e1a04000 	mov	r4, r0
  486ef8:	e2832f45 	add	r2, r3, #276	; 0x114
  486efc:	e2833008 	add	r3, r3, #8	; 0x8
  486f00:	e5802004 	str	r2, [r0, #4]
  486f04:	e5803000 	str	r3, [r0]
  486f08:	ebfd0e95 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  486f0c:	e1a00004 	mov	r0, r4
  486f10:	e8bd8010 	pop	{r4, pc}
  486f14:	009fe5bc 	.word	0x009fe5bc
  486f18:	00003148 	.word	0x00003148
