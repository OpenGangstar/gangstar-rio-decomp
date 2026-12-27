/* _ZN10VehicleTabD0Ev
 * VehicleTab::~VehicleTab()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31547
 * Address: 0x0062e3d0  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31547
 * Status: analysis listing
 */

0062e3d0 <_ZN10VehicleTabD0Ev>:
  62e3d0:	e92d4070 	push	{r4, r5, r6, lr}
  62e3d4:	e59f5080 	ldr	r5, [pc, #128]	; 62e45c <_ZN10VehicleTabD0Ev+0x8c>
  62e3d8:	e59f2080 	ldr	r2, [pc, #128]	; 62e460 <_ZN10VehicleTabD0Ev+0x90>
  62e3dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  62e3e0:	e08f5005 	add	r5, pc, r5
  62e3e4:	e59f3078 	ldr	r3, [pc, #120]	; 62e464 <_ZN10VehicleTabD0Ev+0x94>
  62e3e8:	e590605c 	ldr	r6, [r0, #92]
  62e3ec:	e1a04000 	mov	r4, r0
  62e3f0:	e7952002 	ldr	r2, [r5, r2]
  62e3f4:	e246600c 	sub	r6, r6, #12	; 0xc
  62e3f8:	e7953003 	ldr	r3, [r5, r3]
  62e3fc:	e1560002 	cmp	r6, r2
  62e400:	e2833008 	add	r3, r3, #8	; 0x8
  62e404:	e5803000 	str	r3, [r0]
  62e408:	1a00000a 	bne	62e438 <_ZN10VehicleTabD0Ev+0x68>
  62e40c:	e59f3054 	ldr	r3, [pc, #84]	; 62e468 <_ZN10VehicleTabD0Ev+0x98>
  62e410:	e1a00004 	mov	r0, r4
  62e414:	e7953003 	ldr	r3, [r5, r3]
  62e418:	e2833008 	add	r3, r3, #8	; 0x8
  62e41c:	e5843000 	str	r3, [r4]
  62e420:	eb0b81ab 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  62e424:	e1a00004 	mov	r0, r4
  62e428:	ebf5788d 	bl	38c664 <_ZdlPv>
  62e42c:	e1a00004 	mov	r0, r4
  62e430:	e28dd008 	add	sp, sp, #8	; 0x8
  62e434:	e8bd8070 	pop	{r4, r5, r6, pc}
  62e438:	e2860008 	add	r0, r6, #8	; 0x8
  62e43c:	e3e01000 	mvn	r1, #0	; 0x0
  62e440:	eb1956a6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62e444:	e3500000 	cmp	r0, #0	; 0x0
  62e448:	caffffef 	bgt	62e40c <_ZN10VehicleTabD0Ev+0x3c>
  62e44c:	e1a00006 	mov	r0, r6
  62e450:	e28d1004 	add	r1, sp, #4	; 0x4
  62e454:	eb18fec6 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62e458:	eaffffeb 	b	62e40c <_ZN10VehicleTabD0Ev+0x3c>
  62e45c:	008570c4 	.word	0x008570c4
  62e460:	00004b4c 	.word	0x00004b4c
  62e464:	00002ba4 	.word	0x00002ba4
  62e468:	00003e54 	.word	0x00003e54
