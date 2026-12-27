/* _ZN5Radio11getNextIconEi
 * Radio::getNextIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7944
 * Address: 0x004374b8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7944
 * Status: analysis listing
 */

004374b8 <_ZN5Radio11getNextIconEi>:
  4374b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4374bc:	e1a05000 	mov	r5, r0
  4374c0:	eb0000bb 	bl	4377b4 <_ZNK5Radio23translateFrameToStationEi>
  4374c4:	e59f3060 	ldr	r3, [pc, #96]	; 43752c <_ZN5Radio11getNextIconEi+0x74>
  4374c8:	e79f4003 	ldr	r4, [pc, r3]
  4374cc:	e5948000 	ldr	r8, [r4]
  4374d0:	e3580000 	cmp	r8, #0	; 0x0
  4374d4:	e1a06000 	mov	r6, r0
  4374d8:	0a000006 	beq	4374f8 <_ZN5Radio11getNextIconEi+0x40>
  4374dc:	e5983124 	ldr	r3, [r8, #292]
  4374e0:	e2861001 	add	r1, r6, #1	; 0x1
  4374e4:	e1a00005 	mov	r0, r5
  4374e8:	e1510003 	cmp	r1, r3
  4374ec:	a3a01000 	movge	r1, #0	; 0x0
  4374f0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4374f4:	ea00008b 	b	437728 <_ZNK5Radio23translateStationToFrameEi>
  4374f8:	eb136476 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4374fc:	e59f102c 	ldr	r1, [pc, #44]	; 437530 <_ZN5Radio11getNextIconEi+0x78>
  437500:	e30021df 	movw	r2, #479	; 0x1df
  437504:	e3a03001 	mov	r3, #1	; 0x1
  437508:	e08f1001 	add	r1, pc, r1
  43750c:	e1a07000 	mov	r7, r0
  437510:	e3a00f56 	mov	r0, #344	; 0x158
  437514:	ebfd5364 	bl	38c2ac <_Z11CustomAllocjPKcii>
  437518:	e1a01007 	mov	r1, r7
  43751c:	e1a08000 	mov	r8, r0
  437520:	eb04243a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  437524:	e5848000 	str	r8, [r4]
  437528:	eaffffeb 	b	4374dc <_ZN5Radio11getNextIconEi+0x24>
  43752c:	00a4fab0 	.word	0x00a4fab0
  437530:	008f2a30 	.word	0x008f2a30
