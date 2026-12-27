/* _ZN7Jetpack11applyDamageEiiP11LevelObjecti
 * Jetpack::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14439
 * Address: 0x004f0f10  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 14439
 * Status: analysis listing
 */

004f0f10 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti>:
  4f0f10:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f0f14:	e1a04000 	mov	r4, r0
  4f0f18:	e59007d0 	ldr	r0, [r0, #2000]
  4f0f1c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4f0f20:	e3500000 	cmp	r0, #0	; 0x0
  4f0f24:	da00003f 	ble	4f1028 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0x118>
  4f0f28:	e59407dc 	ldr	r0, [r4, #2012]
  4f0f2c:	e590c000 	ldr	ip, [r0]
  4f0f30:	e35c0000 	cmp	ip, #0	; 0x0
  4f0f34:	0a00003b 	beq	4f1028 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0x118>
  4f0f38:	e59de020 	ldr	lr, [sp, #32]
  4f0f3c:	e1a0000c 	mov	r0, ip
  4f0f40:	e59cc000 	ldr	ip, [ip]
  4f0f44:	e58de000 	str	lr, [sp]
  4f0f48:	e1a0e00f 	mov	lr, pc
  4f0f4c:	e59cf0d0 	ldr	pc, [ip, #208]
  4f0f50:	e59437d0 	ldr	r3, [r4, #2000]
  4f0f54:	e3530000 	cmp	r3, #0	; 0x0
  4f0f58:	d3a03000 	movle	r3, #0	; 0x0
  4f0f5c:	c59437dc 	ldrgt	r3, [r4, #2012]
  4f0f60:	c5933000 	ldrgt	r3, [r3]
  4f0f64:	e1a07000 	mov	r7, r0
  4f0f68:	e1a00003 	mov	r0, r3
  4f0f6c:	e5933000 	ldr	r3, [r3]
  4f0f70:	e1a0e00f 	mov	lr, pc
  4f0f74:	e593f094 	ldr	pc, [r3, #148]
  4f0f78:	e3500000 	cmp	r0, #0	; 0x0
  4f0f7c:	da000002 	ble	4f0f8c <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0x7c>
  4f0f80:	e1a00007 	mov	r0, r7
  4f0f84:	e28dd00c 	add	sp, sp, #12	; 0xc
  4f0f88:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f0f8c:	e59437d0 	ldr	r3, [r4, #2000]
  4f0f90:	e3530000 	cmp	r3, #0	; 0x0
  4f0f94:	d3a03000 	movle	r3, #0	; 0x0
  4f0f98:	c59437dc 	ldrgt	r3, [r4, #2012]
  4f0f9c:	c5933000 	ldrgt	r3, [r3]
  4f0fa0:	e1a00003 	mov	r0, r3
  4f0fa4:	e5933000 	ldr	r3, [r3]
  4f0fa8:	e1a0e00f 	mov	lr, pc
  4f0fac:	e593f1e0 	ldr	pc, [r3, #480]
  4f0fb0:	e5940184 	ldr	r0, [r4, #388]
  4f0fb4:	e3a01000 	mov	r1, #0	; 0x0
  4f0fb8:	eb11e525 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f0fbc:	e5943008 	ldr	r3, [r4, #8]
  4f0fc0:	e1a00004 	mov	r0, r4
  4f0fc4:	e3a01001 	mov	r1, #1	; 0x1
  4f0fc8:	e3833a01 	orr	r3, r3, #4096	; 0x1000
  4f0fcc:	e5843008 	str	r3, [r4, #8]
  4f0fd0:	e5943000 	ldr	r3, [r4]
  4f0fd4:	e1a0e00f 	mov	lr, pc
  4f0fd8:	e593f0dc 	ldr	pc, [r3, #220]
  4f0fdc:	e3a03001 	mov	r3, #1	; 0x1
  4f0fe0:	e5c4391c 	strb	r3, [r4, #2332]
  4f0fe4:	e3a03000 	mov	r3, #0	; 0x0
  4f0fe8:	e58435dc 	str	r3, [r4, #1500]
  4f0fec:	ebfa7f4f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f0ff0:	e5945824 	ldr	r5, [r4, #2084]
  4f0ff4:	e1a06000 	mov	r6, r0
  4f0ff8:	ea000000 	b	4f1000 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0xf0>
  4f0ffc:	eb014130 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4f1000:	e594c828 	ldr	ip, [r4, #2088]
  4f1004:	e1a03005 	mov	r3, r5
  4f1008:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4f100c:	e1a01005 	mov	r1, r5
  4f1010:	e15c0003 	cmp	ip, r3
  4f1014:	e1a00006 	mov	r0, r6
  4f1018:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4f101c:	e2855028 	add	r5, r5, #40	; 0x28
  4f1020:	1afffff5 	bne	4f0ffc <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0xec>
  4f1024:	eaffffd5 	b	4f0f80 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0x70>
  4f1028:	e3a07000 	mov	r7, #0	; 0x0
  4f102c:	eaffffd3 	b	4f0f80 <_ZN7Jetpack11applyDamageEiiP11LevelObjecti+0x70>
