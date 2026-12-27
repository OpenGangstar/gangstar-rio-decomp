/* _Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE
 * GetModularSkinMesh(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12359
 * Address: 0x00563640  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:GetModularSkinMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12359
 * Status: analysis listing
 */

00563640 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE>:
  563640:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  563644:	e24dd014 	sub	sp, sp, #20	; 0x14
  563648:	e3a03000 	mov	r3, #0	; 0x0
  56364c:	e1a05000 	mov	r5, r0
  563650:	e58d3008 	str	r3, [sp, #8]
  563654:	e58d3000 	str	r3, [sp]
  563658:	e58d3004 	str	r3, [sp, #4]
  56365c:	ebf8b7d1 	bl	3915a8 <_Z9GetDevicev>
  563660:	e3550000 	cmp	r5, #0	; 0x0
  563664:	e5906018 	ldr	r6, [r0, #24]
  563668:	e5963000 	ldr	r3, [r6]
  56366c:	e5934024 	ldr	r4, [r3, #36]
  563670:	e58d500c 	str	r5, [sp, #12]
  563674:	0a000005 	beq	563690 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x50>
  563678:	e5953000 	ldr	r3, [r5]
  56367c:	e3a01001 	mov	r1, #1	; 0x1
  563680:	e513000c 	ldr	r0, [r3, #-12]
  563684:	e2800004 	add	r0, r0, #4	; 0x4
  563688:	e0850000 	add	r0, r5, r0
  56368c:	ebf88d6b 	bl	386c40 <__aeabi_uwrite8+0x610>
  563690:	e3061164 	movw	r1, #24932	; 0x6164
  563694:	e1a00006 	mov	r0, r6
  563698:	e3441d65 	movt	r1, #19813	; 0x4d65
  56369c:	e1a0200d 	mov	r2, sp
  5636a0:	e28d300c 	add	r3, sp, #12	; 0xc
  5636a4:	e12fff34 	blx	r4
  5636a8:	e59d400c 	ldr	r4, [sp, #12]
  5636ac:	e3540000 	cmp	r4, #0	; 0x0
  5636b0:	0a000007 	beq	5636d4 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x94>
  5636b4:	e5943000 	ldr	r3, [r4]
  5636b8:	e3a01001 	mov	r1, #1	; 0x1
  5636bc:	e513600c 	ldr	r6, [r3, #-12]
  5636c0:	e0845006 	add	r5, r4, r6
  5636c4:	e2850004 	add	r0, r5, #4	; 0x4
  5636c8:	ebf88d6a 	bl	386c78 <__aeabi_uwrite8+0x648>
  5636cc:	e3500000 	cmp	r0, #0	; 0x0
  5636d0:	0a000022 	beq	563760 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x120>
  5636d4:	e89d0120 	ldm	sp, {r5, r8}
  5636d8:	e065a008 	rsb	sl, r5, r8
  5636dc:	e1b0a14a 	asrs	sl, sl, #2
  5636e0:	1595a000 	ldrne	sl, [r5]
  5636e4:	e1580005 	cmp	r8, r5
  5636e8:	0a000015 	beq	563744 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x104>
  5636ec:	e4954004 	ldr	r4, [r5], #4
  5636f0:	e3a01001 	mov	r1, #1	; 0x1
  5636f4:	e3540000 	cmp	r4, #0	; 0x0
  5636f8:	0a00000e 	beq	563738 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0xf8>
  5636fc:	e5943000 	ldr	r3, [r4]
  563700:	e513700c 	ldr	r7, [r3, #-12]
  563704:	e0846007 	add	r6, r4, r7
  563708:	e2860004 	add	r0, r6, #4	; 0x4
  56370c:	ebf88d59 	bl	386c78 <__aeabi_uwrite8+0x648>
  563710:	e3500000 	cmp	r0, #0	; 0x0
  563714:	1a000007 	bne	563738 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0xf8>
  563718:	e1a00006 	mov	r0, r6
  56371c:	e7943007 	ldr	r3, [r4, r7]
  563720:	e1a0e00f 	mov	lr, pc
  563724:	e593f008 	ldr	pc, [r3, #8]
  563728:	e7943007 	ldr	r3, [r4, r7]
  56372c:	e1a00006 	mov	r0, r6
  563730:	e1a0e00f 	mov	lr, pc
  563734:	e593f004 	ldr	pc, [r3, #4]
  563738:	e1580005 	cmp	r8, r5
  56373c:	1affffea 	bne	5636ec <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0xac>
  563740:	e59d8000 	ldr	r8, [sp]
  563744:	e3580000 	cmp	r8, #0	; 0x0
  563748:	0a000001 	beq	563754 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x114>
  56374c:	e1a00008 	mov	r0, r8
  563750:	ebf8a369 	bl	38c4fc <_Z10GlitchFreePv>
  563754:	e1a0000a 	mov	r0, sl
  563758:	e28dd014 	add	sp, sp, #20	; 0x14
  56375c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  563760:	e1a00005 	mov	r0, r5
  563764:	e7943006 	ldr	r3, [r4, r6]
  563768:	e1a0e00f 	mov	lr, pc
  56376c:	e593f008 	ldr	pc, [r3, #8]
  563770:	e7943006 	ldr	r3, [r4, r6]
  563774:	e1a00005 	mov	r0, r5
  563778:	e1a0e00f 	mov	lr, pc
  56377c:	e593f004 	ldr	pc, [r3, #4]
  563780:	eaffffd3 	b	5636d4 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE+0x94>
