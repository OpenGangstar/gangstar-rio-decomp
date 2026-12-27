/* _ZN4Shop4LoadERKN7Structs14CheckpointShopE
 * Shop::Load(Structs::CheckpointShop const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30624
 * Address: 0x0062f9f0  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30624
 * Status: analysis listing
 */

0062f9f0 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE>:
  62f9f0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  62f9f4:	e59f4098 	ldr	r4, [pc, #152]	; 62fa94 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xa4>
  62f9f8:	e1a05000 	mov	r5, r0
  62f9fc:	e1a06001 	mov	r6, r1
  62fa00:	ebf95be9 	bl	4869ac <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  62fa04:	e59f208c 	ldr	r2, [pc, #140]	; 62fa98 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xa8>
  62fa08:	e08f4004 	add	r4, pc, r4
  62fa0c:	e5963070 	ldr	r3, [r6, #112]
  62fa10:	e7948002 	ldr	r8, [r4, r2]
  62fa14:	e5853088 	str	r3, [r5, #136]
  62fa18:	e5983000 	ldr	r3, [r8]
  62fa1c:	e3130001 	tst	r3, #1	; 0x1
  62fa20:	0a00000a 	beq	62fa50 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x60>
  62fa24:	e59f7070 	ldr	r7, [pc, #112]	; 62fa9c <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xac>
  62fa28:	e7943007 	ldr	r3, [r4, r7]
  62fa2c:	e59300c8 	ldr	r0, [r3, #200]
  62fa30:	e3500000 	cmp	r0, #0	; 0x0
  62fa34:	0a000002 	beq	62fa44 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x54>
  62fa38:	e1a01005 	mov	r1, r5
  62fa3c:	e3a02000 	mov	r2, #0	; 0x0
  62fa40:	ebf813cc 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  62fa44:	e5963074 	ldr	r3, [r6, #116]
  62fa48:	e585309c 	str	r3, [r5, #156]
  62fa4c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  62fa50:	e1a00008 	mov	r0, r8
  62fa54:	ebf50517 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62fa58:	e3500000 	cmp	r0, #0	; 0x0
  62fa5c:	0afffff0 	beq	62fa24 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x34>
  62fa60:	e59f7034 	ldr	r7, [pc, #52]	; 62fa9c <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xac>
  62fa64:	e794a007 	ldr	sl, [r4, r7]
  62fa68:	e1a0000a 	mov	r0, sl
  62fa6c:	ebf7c221 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62fa70:	e1a00008 	mov	r0, r8
  62fa74:	ebf505bd 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62fa78:	e59f3020 	ldr	r3, [pc, #32]	; 62faa0 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xb0>
  62fa7c:	e1a0000a 	mov	r0, sl
  62fa80:	e7941003 	ldr	r1, [r4, r3]
  62fa84:	e59f3018 	ldr	r3, [pc, #24]	; 62faa4 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0xb4>
  62fa88:	e7942003 	ldr	r2, [r4, r3]
  62fa8c:	ebf503e3 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62fa90:	eaffffe4 	b	62fa28 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x38>
  62fa94:	00855a9c 	.word	0x00855a9c
  62fa98:	00002200 	.word	0x00002200
  62fa9c:	00002558 	.word	0x00002558
  62faa0:	00002714 	.word	0x00002714
  62faa4:	00001838 	.word	0x00001838
