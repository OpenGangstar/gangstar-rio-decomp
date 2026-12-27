/* _ZN10Checkpoint4LoadERKN7Structs10CheckpointE
 * Checkpoint::Load(Structs::Checkpoint const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13630
 * Address: 0x004869ac  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13630
 * Status: analysis listing
 */

004869ac <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>:
  4869ac:	e92d4070 	push	{r4, r5, r6, lr}
  4869b0:	e1a04000 	mov	r4, r0
  4869b4:	e1a05001 	mov	r5, r1
  4869b8:	ebff3b2a 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  4869bc:	e1a01005 	mov	r1, r5
  4869c0:	e1a02000 	mov	r2, r0
  4869c4:	e1a00004 	mov	r0, r4
  4869c8:	eb0107c1 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  4869cc:	e5953070 	ldr	r3, [r5, #112]
  4869d0:	e1a00004 	mov	r0, r4
  4869d4:	e5843088 	str	r3, [r4, #136]
  4869d8:	e5953068 	ldr	r3, [r5, #104]
  4869dc:	e584308c 	str	r3, [r4, #140]
  4869e0:	e5953064 	ldr	r3, [r5, #100]
  4869e4:	e5843090 	str	r3, [r4, #144]
  4869e8:	e5d53078 	ldrb	r3, [r5, #120]
  4869ec:	e5c43094 	strb	r3, [r4, #148]
  4869f0:	e5d5306d 	ldrb	r3, [r5, #109]
  4869f4:	e5c43095 	strb	r3, [r4, #149]
  4869f8:	e5d5306c 	ldrb	r3, [r5, #108]
  4869fc:	e5c43097 	strb	r3, [r4, #151]
  486a00:	ebfd10a9 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a04:	e3500021 	cmp	r0, #33	; 0x21
  486a08:	08bd8070 	popeq	{r4, r5, r6, pc}
  486a0c:	e1a00004 	mov	r0, r4
  486a10:	ebfd10a5 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a14:	e350002b 	cmp	r0, #43	; 0x2b
  486a18:	0a00000f 	beq	486a5c <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE+0xb0>
  486a1c:	e1a00004 	mov	r0, r4
  486a20:	ebfd10a1 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a24:	e350001f 	cmp	r0, #31	; 0x1f
  486a28:	0a00000b 	beq	486a5c <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE+0xb0>
  486a2c:	e1a00004 	mov	r0, r4
  486a30:	ebfd109d 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a34:	e3500025 	cmp	r0, #37	; 0x25
  486a38:	0a000007 	beq	486a5c <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE+0xb0>
  486a3c:	e1a00004 	mov	r0, r4
  486a40:	ebfd1099 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a44:	e3500028 	cmp	r0, #40	; 0x28
  486a48:	0a000003 	beq	486a5c <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE+0xb0>
  486a4c:	e1a00004 	mov	r0, r4
  486a50:	ebfd1095 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  486a54:	e350002c 	cmp	r0, #44	; 0x2c
  486a58:	1a000002 	bne	486a68 <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE+0xbc>
  486a5c:	e5943008 	ldr	r3, [r4, #8]
  486a60:	e3833020 	orr	r3, r3, #32	; 0x20
  486a64:	e5843008 	str	r3, [r4, #8]
  486a68:	ebfc27e7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  486a6c:	e1a01004 	mov	r1, r4
  486a70:	ebff3ba3 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  486a74:	ebfc101f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  486a78:	e59000c8 	ldr	r0, [r0, #200]
  486a7c:	e3500000 	cmp	r0, #0	; 0x0
  486a80:	08bd8070 	popeq	{r4, r5, r6, pc}
  486a84:	e1a01004 	mov	r1, r4
  486a88:	e3a02000 	mov	r2, #0	; 0x0
  486a8c:	e8bd4070 	pop	{r4, r5, r6, lr}
  486a90:	eafeb7b8 	b	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
