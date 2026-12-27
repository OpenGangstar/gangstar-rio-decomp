/* _ZN16SpawnZoneTweakerD0Ev
 * SpawnZoneTweaker::~SpawnZoneTweaker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35013
 * Address: 0x00514358  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZoneTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35013
 * Status: analysis listing
 */

00514358 <_ZN16SpawnZoneTweakerD0Ev>:
  514358:	e92d4070 	push	{r4, r5, r6, lr}
  51435c:	e59f5080 	ldr	r5, [pc, #128]	; 5143e4 <_ZN16SpawnZoneTweakerD0Ev+0x8c>
  514360:	e59f2080 	ldr	r2, [pc, #128]	; 5143e8 <_ZN16SpawnZoneTweakerD0Ev+0x90>
  514364:	e24dd008 	sub	sp, sp, #8	; 0x8
  514368:	e08f5005 	add	r5, pc, r5
  51436c:	e59f3078 	ldr	r3, [pc, #120]	; 5143ec <_ZN16SpawnZoneTweakerD0Ev+0x94>
  514370:	e590605c 	ldr	r6, [r0, #92]
  514374:	e1a04000 	mov	r4, r0
  514378:	e7952002 	ldr	r2, [r5, r2]
  51437c:	e246600c 	sub	r6, r6, #12	; 0xc
  514380:	e7953003 	ldr	r3, [r5, r3]
  514384:	e1560002 	cmp	r6, r2
  514388:	e2833008 	add	r3, r3, #8	; 0x8
  51438c:	e5803000 	str	r3, [r0]
  514390:	1a00000a 	bne	5143c0 <_ZN16SpawnZoneTweakerD0Ev+0x68>
  514394:	e59f3054 	ldr	r3, [pc, #84]	; 5143f0 <_ZN16SpawnZoneTweakerD0Ev+0x98>
  514398:	e1a00004 	mov	r0, r4
  51439c:	e7953003 	ldr	r3, [r5, r3]
  5143a0:	e2833008 	add	r3, r3, #8	; 0x8
  5143a4:	e5843000 	str	r3, [r4]
  5143a8:	eb0fe9c9 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  5143ac:	e1a00004 	mov	r0, r4
  5143b0:	ebf9e0ab 	bl	38c664 <_ZdlPv>
  5143b4:	e1a00004 	mov	r0, r4
  5143b8:	e28dd008 	add	sp, sp, #8	; 0x8
  5143bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5143c0:	e2860008 	add	r0, r6, #8	; 0x8
  5143c4:	e3e01000 	mvn	r1, #0	; 0x0
  5143c8:	eb1dbec4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5143cc:	e3500000 	cmp	r0, #0	; 0x0
  5143d0:	caffffef 	bgt	514394 <_ZN16SpawnZoneTweakerD0Ev+0x3c>
  5143d4:	e1a00006 	mov	r0, r6
  5143d8:	e28d1004 	add	r1, sp, #4	; 0x4
  5143dc:	eb1d66e4 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5143e0:	eaffffeb 	b	514394 <_ZN16SpawnZoneTweakerD0Ev+0x3c>
  5143e4:	0097113c 	.word	0x0097113c
  5143e8:	00004b4c 	.word	0x00004b4c
  5143ec:	00002394 	.word	0x00002394
  5143f0:	00003e54 	.word	0x00003e54
