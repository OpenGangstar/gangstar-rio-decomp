/* _ZN10VehicleTabD1Ev
 * VehicleTab::~VehicleTab()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12304
 * Address: 0x0062e33c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12304
 * Status: analysis listing
 */

0062e33c <_ZN10VehicleTabD1Ev>:
  62e33c:	e92d4070 	push	{r4, r5, r6, lr}
  62e340:	e59f4078 	ldr	r4, [pc, #120]	; 62e3c0 <_ZN10VehicleTabD1Ev+0x84>
  62e344:	e59f2078 	ldr	r2, [pc, #120]	; 62e3c4 <_ZN10VehicleTabD1Ev+0x88>
  62e348:	e24dd008 	sub	sp, sp, #8	; 0x8
  62e34c:	e08f4004 	add	r4, pc, r4
  62e350:	e59f3070 	ldr	r3, [pc, #112]	; 62e3c8 <_ZN10VehicleTabD1Ev+0x8c>
  62e354:	e590605c 	ldr	r6, [r0, #92]
  62e358:	e1a05000 	mov	r5, r0
  62e35c:	e7942002 	ldr	r2, [r4, r2]
  62e360:	e246600c 	sub	r6, r6, #12	; 0xc
  62e364:	e7943003 	ldr	r3, [r4, r3]
  62e368:	e1560002 	cmp	r6, r2
  62e36c:	e2833008 	add	r3, r3, #8	; 0x8
  62e370:	e5803000 	str	r3, [r0]
  62e374:	1a000008 	bne	62e39c <_ZN10VehicleTabD1Ev+0x60>
  62e378:	e59f304c 	ldr	r3, [pc, #76]	; 62e3cc <_ZN10VehicleTabD1Ev+0x90>
  62e37c:	e1a00005 	mov	r0, r5
  62e380:	e7943003 	ldr	r3, [r4, r3]
  62e384:	e2833008 	add	r3, r3, #8	; 0x8
  62e388:	e5853000 	str	r3, [r5]
  62e38c:	eb0b81d0 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  62e390:	e1a00005 	mov	r0, r5
  62e394:	e28dd008 	add	sp, sp, #8	; 0x8
  62e398:	e8bd8070 	pop	{r4, r5, r6, pc}
  62e39c:	e2860008 	add	r0, r6, #8	; 0x8
  62e3a0:	e3e01000 	mvn	r1, #0	; 0x0
  62e3a4:	eb1956cd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62e3a8:	e3500000 	cmp	r0, #0	; 0x0
  62e3ac:	cafffff1 	bgt	62e378 <_ZN10VehicleTabD1Ev+0x3c>
  62e3b0:	e1a00006 	mov	r0, r6
  62e3b4:	e28d1004 	add	r1, sp, #4	; 0x4
  62e3b8:	eb18feed 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62e3bc:	eaffffed 	b	62e378 <_ZN10VehicleTabD1Ev+0x3c>
  62e3c0:	00857158 	.word	0x00857158
  62e3c4:	00004b4c 	.word	0x00004b4c
  62e3c8:	00002ba4 	.word	0x00002ba4
  62e3cc:	00003e54 	.word	0x00003e54
