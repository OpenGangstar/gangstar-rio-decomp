/* _ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE
 * Teleport::Load(Structs::CheckpointTeleport const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25709
 * Address: 0x004c76d0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25709
 * Status: analysis listing
 */

004c76d0 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE>:
  4c76d0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4c76d4:	e1a04000 	mov	r4, r0
  4c76d8:	e1a05001 	mov	r5, r1
  4c76dc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4c76e0:	ebfefcb1 	bl	4869ac <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  4c76e4:	e5942050 	ldr	r2, [r4, #80]
  4c76e8:	e5953070 	ldr	r3, [r5, #112]
  4c76ec:	e3520067 	cmp	r2, #103	; 0x67
  4c76f0:	e5843088 	str	r3, [r4, #136]
  4c76f4:	0a00001d 	beq	4c7770 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0xa0>
  4c76f8:	e59f3090 	ldr	r3, [pc, #144]	; 4c7790 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0xc0>
  4c76fc:	e79f0003 	ldr	r0, [pc, r3]
  4c7700:	ebfc9abc 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4c7704:	e5943024 	ldr	r3, [r4, #36]
  4c7708:	e3530000 	cmp	r3, #0	; 0x0
  4c770c:	e5902000 	ldr	r2, [r0]
  4c7710:	e1a06000 	mov	r6, r0
  4c7714:	e5927074 	ldr	r7, [r2, #116]
  4c7718:	e58d3004 	str	r3, [sp, #4]
  4c771c:	0a000005 	beq	4c7738 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x68>
  4c7720:	e5932000 	ldr	r2, [r3]
  4c7724:	e3a01001 	mov	r1, #1	; 0x1
  4c7728:	e512000c 	ldr	r0, [r2, #-12]
  4c772c:	e2800004 	add	r0, r0, #4	; 0x4
  4c7730:	e0830000 	add	r0, r3, r0
  4c7734:	ebfafd41 	bl	386c40 <__aeabi_uwrite8+0x610>
  4c7738:	e1a00006 	mov	r0, r6
  4c773c:	e28d1004 	add	r1, sp, #4	; 0x4
  4c7740:	e12fff37 	blx	r7
  4c7744:	e59d3004 	ldr	r3, [sp, #4]
  4c7748:	e3530000 	cmp	r3, #0	; 0x0
  4c774c:	0a000003 	beq	4c7760 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x90>
  4c7750:	e5932000 	ldr	r2, [r3]
  4c7754:	e512000c 	ldr	r0, [r2, #-12]
  4c7758:	e0830000 	add	r0, r3, r0
  4c775c:	ebfb079e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4c7760:	e5953074 	ldr	r3, [r5, #116]
  4c7764:	e584309c 	str	r3, [r4, #156]
  4c7768:	e28dd00c 	add	sp, sp, #12	; 0xc
  4c776c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4c7770:	ebfb0ce0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4c7774:	e59000c8 	ldr	r0, [r0, #200]
  4c7778:	e3500000 	cmp	r0, #0	; 0x0
  4c777c:	0affffdd 	beq	4c76f8 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x28>
  4c7780:	e1a01004 	mov	r1, r4
  4c7784:	e3a02000 	mov	r2, #0	; 0x0
  4c7788:	ebfdb47a 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  4c778c:	eaffffd9 	b	4c76f8 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x28>
  4c7790:	009c035c 	.word	0x009c035c
