/* _ZN14AnimatedButtonD0Ev
 * AnimatedButton::~AnimatedButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30943
 * Address: 0x0041f88c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 30943
 * Status: analysis listing
 */

0041f88c <_ZN14AnimatedButtonD0Ev>:
  41f88c:	e92d4070 	push	{r4, r5, r6, lr}
  41f890:	e59f5078 	ldr	r5, [pc, #120]	; 41f910 <_ZN14AnimatedButtonD0Ev+0x84>
  41f894:	e59f3078 	ldr	r3, [pc, #120]	; 41f914 <_ZN14AnimatedButtonD0Ev+0x88>
  41f898:	e1a04000 	mov	r4, r0
  41f89c:	e08f5005 	add	r5, pc, r5
  41f8a0:	e590607c 	ldr	r6, [r0, #124]
  41f8a4:	e7953003 	ldr	r3, [r5, r3]
  41f8a8:	e3560000 	cmp	r6, #0	; 0x0
  41f8ac:	e2832080 	add	r2, r3, #128	; 0x80
  41f8b0:	e580200c 	str	r2, [r0, #12]
  41f8b4:	e2832008 	add	r2, r3, #8	; 0x8
  41f8b8:	e2833060 	add	r3, r3, #96	; 0x60
  41f8bc:	e880000c 	stm	r0, {r2, r3}
  41f8c0:	0a000003 	beq	41f8d4 <_ZN14AnimatedButtonD0Ev+0x48>
  41f8c4:	e1a00006 	mov	r0, r6
  41f8c8:	eb071eb2 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  41f8cc:	e1a00006 	mov	r0, r6
  41f8d0:	ebfdb363 	bl	38c664 <_ZdlPv>
  41f8d4:	e59f303c 	ldr	r3, [pc, #60]	; 41f918 <_ZN14AnimatedButtonD0Ev+0x8c>
  41f8d8:	e3a02000 	mov	r2, #0	; 0x0
  41f8dc:	e1a00004 	mov	r0, r4
  41f8e0:	e584207c 	str	r2, [r4, #124]
  41f8e4:	e7953003 	ldr	r3, [r5, r3]
  41f8e8:	e2832080 	add	r2, r3, #128	; 0x80
  41f8ec:	e584200c 	str	r2, [r4, #12]
  41f8f0:	e2832008 	add	r2, r3, #8	; 0x8
  41f8f4:	e2833060 	add	r3, r3, #96	; 0x60
  41f8f8:	e884000c 	stm	r4, {r2, r3}
  41f8fc:	eb004aca 	bl	43242c <_ZN10HudElementD2Ev>
  41f900:	e1a00004 	mov	r0, r4
  41f904:	ebfdb356 	bl	38c664 <_ZdlPv>
  41f908:	e1a00004 	mov	r0, r4
  41f90c:	e8bd8070 	pop	{r4, r5, r6, pc}
  41f910:	00a65c08 	.word	0x00a65c08
  41f914:	00003898 	.word	0x00003898
  41f918:	000045b4 	.word	0x000045b4
