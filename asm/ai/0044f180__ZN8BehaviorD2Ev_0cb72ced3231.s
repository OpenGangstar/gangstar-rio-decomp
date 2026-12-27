/* _ZN8BehaviorD2Ev
 * Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26536
 * Address: 0x0044f180  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 26536
 * Status: analysis listing
 */

0044f180 <_ZN8BehaviorD2Ev>:
  44f180:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44f184:	e3a0b000 	mov	fp, #0	; 0x0
  44f188:	e1a04000 	mov	r4, r0
  44f18c:	e2808008 	add	r8, r0, #8	; 0x8
  44f190:	e1a0900b 	mov	r9, fp
  44f194:	e4983004 	ldr	r3, [r8], #4
  44f198:	e3530000 	cmp	r3, #0	; 0x0
  44f19c:	c3a05000 	movgt	r5, #0	; 0x0
  44f1a0:	da00000c 	ble	44f1d8 <_ZN8BehaviorD2Ev+0x58>
  44f1a4:	e5987004 	ldr	r7, [r8, #4]
  44f1a8:	e1a0a105 	lsl	sl, r5, #2
  44f1ac:	e7976105 	ldr	r6, [r7, r5, lsl #2]
  44f1b0:	e2855001 	add	r5, r5, #1	; 0x1
  44f1b4:	e2560000 	subs	r0, r6, #0	; 0x0
  44f1b8:	0a000002 	beq	44f1c8 <_ZN8BehaviorD2Ev+0x48>
  44f1bc:	eb000081 	bl	44f3c8 <_ZN8Behavior5ChildD1Ev>
  44f1c0:	e1a00006 	mov	r0, r6
  44f1c4:	ebfcf526 	bl	38c664 <_ZdlPv>
  44f1c8:	e787900a 	str	r9, [r7, sl]
  44f1cc:	e5183004 	ldr	r3, [r8, #-4]
  44f1d0:	e1530005 	cmp	r3, r5
  44f1d4:	cafffff2 	bgt	44f1a4 <_ZN8BehaviorD2Ev+0x24>
  44f1d8:	e5980004 	ldr	r0, [r8, #4]
  44f1dc:	e3500000 	cmp	r0, #0	; 0x0
  44f1e0:	0a000000 	beq	44f1e8 <_ZN8BehaviorD2Ev+0x68>
  44f1e4:	ebfcf520 	bl	38c66c <_ZdaPv>
  44f1e8:	e28bb001 	add	fp, fp, #1	; 0x1
  44f1ec:	e5889004 	str	r9, [r8, #4]
  44f1f0:	e35b0002 	cmp	fp, #2	; 0x2
  44f1f4:	1affffe6 	bne	44f194 <_ZN8BehaviorD2Ev+0x14>
  44f1f8:	e5940000 	ldr	r0, [r4]
  44f1fc:	e3500000 	cmp	r0, #0	; 0x0
  44f200:	0a000000 	beq	44f208 <_ZN8BehaviorD2Ev+0x88>
  44f204:	ebfcf518 	bl	38c66c <_ZdaPv>
  44f208:	e5940004 	ldr	r0, [r4, #4]
  44f20c:	e3a03000 	mov	r3, #0	; 0x0
  44f210:	e5843000 	str	r3, [r4]
  44f214:	e1500003 	cmp	r0, r3
  44f218:	0a000000 	beq	44f220 <_ZN8BehaviorD2Ev+0xa0>
  44f21c:	ebfcf512 	bl	38c66c <_ZdaPv>
  44f220:	e5945038 	ldr	r5, [r4, #56]
  44f224:	e3a06000 	mov	r6, #0	; 0x0
  44f228:	e59f303c 	ldr	r3, [pc, #60]	; 44f26c <_ZN8BehaviorD2Ev+0xec>
  44f22c:	e245500c 	sub	r5, r5, #12	; 0xc
  44f230:	e5846004 	str	r6, [r4, #4]
  44f234:	e79f3003 	ldr	r3, [pc, r3]
  44f238:	e1550003 	cmp	r5, r3
  44f23c:	1a000001 	bne	44f248 <_ZN8BehaviorD2Ev+0xc8>
  44f240:	e1a00004 	mov	r0, r4
  44f244:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44f248:	e2850008 	add	r0, r5, #8	; 0x8
  44f24c:	e3e01000 	mvn	r1, #0	; 0x0
  44f250:	eb20d322 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44f254:	e1500006 	cmp	r0, r6
  44f258:	cafffff8 	bgt	44f240 <_ZN8BehaviorD2Ev+0xc0>
  44f25c:	e1a00005 	mov	r0, r5
  44f260:	e1a01006 	mov	r1, r6
  44f264:	ebfcf445 	bl	38c380 <_Z10CustomFreePvi>
  44f268:	eafffff4 	b	44f240 <_ZN8BehaviorD2Ev+0xc0>
  44f26c:	00a3a428 	.word	0x00a3a428
