/* _ZN9MenuTweakD1Ev
 * MenuTweak::~MenuTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24273
 * Address: 0x005c797c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24273
 * Status: analysis listing
 */

005c797c <_ZN9MenuTweakD1Ev>:
  5c797c:	e59f3024 	ldr	r3, [pc, #36]	; 5c79a8 <_ZN9MenuTweakD1Ev+0x2c>
  5c7980:	e59f2024 	ldr	r2, [pc, #36]	; 5c79ac <_ZN9MenuTweakD1Ev+0x30>
  5c7984:	e08f3003 	add	r3, pc, r3
  5c7988:	e92d4010 	push	{r4, lr}
  5c798c:	e7932002 	ldr	r2, [r3, r2]
  5c7990:	e1a04000 	mov	r4, r0
  5c7994:	e2822008 	add	r2, r2, #8	; 0x8
  5c7998:	e5802000 	str	r2, [r0]
  5c799c:	eb0d1c4c 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  5c79a0:	e1a00004 	mov	r0, r4
  5c79a4:	e8bd8010 	pop	{r4, pc}
  5c79a8:	008bdb20 	.word	0x008bdb20
  5c79ac:	00003e54 	.word	0x00003e54
