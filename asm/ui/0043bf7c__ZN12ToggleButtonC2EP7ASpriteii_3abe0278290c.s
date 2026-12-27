/* _ZN12ToggleButtonC2EP7ASpriteii
 * ToggleButton::ToggleButton(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6096
 * Address: 0x0043bf7c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6096
 * Status: analysis listing
 */

0043bf7c <_ZN12ToggleButtonC2EP7ASpriteii>:
  43bf7c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43bf80:	e24dd014 	sub	sp, sp, #20	; 0x14
  43bf84:	e1a07003 	mov	r7, r3
  43bf88:	e59f5054 	ldr	r5, [pc, #84]	; 43bfe4 <_ZN12ToggleButtonC2EP7ASpriteii+0x68>
  43bf8c:	e3a03010 	mov	r3, #16	; 0x10
  43bf90:	e1a04000 	mov	r4, r0
  43bf94:	e3a06000 	mov	r6, #0	; 0x0
  43bf98:	e58d6000 	str	r6, [sp]
  43bf9c:	e58d6004 	str	r6, [sp, #4]
  43bfa0:	e08f5005 	add	r5, pc, r5
  43bfa4:	e58d6008 	str	r6, [sp, #8]
  43bfa8:	eb000058 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  43bfac:	e59f3034 	ldr	r3, [pc, #52]	; 43bfe8 <_ZN12ToggleButtonC2EP7ASpriteii+0x6c>
  43bfb0:	e3a02001 	mov	r2, #1	; 0x1
  43bfb4:	e5c42080 	strb	r2, [r4, #128]
  43bfb8:	e1a00004 	mov	r0, r4
  43bfbc:	e584707c 	str	r7, [r4, #124]
  43bfc0:	e7953003 	ldr	r3, [r5, r3]
  43bfc4:	e5c46081 	strb	r6, [r4, #129]
  43bfc8:	e2832080 	add	r2, r3, #128	; 0x80
  43bfcc:	e584200c 	str	r2, [r4, #12]
  43bfd0:	e2832008 	add	r2, r3, #8	; 0x8
  43bfd4:	e2833060 	add	r3, r3, #96	; 0x60
  43bfd8:	e884000c 	stm	r4, {r2, r3}
  43bfdc:	e28dd014 	add	sp, sp, #20	; 0x14
  43bfe0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43bfe4:	00a49504 	.word	0x00a49504
  43bfe8:	00001adc 	.word	0x00001adc
