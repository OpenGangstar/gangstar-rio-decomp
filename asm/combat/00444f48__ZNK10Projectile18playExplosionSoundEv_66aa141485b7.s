/* _ZNK10Projectile18playExplosionSoundEv
 * Projectile::playExplosionSound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9160
 * Address: 0x00444f48  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 9160
 * Status: analysis listing
 */

00444f48 <_ZNK10Projectile18playExplosionSoundEv>:
  444f48:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  444f4c:	e590709c 	ldr	r7, [r0, #156]
  444f50:	e24dd040 	sub	sp, sp, #64	; 0x40
  444f54:	e1a04000 	mov	r4, r0
  444f58:	e517300c 	ldr	r3, [r7, #-12]
  444f5c:	e3530000 	cmp	r3, #0	; 0x0
  444f60:	1a000001 	bne	444f6c <_ZNK10Projectile18playExplosionSoundEv+0x24>
  444f64:	e28dd040 	add	sp, sp, #64	; 0x40
  444f68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  444f6c:	e59f3088 	ldr	r3, [pc, #136]	; 444ffc <_ZNK10Projectile18playExplosionSoundEv+0xb4>
  444f70:	e79f5003 	ldr	r5, [pc, r3]
  444f74:	e5958000 	ldr	r8, [r5]
  444f78:	e3580000 	cmp	r8, #0	; 0x0
  444f7c:	0a000010 	beq	444fc4 <_ZNK10Projectile18playExplosionSoundEv+0x7c>
  444f80:	e28d6034 	add	r6, sp, #52	; 0x34
  444f84:	e1a01004 	mov	r1, r4
  444f88:	e1a00006 	mov	r0, r6
  444f8c:	e28d5008 	add	r5, sp, #8	; 0x8
  444f90:	e5943000 	ldr	r3, [r4]
  444f94:	e1a0e00f 	mov	lr, pc
  444f98:	e593f06c 	ldr	pc, [r3, #108]
  444f9c:	e1a00005 	mov	r0, r5
  444fa0:	e1a01008 	mov	r1, r8
  444fa4:	e1a02007 	mov	r2, r7
  444fa8:	e1a03006 	mov	r3, r6
  444fac:	e3a0c000 	mov	ip, #0	; 0x0
  444fb0:	e58dc000 	str	ip, [sp]
  444fb4:	eb003e08 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  444fb8:	e1a00005 	mov	r0, r5
  444fbc:	eb134e0d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  444fc0:	eaffffe7 	b	444f64 <_ZNK10Projectile18playExplosionSoundEv+0x1c>
  444fc4:	eb132dc3 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  444fc8:	e59f1030 	ldr	r1, [pc, #48]	; 445000 <_ZNK10Projectile18playExplosionSoundEv+0xb8>
  444fcc:	e30021df 	movw	r2, #479	; 0x1df
  444fd0:	e3a03001 	mov	r3, #1	; 0x1
  444fd4:	e08f1001 	add	r1, pc, r1
  444fd8:	e1a06000 	mov	r6, r0
  444fdc:	e3a00f56 	mov	r0, #344	; 0x158
  444fe0:	ebfd1cb1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  444fe4:	e1a01006 	mov	r1, r6
  444fe8:	e1a08000 	mov	r8, r0
  444fec:	eb03ed87 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  444ff0:	e5858000 	str	r8, [r5]
  444ff4:	e594709c 	ldr	r7, [r4, #156]
  444ff8:	eaffffe0 	b	444f80 <_ZNK10Projectile18playExplosionSoundEv+0x38>
  444ffc:	00a42008 	.word	0x00a42008
  445000:	008e4f64 	.word	0x008e4f64
