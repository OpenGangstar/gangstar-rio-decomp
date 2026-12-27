/* _ZNK5Radio23translateFrameToStationEi
 * Radio::translateFrameToStation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22688
 * Address: 0x004377b4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22688
 * Status: analysis listing
 */

004377b4 <_ZNK5Radio23translateFrameToStationEi>:
  4377b4:	e59f308c 	ldr	r3, [pc, #140]	; 437848 <_ZNK5Radio23translateFrameToStationEi+0x94>
  4377b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4377bc:	e79f6003 	ldr	r6, [pc, r3]
  4377c0:	e1a04000 	mov	r4, r0
  4377c4:	e1a05001 	mov	r5, r1
  4377c8:	e5968000 	ldr	r8, [r6]
  4377cc:	e3580000 	cmp	r8, #0	; 0x0
  4377d0:	0a00000f 	beq	437814 <_ZNK5Radio23translateFrameToStationEi+0x60>
  4377d4:	e5988124 	ldr	r8, [r8, #292]
  4377d8:	e3580000 	cmp	r8, #0	; 0x0
  4377dc:	d3e07000 	mvnle	r7, #0	; 0x0
  4377e0:	da000009 	ble	43780c <_ZNK5Radio23translateFrameToStationEi+0x58>
  4377e4:	e3a06000 	mov	r6, #0	; 0x0
  4377e8:	e3e07000 	mvn	r7, #0	; 0x0
  4377ec:	e1a01006 	mov	r1, r6
  4377f0:	e1a00004 	mov	r0, r4
  4377f4:	ebffffcb 	bl	437728 <_ZNK5Radio23translateStationToFrameEi>
  4377f8:	e1500005 	cmp	r0, r5
  4377fc:	01a07006 	moveq	r7, r6
  437800:	e2866001 	add	r6, r6, #1	; 0x1
  437804:	e1560008 	cmp	r6, r8
  437808:	1afffff7 	bne	4377ec <_ZNK5Radio23translateFrameToStationEi+0x38>
  43780c:	e1a00007 	mov	r0, r7
  437810:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  437814:	eb1363af 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  437818:	e59f102c 	ldr	r1, [pc, #44]	; 43784c <_ZNK5Radio23translateFrameToStationEi+0x98>
  43781c:	e30021df 	movw	r2, #479	; 0x1df
  437820:	e3a03001 	mov	r3, #1	; 0x1
  437824:	e08f1001 	add	r1, pc, r1
  437828:	e1a07000 	mov	r7, r0
  43782c:	e3a00f56 	mov	r0, #344	; 0x158
  437830:	ebfd529d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  437834:	e1a01007 	mov	r1, r7
  437838:	e1a08000 	mov	r8, r0
  43783c:	eb042373 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  437840:	e5868000 	str	r8, [r6]
  437844:	eaffffe2 	b	4377d4 <_ZNK5Radio23translateFrameToStationEi+0x20>
  437848:	00a4f7bc 	.word	0x00a4f7bc
  43784c:	008f2714 	.word	0x008f2714
