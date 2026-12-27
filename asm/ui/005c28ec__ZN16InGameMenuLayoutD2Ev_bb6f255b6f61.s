/* _ZN16InGameMenuLayoutD2Ev
 * InGameMenuLayout::~InGameMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25911
 * Address: 0x005c28ec  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25911
 * Status: analysis listing
 */

005c28ec <_ZN16InGameMenuLayoutD2Ev>:
  5c28ec:	e92d4070 	push	{r4, r5, r6, lr}
  5c28f0:	e59f5058 	ldr	r5, [pc, #88]	; 5c2950 <_ZN16InGameMenuLayoutD2Ev+0x64>
  5c28f4:	e59f3058 	ldr	r3, [pc, #88]	; 5c2954 <_ZN16InGameMenuLayoutD2Ev+0x68>
  5c28f8:	e1a04000 	mov	r4, r0
  5c28fc:	e08f5005 	add	r5, pc, r5
  5c2900:	e590200c 	ldr	r2, [r0, #12]
  5c2904:	e7953003 	ldr	r3, [r5, r3]
  5c2908:	e2833008 	add	r3, r3, #8	; 0x8
  5c290c:	e5803000 	str	r3, [r0]
  5c2910:	e5923024 	ldr	r3, [r2, #36]
  5c2914:	e1a00003 	mov	r0, r3
  5c2918:	e5933000 	ldr	r3, [r3]
  5c291c:	e1a0e00f 	mov	lr, pc
  5c2920:	e593f07c 	ldr	pc, [r3, #124]
  5c2924:	e59f302c 	ldr	r3, [pc, #44]	; 5c2958 <_ZN16InGameMenuLayoutD2Ev+0x6c>
  5c2928:	e5d42008 	ldrb	r2, [r4, #8]
  5c292c:	e7953003 	ldr	r3, [r5, r3]
  5c2930:	e3520000 	cmp	r2, #0	; 0x0
  5c2934:	e2833008 	add	r3, r3, #8	; 0x8
  5c2938:	e5843000 	str	r3, [r4]
  5c293c:	0a000001 	beq	5c2948 <_ZN16InGameMenuLayoutD2Ev+0x5c>
  5c2940:	e1a00004 	mov	r0, r4
  5c2944:	ebffd516 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c2948:	e1a00004 	mov	r0, r4
  5c294c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c2950:	008c2ba8 	.word	0x008c2ba8
  5c2954:	00000ab4 	.word	0x00000ab4
  5c2958:	000038d4 	.word	0x000038d4
