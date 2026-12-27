/* _ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character
 * Weapon::stopShootSound(glitch::core::vector3d<float>, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 266
 * Address: 0x00446d14  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 266
 * Status: analysis listing
 */

00446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>:
  446d14:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  446d18:	e5d0314c 	ldrb	r3, [r0, #332]
  446d1c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  446d20:	e1a04000 	mov	r4, r0
  446d24:	e3530000 	cmp	r3, #0	; 0x0
  446d28:	e1a06001 	mov	r6, r1
  446d2c:	e1a05002 	mov	r5, r2
  446d30:	1a000001 	bne	446d3c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x28>
  446d34:	e28dd05c 	add	sp, sp, #92	; 0x5c
  446d38:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  446d3c:	e59f3174 	ldr	r3, [pc, #372]	; 446eb8 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x1a4>
  446d40:	e79f7003 	ldr	r7, [pc, r3]
  446d44:	e597a000 	ldr	sl, [r7]
  446d48:	e35a0000 	cmp	sl, #0	; 0x0
  446d4c:	0a00004c 	beq	446e84 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x170>
  446d50:	e2857ea7 	add	r7, r5, #2672	; 0xa70
  446d54:	e1a0000a 	mov	r0, sl
  446d58:	e2877008 	add	r7, r7, #8	; 0x8
  446d5c:	e1a01007 	mov	r1, r7
  446d60:	eb03ed9e 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  446d64:	e3500000 	cmp	r0, #0	; 0x0
  446d68:	1a000002 	bne	446d78 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x64>
  446d6c:	e3a03001 	mov	r3, #1	; 0x1
  446d70:	e5c43158 	strb	r3, [r4, #344]
  446d74:	eaffffee 	b	446d34 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x20>
  446d78:	e1a00005 	mov	r0, r5
  446d7c:	eb048fe0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  446d80:	e2505000 	subs	r5, r0, #0	; 0x0
  446d84:	0a000017 	beq	446de8 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0xd4>
  446d88:	e5943050 	ldr	r3, [r4, #80]
  446d8c:	e35300f5 	cmp	r3, #245	; 0xf5
  446d90:	0a00002a 	beq	446e40 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x12c>
  446d94:	e594310c 	ldr	r3, [r4, #268]
  446d98:	e513300c 	ldr	r3, [r3, #-12]
  446d9c:	e3530000 	cmp	r3, #0	; 0x0
  446da0:	0a000032 	beq	446e70 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x15c>
  446da4:	ebfd27e1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446da8:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  446dac:	e1a01007 	mov	r1, r7
  446db0:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  446db4:	eb03e9c2 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  446db8:	e28d5030 	add	r5, sp, #48	; 0x30
  446dbc:	ebfd27db 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446dc0:	e594210c 	ldr	r2, [r4, #268]
  446dc4:	e1a03006 	mov	r3, r6
  446dc8:	e3a0c000 	mov	ip, #0	; 0x0
  446dcc:	e58dc000 	str	ip, [sp]
  446dd0:	e1a01000 	mov	r1, r0
  446dd4:	e1a00005 	mov	r0, r5
  446dd8:	eb00367f 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  446ddc:	e1a00005 	mov	r0, r5
  446de0:	eb134684 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  446de4:	eaffffe0 	b	446d6c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x58>
  446de8:	e5943050 	ldr	r3, [r4, #80]
  446dec:	e35300f5 	cmp	r3, #245	; 0xf5
  446df0:	0a000018 	beq	446e58 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x144>
  446df4:	e594311c 	ldr	r3, [r4, #284]
  446df8:	e513300c 	ldr	r3, [r3, #-12]
  446dfc:	e3530000 	cmp	r3, #0	; 0x0
  446e00:	0a00001a 	beq	446e70 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x15c>
  446e04:	ebfd27c9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446e08:	e1a01007 	mov	r1, r7
  446e0c:	e3a02000 	mov	r2, #0	; 0x0
  446e10:	e28d7008 	add	r7, sp, #8	; 0x8
  446e14:	eb03e9aa 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  446e18:	ebfd27c4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446e1c:	e594211c 	ldr	r2, [r4, #284]
  446e20:	e1a03006 	mov	r3, r6
  446e24:	e58d5000 	str	r5, [sp]
  446e28:	e1a01000 	mov	r1, r0
  446e2c:	e1a00007 	mov	r0, r7
  446e30:	eb003669 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  446e34:	e1a00007 	mov	r0, r7
  446e38:	eb13466e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  446e3c:	eaffffca 	b	446d6c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x58>
  446e40:	ebfd27ba 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446e44:	e59f2070 	ldr	r2, [pc, #112]	; 446ebc <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x1a8>
  446e48:	e1a01007 	mov	r1, r7
  446e4c:	e08f2002 	add	r2, pc, r2
  446e50:	eb03eb6a 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  446e54:	eaffffc4 	b	446d6c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x58>
  446e58:	ebfd27b4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446e5c:	e59f205c 	ldr	r2, [pc, #92]	; 446ec0 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x1ac>
  446e60:	e1a01007 	mov	r1, r7
  446e64:	e08f2002 	add	r2, pc, r2
  446e68:	eb03eb64 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  446e6c:	eaffffbe 	b	446d6c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x58>
  446e70:	ebfd27ae 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  446e74:	e1a01007 	mov	r1, r7
  446e78:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  446e7c:	eb03e990 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  446e80:	eaffffb9 	b	446d6c <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x58>
  446e84:	eb132613 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  446e88:	e59f1034 	ldr	r1, [pc, #52]	; 446ec4 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x1b0>
  446e8c:	e30021df 	movw	r2, #479	; 0x1df
  446e90:	e3a03001 	mov	r3, #1	; 0x1
  446e94:	e08f1001 	add	r1, pc, r1
  446e98:	e1a08000 	mov	r8, r0
  446e9c:	e3a00f56 	mov	r0, #344	; 0x158
  446ea0:	ebfd1501 	bl	38c2ac <_Z11CustomAllocjPKcii>
  446ea4:	e1a01008 	mov	r1, r8
  446ea8:	e1a0a000 	mov	sl, r0
  446eac:	eb03e5d7 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  446eb0:	e587a000 	str	sl, [r7]
  446eb4:	eaffffa5 	b	446d50 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character+0x3c>
  446eb8:	00a40238 	.word	0x00a40238
  446ebc:	008fad84 	.word	0x008fad84
  446ec0:	008fad6c 	.word	0x008fad6c
  446ec4:	008e30a4 	.word	0x008e30a4
