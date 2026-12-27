/* _ZN12ToggleButtonC1EP7ASpriteii
 * ToggleButton::ToggleButton(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12350
 * Address: 0x0043bfec  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12350
 * Status: analysis listing
 */

0043bfec <_ZN12ToggleButtonC1EP7ASpriteii>:
  43bfec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43bff0:	e24dd014 	sub	sp, sp, #20	; 0x14
  43bff4:	e1a07003 	mov	r7, r3
  43bff8:	e59f5054 	ldr	r5, [pc, #84]	; 43c054 <_ZN12ToggleButtonC1EP7ASpriteii+0x68>
  43bffc:	e3a03010 	mov	r3, #16	; 0x10
  43c000:	e1a04000 	mov	r4, r0
  43c004:	e3a06000 	mov	r6, #0	; 0x0
  43c008:	e58d6000 	str	r6, [sp]
  43c00c:	e58d6004 	str	r6, [sp, #4]
  43c010:	e08f5005 	add	r5, pc, r5
  43c014:	e58d6008 	str	r6, [sp, #8]
  43c018:	eb00003c 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  43c01c:	e59f3034 	ldr	r3, [pc, #52]	; 43c058 <_ZN12ToggleButtonC1EP7ASpriteii+0x6c>
  43c020:	e3a02001 	mov	r2, #1	; 0x1
  43c024:	e5c42080 	strb	r2, [r4, #128]
  43c028:	e1a00004 	mov	r0, r4
  43c02c:	e584707c 	str	r7, [r4, #124]
  43c030:	e7953003 	ldr	r3, [r5, r3]
  43c034:	e5c46081 	strb	r6, [r4, #129]
  43c038:	e2832080 	add	r2, r3, #128	; 0x80
  43c03c:	e584200c 	str	r2, [r4, #12]
  43c040:	e2832008 	add	r2, r3, #8	; 0x8
  43c044:	e2833060 	add	r3, r3, #96	; 0x60
  43c048:	e884000c 	stm	r4, {r2, r3}
  43c04c:	e28dd014 	add	sp, sp, #20	; 0x14
  43c050:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43c054:	00a49494 	.word	0x00a49494
  43c058:	00001adc 	.word	0x00001adc
