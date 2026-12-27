/* _ZN9MenuTweakD0Ev
 * MenuTweak::~MenuTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35085
 * Address: 0x005c79b0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35085
 * Status: analysis listing
 */

005c79b0 <_ZN9MenuTweakD0Ev>:
  5c79b0:	e59f302c 	ldr	r3, [pc, #44]	; 5c79e4 <_ZN9MenuTweakD0Ev+0x34>
  5c79b4:	e59f202c 	ldr	r2, [pc, #44]	; 5c79e8 <_ZN9MenuTweakD0Ev+0x38>
  5c79b8:	e08f3003 	add	r3, pc, r3
  5c79bc:	e92d4010 	push	{r4, lr}
  5c79c0:	e7932002 	ldr	r2, [r3, r2]
  5c79c4:	e1a04000 	mov	r4, r0
  5c79c8:	e2822008 	add	r2, r2, #8	; 0x8
  5c79cc:	e5802000 	str	r2, [r0]
  5c79d0:	eb0d1c3f 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  5c79d4:	e1a00004 	mov	r0, r4
  5c79d8:	ebf71321 	bl	38c664 <_ZdlPv>
  5c79dc:	e1a00004 	mov	r0, r4
  5c79e0:	e8bd8010 	pop	{r4, pc}
  5c79e4:	008bdaec 	.word	0x008bdaec
  5c79e8:	00003e54 	.word	0x00003e54
