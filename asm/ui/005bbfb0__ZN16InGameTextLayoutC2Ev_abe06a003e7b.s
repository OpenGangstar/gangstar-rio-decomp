/* _ZN16InGameTextLayoutC2Ev
 * InGameTextLayout::InGameTextLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4031
 * Address: 0x005bbfb0  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4031
 * Status: analysis listing
 */

005bbfb0 <_ZN16InGameTextLayoutC2Ev>:
  5bbfb0:	e59f10cc 	ldr	r1, [pc, #204]	; 5bc084 <_ZN16InGameTextLayoutC2Ev+0xd4>
  5bbfb4:	e3a03001 	mov	r3, #1	; 0x1
  5bbfb8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5bbfbc:	e3002449 	movw	r2, #1097	; 0x449
  5bbfc0:	e1a04000 	mov	r4, r0
  5bbfc4:	e24dd010 	sub	sp, sp, #16	; 0x10
  5bbfc8:	e08f1001 	add	r1, pc, r1
  5bbfcc:	e3a00f46 	mov	r0, #280	; 0x118
  5bbfd0:	ebf740b5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bbfd4:	e59f50ac 	ldr	r5, [pc, #172]	; 5bc088 <_ZN16InGameTextLayoutC2Ev+0xd8>
  5bbfd8:	e59f10ac 	ldr	r1, [pc, #172]	; 5bc08c <_ZN16InGameTextLayoutC2Ev+0xdc>
  5bbfdc:	e3a08000 	mov	r8, #0	; 0x0
  5bbfe0:	e08f5005 	add	r5, pc, r5
  5bbfe4:	e59f60a4 	ldr	r6, [pc, #164]	; 5bc090 <_ZN16InGameTextLayoutC2Ev+0xe0>
  5bbfe8:	e08f1001 	add	r1, pc, r1
  5bbfec:	e1a02005 	mov	r2, r5
  5bbff0:	e08f6006 	add	r6, pc, r6
  5bbff4:	e1a07000 	mov	r7, r0
  5bbff8:	ebfff584 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bbffc:	e59f3090 	ldr	r3, [pc, #144]	; 5bc094 <_ZN16InGameTextLayoutC2Ev+0xe4>
  5bc000:	e3a02001 	mov	r2, #1	; 0x1
  5bc004:	e1a00008 	mov	r0, r8
  5bc008:	e5c42008 	strb	r2, [r4, #8]
  5bc00c:	e5847004 	str	r7, [r4, #4]
  5bc010:	e7963003 	ldr	r3, [r6, r3]
  5bc014:	e5c48009 	strb	r8, [r4, #9]
  5bc018:	e2833008 	add	r3, r3, #8	; 0x8
  5bc01c:	e584800c 	str	r8, [r4, #12]
  5bc020:	e5843000 	str	r3, [r4]
  5bc024:	e5c48010 	strb	r8, [r4, #16]
  5bc028:	eb0efb52 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bc02c:	e1a00008 	mov	r0, r8
  5bc030:	eb0efc2e 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bc034:	e59f305c 	ldr	r3, [pc, #92]	; 5bc098 <_ZN16InGameTextLayoutC2Ev+0xe8>
  5bc038:	e7963003 	ldr	r3, [r6, r3]
  5bc03c:	e5d33000 	ldrb	r3, [r3]
  5bc040:	e1530008 	cmp	r3, r8
  5bc044:	0a00000b 	beq	5bc078 <_ZN16InGameTextLayoutC2Ev+0xc8>
  5bc048:	e28d6004 	add	r6, sp, #4	; 0x4
  5bc04c:	e1a01005 	mov	r1, r5
  5bc050:	e28d200c 	add	r2, sp, #12	; 0xc
  5bc054:	e1a00006 	mov	r0, r6
  5bc058:	eb1aca2f 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bc05c:	e1a00006 	mov	r0, r6
  5bc060:	e5941004 	ldr	r1, [r4, #4]
  5bc064:	ebffef61 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bc068:	e59d0004 	ldr	r0, [sp, #4]
  5bc06c:	e28d1008 	add	r1, sp, #8	; 0x8
  5bc070:	e240000c 	sub	r0, r0, #12	; 0xc
  5bc074:	eb1ac7bf 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bc078:	e1a00004 	mov	r0, r4
  5bc07c:	e28dd010 	add	sp, sp, #16	; 0x10
  5bc080:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5bc084:	007957f0 	.word	0x007957f0
  5bc088:	00795928 	.word	0x00795928
  5bc08c:	0079590c 	.word	0x0079590c
  5bc090:	008c94b4 	.word	0x008c94b4
  5bc094:	000022dc 	.word	0x000022dc
  5bc098:	00000794 	.word	0x00000794
