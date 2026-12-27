/* _ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b
 * Explosion::drawExplosion(int, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17967
 * Address: 0x00442e54  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17967
 * Status: analysis listing
 */

00442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>:
  442e54:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  442e58:	e59f5114 	ldr	r5, [pc, #276]	; 442f74 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x120>
  442e5c:	e1a06001 	mov	r6, r1
  442e60:	e1a04000 	mov	r4, r0
  442e64:	e1a07003 	mov	r7, r3
  442e68:	ebffff11 	bl	442ab4 <_ZN9Explosion13loadExplosionEi>
  442e6c:	e59f3104 	ldr	r3, [pc, #260]	; 442f78 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x124>
  442e70:	e08f5005 	add	r5, pc, r5
  442e74:	e0840084 	add	r0, r4, r4, lsl #1
  442e78:	e3a01001 	mov	r1, #1	; 0x1
  442e7c:	e7952003 	ldr	r2, [r5, r3]
  442e80:	e59f30f4 	ldr	r3, [pc, #244]	; 442f7c <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x128>
  442e84:	e7922104 	ldr	r2, [r2, r4, lsl #2]
  442e88:	e7953003 	ldr	r3, [r5, r3]
  442e8c:	e0802002 	add	r2, r0, r2
  442e90:	e7934102 	ldr	r4, [r3, r2, lsl #2]
  442e94:	e1a00004 	mov	r0, r4
  442e98:	e5943000 	ldr	r3, [r4]
  442e9c:	e1a0e00f 	mov	lr, pc
  442ea0:	e593f054 	ldr	pc, [r3, #84]
  442ea4:	e5943000 	ldr	r3, [r4]
  442ea8:	e1a01006 	mov	r1, r6
  442eac:	e1a00004 	mov	r0, r4
  442eb0:	e1a0e00f 	mov	lr, pc
  442eb4:	e593f0a8 	ldr	pc, [r3, #168]
  442eb8:	e1a00004 	mov	r0, r4
  442ebc:	e3a01001 	mov	r1, #1	; 0x1
  442ec0:	eb09578e 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  442ec4:	e1a00004 	mov	r0, r4
  442ec8:	eb0955ef 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  442ecc:	e5906000 	ldr	r6, [r0]
  442ed0:	e5963008 	ldr	r3, [r6, #8]
  442ed4:	e3530000 	cmp	r3, #0	; 0x0
  442ed8:	0a00001a 	beq	442f48 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0xf4>
  442edc:	e1a00003 	mov	r0, r3
  442ee0:	e5933000 	ldr	r3, [r3]
  442ee4:	e1a0e00f 	mov	lr, pc
  442ee8:	e593f044 	ldr	pc, [r3, #68]
  442eec:	e5906000 	ldr	r6, [r0]
  442ef0:	e3560000 	cmp	r6, #0	; 0x0
  442ef4:	0a00000d 	beq	442f30 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0xdc>
  442ef8:	e1a00006 	mov	r0, r6
  442efc:	e3a01000 	mov	r1, #0	; 0x0
  442f00:	e5963000 	ldr	r3, [r6]
  442f04:	e1a0e00f 	mov	lr, pc
  442f08:	e593f044 	ldr	pc, [r3, #68]
  442f0c:	e5963000 	ldr	r3, [r6]
  442f10:	e1a00006 	mov	r0, r6
  442f14:	e5961010 	ldr	r1, [r6, #16]
  442f18:	e1a0e00f 	mov	lr, pc
  442f1c:	e593f010 	ldr	pc, [r3, #16]
  442f20:	e59f3058 	ldr	r3, [pc, #88]	; 442f80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x12c>
  442f24:	e586400c 	str	r4, [r6, #12]
  442f28:	e7953003 	ldr	r3, [r5, r3]
  442f2c:	e5863008 	str	r3, [r6, #8]
  442f30:	e3570000 	cmp	r7, #0	; 0x0
  442f34:	159f3048 	ldrne	r3, [pc, #72]	; 442f84 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x130>
  442f38:	1ddf7a0c 	fldsne	s15, [pc, #48]
  442f3c:	17953003 	ldrne	r3, [r5, r3]
  442f40:	1dc37a00 	fstsne	s15, [r3]
  442f44:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  442f48:	e59f0038 	ldr	r0, [pc, #56]	; 442f88 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x134>
  442f4c:	e3a010a6 	mov	r1, #166	; 0xa6
  442f50:	e59f2034 	ldr	r2, [pc, #52]	; 442f8c <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x138>
  442f54:	e59f3034 	ldr	r3, [pc, #52]	; 442f90 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x13c>
  442f58:	e08f0000 	add	r0, pc, r0
  442f5c:	e08f2002 	add	r2, pc, r2
  442f60:	e08f3003 	add	r3, pc, r3
  442f64:	ebfcb905 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  442f68:	e5963008 	ldr	r3, [r6, #8]
  442f6c:	eaffffda 	b	442edc <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b+0x88>
  442f70:	447a0000 	.word	0x447a0000
  442f74:	00a42634 	.word	0x00a42634
  442f78:	000013dc 	.word	0x000013dc
  442f7c:	00001d48 	.word	0x00001d48
  442f80:	000035e4 	.word	0x000035e4
  442f84:	00003b3c 	.word	0x00003b3c
  442f88:	008e6e3c 	.word	0x008e6e3c
  442f8c:	008f4084 	.word	0x008f4084
  442f90:	008e6e70 	.word	0x008e6e70
