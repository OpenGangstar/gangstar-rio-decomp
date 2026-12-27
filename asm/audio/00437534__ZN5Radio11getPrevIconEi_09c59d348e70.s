/* _ZN5Radio11getPrevIconEi
 * Radio::getPrevIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16334
 * Address: 0x00437534  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16334
 * Status: analysis listing
 */

00437534 <_ZN5Radio11getPrevIconEi>:
  437534:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  437538:	e1a06000 	mov	r6, r0
  43753c:	eb00009c 	bl	4377b4 <_ZNK5Radio23translateFrameToStationEi>
  437540:	e59f305c 	ldr	r3, [pc, #92]	; 4375a4 <_ZN5Radio11getPrevIconEi+0x70>
  437544:	e79f5003 	ldr	r5, [pc, r3]
  437548:	e5958000 	ldr	r8, [r5]
  43754c:	e3580000 	cmp	r8, #0	; 0x0
  437550:	e1a04000 	mov	r4, r0
  437554:	0a000005 	beq	437570 <_ZN5Radio11getPrevIconEi+0x3c>
  437558:	e5983124 	ldr	r3, [r8, #292]
  43755c:	e2541001 	subs	r1, r4, #1	; 0x1
  437560:	e1a00006 	mov	r0, r6
  437564:	42431001 	submi	r1, r3, #1	; 0x1
  437568:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43756c:	ea00006d 	b	437728 <_ZNK5Radio23translateStationToFrameEi>
  437570:	eb136458 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  437574:	e59f102c 	ldr	r1, [pc, #44]	; 4375a8 <_ZN5Radio11getPrevIconEi+0x74>
  437578:	e30021df 	movw	r2, #479	; 0x1df
  43757c:	e3a03001 	mov	r3, #1	; 0x1
  437580:	e08f1001 	add	r1, pc, r1
  437584:	e1a07000 	mov	r7, r0
  437588:	e3a00f56 	mov	r0, #344	; 0x158
  43758c:	ebfd5346 	bl	38c2ac <_Z11CustomAllocjPKcii>
  437590:	e1a01007 	mov	r1, r7
  437594:	e1a08000 	mov	r8, r0
  437598:	eb04241c 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  43759c:	e5858000 	str	r8, [r5]
  4375a0:	eaffffec 	b	437558 <_ZN5Radio11getPrevIconEi+0x24>
  4375a4:	00a4fa34 	.word	0x00a4fa34
  4375a8:	008f29b8 	.word	0x008f29b8
