/* _ZN22RadioStationController14selectRandomAdEv
 * RadioStationController::selectRandomAd()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25393
 * Address: 0x0053f1c4  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 25393
 * Status: analysis listing
 */

0053f1c4 <_ZN22RadioStationController14selectRandomAdEv>:
  53f1c4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  53f1c8:	e9900018 	ldmib	r0, {r3, r4}
  53f1cc:	e1a05000 	mov	r5, r0
  53f1d0:	e0634004 	rsb	r4, r3, r4
  53f1d4:	e1b04144 	asrs	r4, r4, #2
  53f1d8:	12807004 	addne	r7, r0, #4	; 0x4
  53f1dc:	0a00001f 	beq	53f260 <_ZN22RadioStationController14selectRandomAdEv+0x9c>
  53f1e0:	eb0b7167 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  53f1e4:	e9950050 	ldmib	r5, {r4, r6}
  53f1e8:	e0646006 	rsb	r6, r4, r6
  53f1ec:	e1a06146 	asr	r6, r6, #2
  53f1f0:	e1a01006 	mov	r1, r6
  53f1f4:	e2466001 	sub	r6, r6, #1	; 0x1
  53f1f8:	ebf908c6 	bl	381518 <__aeabi_uidivmod>
  53f1fc:	e5953010 	ldr	r3, [r5, #16]
  53f200:	e7942101 	ldr	r2, [r4, r1, lsl #2]
  53f204:	e1510006 	cmp	r1, r6
  53f208:	e7938102 	ldr	r8, [r3, r2, lsl #2]
  53f20c:	2a00000e 	bcs	53f24c <_ZN22RadioStationController14selectRandomAdEv+0x88>
  53f210:	e2812001 	add	r2, r1, #1	; 0x1
  53f214:	e1a03001 	mov	r3, r1
  53f218:	e1a02102 	lsl	r2, r2, #2
  53f21c:	e794c002 	ldr	ip, [r4, r2]
  53f220:	e1a00101 	lsl	r0, r1, #2
  53f224:	e2833001 	add	r3, r3, #1	; 0x1
  53f228:	e2822004 	add	r2, r2, #4	; 0x4
  53f22c:	e1a01003 	mov	r1, r3
  53f230:	e784c000 	str	ip, [r4, r0]
  53f234:	e9950050 	ldmib	r5, {r4, r6}
  53f238:	e0646006 	rsb	r6, r4, r6
  53f23c:	e1a06146 	asr	r6, r6, #2
  53f240:	e2466001 	sub	r6, r6, #1	; 0x1
  53f244:	e1560003 	cmp	r6, r3
  53f248:	8afffff3 	bhi	53f21c <_ZN22RadioStationController14selectRandomAdEv+0x58>
  53f24c:	e1a00007 	mov	r0, r7
  53f250:	e1a01006 	mov	r1, r6
  53f254:	eb003d29 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f258:	e1a00008 	mov	r0, r8
  53f25c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  53f260:	e2807004 	add	r7, r0, #4	; 0x4
  53f264:	e590101c 	ldr	r1, [r0, #28]
  53f268:	e1a00007 	mov	r0, r7
  53f26c:	eb003d23 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53f270:	e595301c 	ldr	r3, [r5, #28]
  53f274:	e3530000 	cmp	r3, #0	; 0x0
  53f278:	daffffd8 	ble	53f1e0 <_ZN22RadioStationController14selectRandomAdEv+0x1c>
  53f27c:	e5953004 	ldr	r3, [r5, #4]
  53f280:	e7834104 	str	r4, [r3, r4, lsl #2]
  53f284:	e2844001 	add	r4, r4, #1	; 0x1
  53f288:	e595301c 	ldr	r3, [r5, #28]
  53f28c:	e1540003 	cmp	r4, r3
  53f290:	bafffff9 	blt	53f27c <_ZN22RadioStationController14selectRandomAdEv+0xb8>
  53f294:	eaffffd1 	b	53f1e0 <_ZN22RadioStationController14selectRandomAdEv+0x1c>
