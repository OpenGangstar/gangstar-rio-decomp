/* _ZN8BehaviorD1Ev
 * Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33164
 * Address: 0x0044f270  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 33164
 * Status: analysis listing
 */

0044f270 <_ZN8BehaviorD1Ev>:
  44f270:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44f274:	e3a0b000 	mov	fp, #0	; 0x0
  44f278:	e1a04000 	mov	r4, r0
  44f27c:	e2808008 	add	r8, r0, #8	; 0x8
  44f280:	e1a0900b 	mov	r9, fp
  44f284:	e4983004 	ldr	r3, [r8], #4
  44f288:	e3530000 	cmp	r3, #0	; 0x0
  44f28c:	c3a05000 	movgt	r5, #0	; 0x0
  44f290:	da00000c 	ble	44f2c8 <_ZN8BehaviorD1Ev+0x58>
  44f294:	e5987004 	ldr	r7, [r8, #4]
  44f298:	e1a0a105 	lsl	sl, r5, #2
  44f29c:	e7976105 	ldr	r6, [r7, r5, lsl #2]
  44f2a0:	e2855001 	add	r5, r5, #1	; 0x1
  44f2a4:	e2560000 	subs	r0, r6, #0	; 0x0
  44f2a8:	0a000002 	beq	44f2b8 <_ZN8BehaviorD1Ev+0x48>
  44f2ac:	eb000045 	bl	44f3c8 <_ZN8Behavior5ChildD1Ev>
  44f2b0:	e1a00006 	mov	r0, r6
  44f2b4:	ebfcf4ea 	bl	38c664 <_ZdlPv>
  44f2b8:	e787900a 	str	r9, [r7, sl]
  44f2bc:	e5183004 	ldr	r3, [r8, #-4]
  44f2c0:	e1530005 	cmp	r3, r5
  44f2c4:	cafffff2 	bgt	44f294 <_ZN8BehaviorD1Ev+0x24>
  44f2c8:	e5980004 	ldr	r0, [r8, #4]
  44f2cc:	e3500000 	cmp	r0, #0	; 0x0
  44f2d0:	0a000000 	beq	44f2d8 <_ZN8BehaviorD1Ev+0x68>
  44f2d4:	ebfcf4e4 	bl	38c66c <_ZdaPv>
  44f2d8:	e28bb001 	add	fp, fp, #1	; 0x1
  44f2dc:	e5889004 	str	r9, [r8, #4]
  44f2e0:	e35b0002 	cmp	fp, #2	; 0x2
  44f2e4:	1affffe6 	bne	44f284 <_ZN8BehaviorD1Ev+0x14>
  44f2e8:	e5940000 	ldr	r0, [r4]
  44f2ec:	e3500000 	cmp	r0, #0	; 0x0
  44f2f0:	0a000000 	beq	44f2f8 <_ZN8BehaviorD1Ev+0x88>
  44f2f4:	ebfcf4dc 	bl	38c66c <_ZdaPv>
  44f2f8:	e5940004 	ldr	r0, [r4, #4]
  44f2fc:	e3a03000 	mov	r3, #0	; 0x0
  44f300:	e5843000 	str	r3, [r4]
  44f304:	e1500003 	cmp	r0, r3
  44f308:	0a000000 	beq	44f310 <_ZN8BehaviorD1Ev+0xa0>
  44f30c:	ebfcf4d6 	bl	38c66c <_ZdaPv>
  44f310:	e5945038 	ldr	r5, [r4, #56]
  44f314:	e3a06000 	mov	r6, #0	; 0x0
  44f318:	e59f303c 	ldr	r3, [pc, #60]	; 44f35c <_ZN8BehaviorD1Ev+0xec>
  44f31c:	e245500c 	sub	r5, r5, #12	; 0xc
  44f320:	e5846004 	str	r6, [r4, #4]
  44f324:	e79f3003 	ldr	r3, [pc, r3]
  44f328:	e1550003 	cmp	r5, r3
  44f32c:	1a000001 	bne	44f338 <_ZN8BehaviorD1Ev+0xc8>
  44f330:	e1a00004 	mov	r0, r4
  44f334:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44f338:	e2850008 	add	r0, r5, #8	; 0x8
  44f33c:	e3e01000 	mvn	r1, #0	; 0x0
  44f340:	eb20d2e6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44f344:	e1500006 	cmp	r0, r6
  44f348:	cafffff8 	bgt	44f330 <_ZN8BehaviorD1Ev+0xc0>
  44f34c:	e1a00005 	mov	r0, r5
  44f350:	e1a01006 	mov	r1, r6
  44f354:	ebfcf409 	bl	38c380 <_Z10CustomFreePvi>
  44f358:	eafffff4 	b	44f330 <_ZN8BehaviorD1Ev+0xc0>
  44f35c:	00a3a338 	.word	0x00a3a338
