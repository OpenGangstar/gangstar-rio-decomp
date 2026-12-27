/* _Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21535
 * Address: 0x003a9220  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:makeMaterialSolid
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21535
 * Status: analysis listing
 */

003a9220 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  3a9220:	e92d4070 	push	{r4, r5, r6, lr}
  3a9224:	e1a04000 	mov	r4, r0
  3a9228:	e24dd008 	sub	sp, sp, #8	; 0x8
  3a922c:	ebffa0e5 	bl	3915c8 <_Z14GetVideoDriverv>
  3a9230:	e5943000 	ldr	r3, [r4]
  3a9234:	e3530000 	cmp	r3, #0	; 0x0
  3a9238:	0a00000c 	beq	3a9270 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x50>
  3a923c:	e5930004 	ldr	r0, [r3, #4]
  3a9240:	e3500000 	cmp	r0, #0	; 0x0
  3a9244:	e58d0004 	str	r0, [sp, #4]
  3a9248:	0a000015 	beq	3a92a4 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x84>
  3a924c:	e3a01001 	mov	r1, #1	; 0x1
  3a9250:	ebff767a 	bl	386c40 <__aeabi_uwrite8+0x610>
  3a9254:	e59d3004 	ldr	r3, [sp, #4]
  3a9258:	e3530000 	cmp	r3, #0	; 0x0
  3a925c:	0a000010 	beq	3a92a4 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x84>
  3a9260:	e28d0004 	add	r0, sp, #4	; 0x4
  3a9264:	eb012e5f 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a9268:	e28dd008 	add	sp, sp, #8	; 0x8
  3a926c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9270:	e59f007c 	ldr	r0, [pc, #124]	; 3a92f4 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xd4>
  3a9274:	e3a010a6 	mov	r1, #166	; 0xa6
  3a9278:	e59f2078 	ldr	r2, [pc, #120]	; 3a92f8 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xd8>
  3a927c:	e59f3078 	ldr	r3, [pc, #120]	; 3a92fc <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xdc>
  3a9280:	e08f0000 	add	r0, pc, r0
  3a9284:	e08f2002 	add	r2, pc, r2
  3a9288:	e08f3003 	add	r3, pc, r3
  3a928c:	ebff203b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a9290:	e5943000 	ldr	r3, [r4]
  3a9294:	e5930004 	ldr	r0, [r3, #4]
  3a9298:	e3500000 	cmp	r0, #0	; 0x0
  3a929c:	e58d0004 	str	r0, [sp, #4]
  3a92a0:	1affffe9 	bne	3a924c <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2c>
  3a92a4:	e59f6054 	ldr	r6, [pc, #84]	; 3a9300 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xe0>
  3a92a8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a92ac:	e59f5050 	ldr	r5, [pc, #80]	; 3a9304 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xe4>
  3a92b0:	e59f4050 	ldr	r4, [pc, #80]	; 3a9308 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xe8>
  3a92b4:	e08f6006 	add	r6, pc, r6
  3a92b8:	e08f5005 	add	r5, pc, r5
  3a92bc:	e1a00006 	mov	r0, r6
  3a92c0:	e08f4004 	add	r4, pc, r4
  3a92c4:	e1a02005 	mov	r2, r5
  3a92c8:	e1a03004 	mov	r3, r4
  3a92cc:	ebff202b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a92d0:	e59d3004 	ldr	r3, [sp, #4]
  3a92d4:	e3530000 	cmp	r3, #0	; 0x0
  3a92d8:	1affffe0 	bne	3a9260 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x40>
  3a92dc:	e1a00006 	mov	r0, r6
  3a92e0:	e1a02005 	mov	r2, r5
  3a92e4:	e1a03004 	mov	r3, r4
  3a92e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a92ec:	ebff2023 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a92f0:	eaffffda 	b	3a9260 <_Z17makeMaterialSolidN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x40>
  3a92f4:	00980b14 	.word	0x00980b14
  3a92f8:	009862a4 	.word	0x009862a4
  3a92fc:	00980b48 	.word	0x00980b48
  3a9300:	00980ae0 	.word	0x00980ae0
  3a9304:	009862c4 	.word	0x009862c4
  3a9308:	00980b10 	.word	0x00980b10
