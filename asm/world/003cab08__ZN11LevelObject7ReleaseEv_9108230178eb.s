/* _ZN11LevelObject7ReleaseEv
 * LevelObject::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13961
 * Address: 0x003cab08  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 13961
 * Status: analysis listing
 */

003cab08 <_ZN11LevelObject7ReleaseEv>:
  3cab08:	e92d4070 	push	{r4, r5, r6, lr}
  3cab0c:	e5d0303a 	ldrb	r3, [r0, #58]
  3cab10:	e1a04000 	mov	r4, r0
  3cab14:	e35300ff 	cmp	r3, #255	; 0xff
  3cab18:	0a000006 	beq	3cab38 <_ZN11LevelObject7ReleaseEv+0x30>
  3cab1c:	e5903028 	ldr	r3, [r0, #40]
  3cab20:	e3530000 	cmp	r3, #0	; 0x0
  3cab24:	0a000003 	beq	3cab38 <_ZN11LevelObject7ReleaseEv+0x30>
  3cab28:	eb006b2e 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3cab2c:	e5d4103a 	ldrb	r1, [r4, #58]
  3cab30:	e5942028 	ldr	r2, [r4, #40]
  3cab34:	eb006f5e 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  3cab38:	e5943024 	ldr	r3, [r4, #36]
  3cab3c:	e3530000 	cmp	r3, #0	; 0x0
  3cab40:	0a000023 	beq	3cabd4 <_ZN11LevelObject7ReleaseEv+0xcc>
  3cab44:	e1a00004 	mov	r0, r4
  3cab48:	eb000399 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  3cab4c:	e3500000 	cmp	r0, #0	; 0x0
  3cab50:	1a000034 	bne	3cac28 <_ZN11LevelObject7ReleaseEv+0x120>
  3cab54:	e5943024 	ldr	r3, [r4, #36]
  3cab58:	e3530000 	cmp	r3, #0	; 0x0
  3cab5c:	0a000036 	beq	3cac3c <_ZN11LevelObject7ReleaseEv+0x134>
  3cab60:	e1a00003 	mov	r0, r3
  3cab64:	e5933000 	ldr	r3, [r3]
  3cab68:	e1a0e00f 	mov	lr, pc
  3cab6c:	e593f07c 	ldr	pc, [r3, #124]
  3cab70:	e2840024 	add	r0, r4, #36	; 0x24
  3cab74:	eb066232 	bl	563444 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>
  3cab78:	e5942058 	ldr	r2, [r4, #88]
  3cab7c:	e3520000 	cmp	r2, #0	; 0x0
  3cab80:	0a000013 	beq	3cabd4 <_ZN11LevelObject7ReleaseEv+0xcc>
  3cab84:	e5125004 	ldr	r5, [r2, #-4]
  3cab88:	e3a01000 	mov	r1, #0	; 0x0
  3cab8c:	e0855085 	add	r5, r5, r5, lsl #1
  3cab90:	e0825105 	add	r5, r2, r5, lsl #2
  3cab94:	e1520005 	cmp	r2, r5
  3cab98:	0a000009 	beq	3cabc4 <_ZN11LevelObject7ReleaseEv+0xbc>
  3cab9c:	e515300c 	ldr	r3, [r5, #-12]
  3caba0:	e1530001 	cmp	r3, r1
  3caba4:	e1a00003 	mov	r0, r3
  3caba8:	0a000001 	beq	3cabb4 <_ZN11LevelObject7ReleaseEv+0xac>
  3cabac:	ebff05f3 	bl	38c380 <_Z10CustomFreePvi>
  3cabb0:	e5942058 	ldr	r2, [r4, #88]
  3cabb4:	e245500c 	sub	r5, r5, #12	; 0xc
  3cabb8:	e3a01000 	mov	r1, #0	; 0x0
  3cabbc:	e1520005 	cmp	r2, r5
  3cabc0:	1afffff5 	bne	3cab9c <_ZN11LevelObject7ReleaseEv+0x94>
  3cabc4:	e2420008 	sub	r0, r2, #8	; 0x8
  3cabc8:	ebff06a7 	bl	38c66c <_ZdaPv>
  3cabcc:	e3a03000 	mov	r3, #0	; 0x0
  3cabd0:	e5843058 	str	r3, [r4, #88]
  3cabd4:	e594502c 	ldr	r5, [r4, #44]
  3cabd8:	e3550000 	cmp	r5, #0	; 0x0
  3cabdc:	0a000005 	beq	3cabf8 <_ZN11LevelObject7ReleaseEv+0xf0>
  3cabe0:	e1a00005 	mov	r0, r5
  3cabe4:	eb00309c 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  3cabe8:	e1a00005 	mov	r0, r5
  3cabec:	ebff069c 	bl	38c664 <_ZdlPv>
  3cabf0:	e3a03000 	mov	r3, #0	; 0x0
  3cabf4:	e584302c 	str	r3, [r4, #44]
  3cabf8:	e5943000 	ldr	r3, [r4]
  3cabfc:	e1a00004 	mov	r0, r4
  3cac00:	e1a0e00f 	mov	lr, pc
  3cac04:	e593f100 	ldr	pc, [r3, #256]
  3cac08:	e5d43068 	ldrb	r3, [r4, #104]
  3cac0c:	e3530000 	cmp	r3, #0	; 0x0
  3cac10:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cac14:	e1a00004 	mov	r0, r4
  3cac18:	e5943000 	ldr	r3, [r4]
  3cac1c:	e1a0e00f 	mov	lr, pc
  3cac20:	e593f01c 	ldr	pc, [r3, #28]
  3cac24:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cac28:	e5943000 	ldr	r3, [r4]
  3cac2c:	e1a00004 	mov	r0, r4
  3cac30:	e1a0e00f 	mov	lr, pc
  3cac34:	e593f008 	ldr	pc, [r3, #8]
  3cac38:	eaffffce 	b	3cab78 <_ZN11LevelObject7ReleaseEv+0x70>
  3cac3c:	e59f0020 	ldr	r0, [pc, #32]	; 3cac64 <_ZN11LevelObject7ReleaseEv+0x15c>
  3cac40:	e3a010a6 	mov	r1, #166	; 0xa6
  3cac44:	e59f201c 	ldr	r2, [pc, #28]	; 3cac68 <_ZN11LevelObject7ReleaseEv+0x160>
  3cac48:	e59f301c 	ldr	r3, [pc, #28]	; 3cac6c <_ZN11LevelObject7ReleaseEv+0x164>
  3cac4c:	e08f0000 	add	r0, pc, r0
  3cac50:	e08f2002 	add	r2, pc, r2
  3cac54:	e08f3003 	add	r3, pc, r3
  3cac58:	ebfe99c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cac5c:	e5943024 	ldr	r3, [r4, #36]
  3cac60:	eaffffbe 	b	3cab60 <_ZN11LevelObject7ReleaseEv+0x58>
  3cac64:	0095f148 	.word	0x0095f148
  3cac68:	009641b0 	.word	0x009641b0
  3cac6c:	0095f17c 	.word	0x0095f17c
