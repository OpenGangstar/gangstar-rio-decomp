/* _ZN13VirtualButtonD0Ev
 * VirtualButton::~VirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 530
 * Address: 0x0041f194  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 530
 * Status: analysis listing
 */

0041f194 <_ZN13VirtualButtonD0Ev>:
  41f194:	e59f2038 	ldr	r2, [pc, #56]	; 41f1d4 <_ZN13VirtualButtonD0Ev+0x40>
  41f198:	e59f3038 	ldr	r3, [pc, #56]	; 41f1d8 <_ZN13VirtualButtonD0Ev+0x44>
  41f19c:	e08f2002 	add	r2, pc, r2
  41f1a0:	e92d4010 	push	{r4, lr}
  41f1a4:	e7923003 	ldr	r3, [r2, r3]
  41f1a8:	e1a04000 	mov	r4, r0
  41f1ac:	e2832080 	add	r2, r3, #128	; 0x80
  41f1b0:	e580200c 	str	r2, [r0, #12]
  41f1b4:	e2832008 	add	r2, r3, #8	; 0x8
  41f1b8:	e2833060 	add	r3, r3, #96	; 0x60
  41f1bc:	e880000c 	stm	r0, {r2, r3}
  41f1c0:	eb004c99 	bl	43242c <_ZN10HudElementD2Ev>
  41f1c4:	e1a00004 	mov	r0, r4
  41f1c8:	ebfdb525 	bl	38c664 <_ZdlPv>
  41f1cc:	e1a00004 	mov	r0, r4
  41f1d0:	e8bd8010 	pop	{r4, pc}
  41f1d4:	00a66308 	.word	0x00a66308
  41f1d8:	000045b4 	.word	0x000045b4
