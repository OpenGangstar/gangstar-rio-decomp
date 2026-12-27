/* _ZNK5Radio23translateStationToFrameEi
 * Radio::translateStationToFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5303
 * Address: 0x00437728  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5303
 * Status: analysis listing
 */

00437728 <_ZNK5Radio23translateStationToFrameEi>:
  437728:	e59f307c 	ldr	r3, [pc, #124]	; 4377ac <_ZNK5Radio23translateStationToFrameEi+0x84>
  43772c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  437730:	e79f5003 	ldr	r5, [pc, r3]
  437734:	e1a04000 	mov	r4, r0
  437738:	e1a07001 	mov	r7, r1
  43773c:	e595a000 	ldr	sl, [r5]
  437740:	e590602c 	ldr	r6, [r0, #44]
  437744:	e35a0000 	cmp	sl, #0	; 0x0
  437748:	0a00000a 	beq	437778 <_ZNK5Radio23translateStationToFrameEi+0x50>
  43774c:	e1a01007 	mov	r1, r7
  437750:	e1a0000a 	mov	r0, sl
  437754:	eb043020 	bl	5437dc <_ZNK12SoundManager19getStationIconLabelEi>
  437758:	e1a01000 	mov	r1, r0
  43775c:	e1a00006 	mov	r0, r6
  437760:	eb06d06a 	bl	5eb910 <_ZN7ASprite10GetAnimIdxEPKc>
  437764:	e3a02000 	mov	r2, #0	; 0x0
  437768:	e1a01000 	mov	r1, r0
  43776c:	e594002c 	ldr	r0, [r4, #44]
  437770:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  437774:	ea06cf3a 	b	5eb464 <_ZNK7ASprite18GetFrameFromAFrameEii>
  437778:	eb1363d6 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  43777c:	e59f102c 	ldr	r1, [pc, #44]	; 4377b0 <_ZNK5Radio23translateStationToFrameEi+0x88>
  437780:	e30021df 	movw	r2, #479	; 0x1df
  437784:	e3a03001 	mov	r3, #1	; 0x1
  437788:	e08f1001 	add	r1, pc, r1
  43778c:	e1a08000 	mov	r8, r0
  437790:	e3a00f56 	mov	r0, #344	; 0x158
  437794:	ebfd52c4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  437798:	e1a01008 	mov	r1, r8
  43779c:	e1a0a000 	mov	sl, r0
  4377a0:	eb04239a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4377a4:	e585a000 	str	sl, [r5]
  4377a8:	eaffffe7 	b	43774c <_ZNK5Radio23translateStationToFrameEi+0x24>
  4377ac:	00a4f848 	.word	0x00a4f848
  4377b0:	008f27b0 	.word	0x008f27b0
