/* _ZNK7ASprite23GetNumberOfFrameMarkersEi
 * ASprite::GetNumberOfFrameMarkers(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28173
 * Address: 0x005eb278  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 28173
 * Status: analysis listing
 */

005eb278 <_ZNK7ASprite23GetNumberOfFrameMarkersEi>:
  5eb278:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5eb27c:	e1a06000 	mov	r6, r0
  5eb280:	ebffffdd 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5eb284:	e5d02001 	ldrb	r2, [r0, #1]
  5eb288:	e1a04000 	mov	r4, r0
  5eb28c:	e5d03000 	ldrb	r3, [r0]
  5eb290:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb294:	e6bf3073 	sxth	r3, r3
  5eb298:	e3530000 	cmp	r3, #0	; 0x0
  5eb29c:	d3a07000 	movle	r7, #0	; 0x0
  5eb2a0:	da000021 	ble	5eb32c <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0xb4>
  5eb2a4:	e3a05000 	mov	r5, #0	; 0x0
  5eb2a8:	e1a07005 	mov	r7, r5
  5eb2ac:	ea000005 	b	5eb2c8 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x50>
  5eb2b0:	e5d42001 	ldrb	r2, [r4, #1]
  5eb2b4:	e5d43000 	ldrb	r3, [r4]
  5eb2b8:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb2bc:	e6bf3073 	sxth	r3, r3
  5eb2c0:	e1530005 	cmp	r3, r5
  5eb2c4:	da000018 	ble	5eb32c <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0xb4>
  5eb2c8:	e5d41015 	ldrb	r1, [r4, #21]
  5eb2cc:	e1a00006 	mov	r0, r6
  5eb2d0:	e5d43014 	ldrb	r3, [r4, #20]
  5eb2d4:	e1831401 	orr	r1, r3, r1, lsl #8
  5eb2d8:	e6b51071 	sxtah	r1, r5, r1
  5eb2dc:	e2855001 	add	r5, r5, #1	; 0x1
  5eb2e0:	ebffffcc 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5eb2e4:	e5d02007 	ldrb	r2, [r0, #7]
  5eb2e8:	e1a03000 	mov	r3, r0
  5eb2ec:	e3120008 	tst	r2, #8	; 0x8
  5eb2f0:	1affffee 	bne	5eb2b0 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x38>
  5eb2f4:	e5d01001 	ldrb	r1, [r0, #1]
  5eb2f8:	e1a00006 	mov	r0, r6
  5eb2fc:	e5d33000 	ldrb	r3, [r3]
  5eb300:	e1831401 	orr	r1, r3, r1, lsl #8
  5eb304:	ebffffc8 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5eb308:	e5d42001 	ldrb	r2, [r4, #1]
  5eb30c:	e5d03000 	ldrb	r3, [r0]
  5eb310:	e3530005 	cmp	r3, #5	; 0x5
  5eb314:	e5d43000 	ldrb	r3, [r4]
  5eb318:	02877001 	addeq	r7, r7, #1	; 0x1
  5eb31c:	e1833402 	orr	r3, r3, r2, lsl #8
  5eb320:	e6bf3073 	sxth	r3, r3
  5eb324:	e1530005 	cmp	r3, r5
  5eb328:	caffffe6 	bgt	5eb2c8 <_ZNK7ASprite23GetNumberOfFrameMarkersEi+0x50>
  5eb32c:	e1a00007 	mov	r0, r7
  5eb330:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
