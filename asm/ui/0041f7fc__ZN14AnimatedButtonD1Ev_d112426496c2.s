/* _ZN14AnimatedButtonD1Ev
 * AnimatedButton::~AnimatedButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29920
 * Address: 0x0041f7fc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 29920
 * Status: analysis listing
 */

0041f7fc <_ZN14AnimatedButtonD1Ev>:
  41f7fc:	e92d4070 	push	{r4, r5, r6, lr}
  41f800:	e59f5070 	ldr	r5, [pc, #112]	; 41f878 <_ZN14AnimatedButtonD1Ev+0x7c>
  41f804:	e59f3070 	ldr	r3, [pc, #112]	; 41f87c <_ZN14AnimatedButtonD1Ev+0x80>
  41f808:	e1a04000 	mov	r4, r0
  41f80c:	e08f5005 	add	r5, pc, r5
  41f810:	e590607c 	ldr	r6, [r0, #124]
  41f814:	e7953003 	ldr	r3, [r5, r3]
  41f818:	e3560000 	cmp	r6, #0	; 0x0
  41f81c:	e2832080 	add	r2, r3, #128	; 0x80
  41f820:	e580200c 	str	r2, [r0, #12]
  41f824:	e2832008 	add	r2, r3, #8	; 0x8
  41f828:	e2833060 	add	r3, r3, #96	; 0x60
  41f82c:	e880000c 	stm	r0, {r2, r3}
  41f830:	0a000003 	beq	41f844 <_ZN14AnimatedButtonD1Ev+0x48>
  41f834:	e1a00006 	mov	r0, r6
  41f838:	eb071ed6 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  41f83c:	e1a00006 	mov	r0, r6
  41f840:	ebfdb387 	bl	38c664 <_ZdlPv>
  41f844:	e59f3034 	ldr	r3, [pc, #52]	; 41f880 <_ZN14AnimatedButtonD1Ev+0x84>
  41f848:	e3a02000 	mov	r2, #0	; 0x0
  41f84c:	e1a00004 	mov	r0, r4
  41f850:	e584207c 	str	r2, [r4, #124]
  41f854:	e7953003 	ldr	r3, [r5, r3]
  41f858:	e2832080 	add	r2, r3, #128	; 0x80
  41f85c:	e584200c 	str	r2, [r4, #12]
  41f860:	e2832008 	add	r2, r3, #8	; 0x8
  41f864:	e2833060 	add	r3, r3, #96	; 0x60
  41f868:	e884000c 	stm	r4, {r2, r3}
  41f86c:	eb004aee 	bl	43242c <_ZN10HudElementD2Ev>
  41f870:	e1a00004 	mov	r0, r4
  41f874:	e8bd8070 	pop	{r4, r5, r6, pc}
  41f878:	00a65c98 	.word	0x00a65c98
  41f87c:	00003898 	.word	0x00003898
  41f880:	000045b4 	.word	0x000045b4
