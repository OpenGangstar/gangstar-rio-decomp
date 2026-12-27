/* _ZN12SlideControlD0Ev
 * SlideControl::~SlideControl()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29108
 * Address: 0x0041f7ac  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29108
 * Status: analysis listing
 */

0041f7ac <_ZN12SlideControlD0Ev>:
  41f7ac:	e59f2038 	ldr	r2, [pc, #56]	; 41f7ec <_ZN12SlideControlD0Ev+0x40>
  41f7b0:	e59f3038 	ldr	r3, [pc, #56]	; 41f7f0 <_ZN12SlideControlD0Ev+0x44>
  41f7b4:	e08f2002 	add	r2, pc, r2
  41f7b8:	e92d4010 	push	{r4, lr}
  41f7bc:	e7923003 	ldr	r3, [r2, r3]
  41f7c0:	e1a04000 	mov	r4, r0
  41f7c4:	e2832080 	add	r2, r3, #128	; 0x80
  41f7c8:	e580200c 	str	r2, [r0, #12]
  41f7cc:	e2832008 	add	r2, r3, #8	; 0x8
  41f7d0:	e2833060 	add	r3, r3, #96	; 0x60
  41f7d4:	e880000c 	stm	r0, {r2, r3}
  41f7d8:	eb004b13 	bl	43242c <_ZN10HudElementD2Ev>
  41f7dc:	e1a00004 	mov	r0, r4
  41f7e0:	ebfdb39f 	bl	38c664 <_ZdlPv>
  41f7e4:	e1a00004 	mov	r0, r4
  41f7e8:	e8bd8010 	pop	{r4, pc}
  41f7ec:	00a65cf0 	.word	0x00a65cf0
  41f7f0:	00000dc0 	.word	0x00000dc0
