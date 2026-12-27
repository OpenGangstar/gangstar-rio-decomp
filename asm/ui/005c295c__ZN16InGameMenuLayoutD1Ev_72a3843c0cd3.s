/* _ZN16InGameMenuLayoutD1Ev
 * InGameMenuLayout::~InGameMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14531
 * Address: 0x005c295c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14531
 * Status: analysis listing
 */

005c295c <_ZN16InGameMenuLayoutD1Ev>:
  5c295c:	e92d4070 	push	{r4, r5, r6, lr}
  5c2960:	e59f5058 	ldr	r5, [pc, #88]	; 5c29c0 <_ZN16InGameMenuLayoutD1Ev+0x64>
  5c2964:	e59f3058 	ldr	r3, [pc, #88]	; 5c29c4 <_ZN16InGameMenuLayoutD1Ev+0x68>
  5c2968:	e1a04000 	mov	r4, r0
  5c296c:	e08f5005 	add	r5, pc, r5
  5c2970:	e590200c 	ldr	r2, [r0, #12]
  5c2974:	e7953003 	ldr	r3, [r5, r3]
  5c2978:	e2833008 	add	r3, r3, #8	; 0x8
  5c297c:	e5803000 	str	r3, [r0]
  5c2980:	e5923024 	ldr	r3, [r2, #36]
  5c2984:	e1a00003 	mov	r0, r3
  5c2988:	e5933000 	ldr	r3, [r3]
  5c298c:	e1a0e00f 	mov	lr, pc
  5c2990:	e593f07c 	ldr	pc, [r3, #124]
  5c2994:	e59f302c 	ldr	r3, [pc, #44]	; 5c29c8 <_ZN16InGameMenuLayoutD1Ev+0x6c>
  5c2998:	e5d42008 	ldrb	r2, [r4, #8]
  5c299c:	e7953003 	ldr	r3, [r5, r3]
  5c29a0:	e3520000 	cmp	r2, #0	; 0x0
  5c29a4:	e2833008 	add	r3, r3, #8	; 0x8
  5c29a8:	e5843000 	str	r3, [r4]
  5c29ac:	0a000001 	beq	5c29b8 <_ZN16InGameMenuLayoutD1Ev+0x5c>
  5c29b0:	e1a00004 	mov	r0, r4
  5c29b4:	ebffd4fa 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c29b8:	e1a00004 	mov	r0, r4
  5c29bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c29c0:	008c2b38 	.word	0x008c2b38
  5c29c4:	00000ab4 	.word	0x00000ab4
  5c29c8:	000038d4 	.word	0x000038d4
