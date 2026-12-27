/* _ZN13Update2DebugsD0Ev
 * Update2Debugs::~Update2Debugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14120
 * Address: 0x00413c28  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Update2Debugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14120
 * Status: analysis listing
 */

00413c28 <_ZN13Update2DebugsD0Ev>:
  413c28:	e59f302c 	ldr	r3, [pc, #44]	; 413c5c <_ZN13Update2DebugsD0Ev+0x34>
  413c2c:	e59f202c 	ldr	r2, [pc, #44]	; 413c60 <_ZN13Update2DebugsD0Ev+0x38>
  413c30:	e08f3003 	add	r3, pc, r3
  413c34:	e92d4010 	push	{r4, lr}
  413c38:	e7932002 	ldr	r2, [r3, r2]
  413c3c:	e1a04000 	mov	r4, r0
  413c40:	e2822008 	add	r2, r2, #8	; 0x8
  413c44:	e5802000 	str	r2, [r0]
  413c48:	eb13eba1 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413c4c:	e1a00004 	mov	r0, r4
  413c50:	ebfde283 	bl	38c664 <_ZdlPv>
  413c54:	e1a00004 	mov	r0, r4
  413c58:	e8bd8010 	pop	{r4, pc}
  413c5c:	00a71874 	.word	0x00a71874
  413c60:	00003e54 	.word	0x00003e54
