/* _ZN7Vehicle11getFireNodeEb
 * Vehicle::getFireNode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26434
 * Address: 0x0061cb50  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26434
 * Status: analysis listing
 */

0061cb50 <_ZN7Vehicle11getFireNodeEb>:
  61cb50:	e3510000 	cmp	r1, #0	; 0x0
  61cb54:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  61cb58:	e1a05000 	mov	r5, r0
  61cb5c:	e24dd014 	sub	sp, sp, #20	; 0x14
  61cb60:	0a00003a 	beq	61cc50 <_ZN7Vehicle11getFireNodeEb+0x100>
  61cb64:	e5904128 	ldr	r4, [r0, #296]
  61cb68:	e3540000 	cmp	r4, #0	; 0x0
  61cb6c:	0a000002 	beq	61cb7c <_ZN7Vehicle11getFireNodeEb+0x2c>
  61cb70:	e1a00004 	mov	r0, r4
  61cb74:	e28dd014 	add	sp, sp, #20	; 0x14
  61cb78:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61cb7c:	e59031ec 	ldr	r3, [r0, #492]
  61cb80:	e3530000 	cmp	r3, #0	; 0x0
  61cb84:	0afffff9 	beq	61cb70 <_ZN7Vehicle11getFireNodeEb+0x20>
  61cb88:	ebf72316 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61cb8c:	e3a01001 	mov	r1, #1	; 0x1
  61cb90:	e58d1004 	str	r1, [sp, #4]
  61cb94:	e1a02004 	mov	r2, r4
  61cb98:	e59f10e0 	ldr	r1, [pc, #224]	; 61cc80 <_ZN7Vehicle11getFireNodeEb+0x130>
  61cb9c:	e1a03004 	mov	r3, r4
  61cba0:	e58d4000 	str	r4, [sp]
  61cba4:	e79f1001 	ldr	r1, [pc, r1]
  61cba8:	e5911000 	ldr	r1, [r1]
  61cbac:	ebf72616 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  61cbb0:	e3500000 	cmp	r0, #0	; 0x0
  61cbb4:	e5850128 	str	r0, [r5, #296]
  61cbb8:	0affffec 	beq	61cb70 <_ZN7Vehicle11getFireNodeEb+0x20>
  61cbbc:	e1a01004 	mov	r1, r4
  61cbc0:	e5903000 	ldr	r3, [r0]
  61cbc4:	e1a0e00f 	mov	lr, pc
  61cbc8:	e593f054 	ldr	pc, [r3, #84]
  61cbcc:	e5950128 	ldr	r0, [r5, #296]
  61cbd0:	eb01eead 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61cbd4:	e5904000 	ldr	r4, [r0]
  61cbd8:	e1540000 	cmp	r4, r0
  61cbdc:	0a00000f 	beq	61cc20 <_ZN7Vehicle11getFireNodeEb+0xd0>
  61cbe0:	e5943008 	ldr	r3, [r4, #8]
  61cbe4:	e3530000 	cmp	r3, #0	; 0x0
  61cbe8:	0a00001a 	beq	61cc58 <_ZN7Vehicle11getFireNodeEb+0x108>
  61cbec:	e1a00003 	mov	r0, r3
  61cbf0:	e5933000 	ldr	r3, [r3]
  61cbf4:	e1a0e00f 	mov	lr, pc
  61cbf8:	e593f044 	ldr	pc, [r3, #68]
  61cbfc:	e5903000 	ldr	r3, [r0]
  61cc00:	e3530000 	cmp	r3, #0	; 0x0
  61cc04:	e585312c 	str	r3, [r5, #300]
  61cc08:	0a000004 	beq	61cc20 <_ZN7Vehicle11getFireNodeEb+0xd0>
  61cc0c:	e1a00003 	mov	r0, r3
  61cc10:	e3a01000 	mov	r1, #0	; 0x0
  61cc14:	e5933000 	ldr	r3, [r3]
  61cc18:	e1a0e00f 	mov	lr, pc
  61cc1c:	e593f044 	ldr	pc, [r3, #68]
  61cc20:	e59561ec 	ldr	r6, [r5, #492]
  61cc24:	e28d400c 	add	r4, sp, #12	; 0xc
  61cc28:	e5951128 	ldr	r1, [r5, #296]
  61cc2c:	e1a00004 	mov	r0, r4
  61cc30:	e5963000 	ldr	r3, [r6]
  61cc34:	e5937070 	ldr	r7, [r3, #112]
  61cc38:	eb004a36 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  61cc3c:	e1a00006 	mov	r0, r6
  61cc40:	e1a01004 	mov	r1, r4
  61cc44:	e12fff37 	blx	r7
  61cc48:	e1a00004 	mov	r0, r4
  61cc4c:	ebf7601b 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  61cc50:	e5954128 	ldr	r4, [r5, #296]
  61cc54:	eaffffc5 	b	61cb70 <_ZN7Vehicle11getFireNodeEb+0x20>
  61cc58:	e59f0024 	ldr	r0, [pc, #36]	; 61cc84 <_ZN7Vehicle11getFireNodeEb+0x134>
  61cc5c:	e3a010a6 	mov	r1, #166	; 0xa6
  61cc60:	e59f2020 	ldr	r2, [pc, #32]	; 61cc88 <_ZN7Vehicle11getFireNodeEb+0x138>
  61cc64:	e59f3020 	ldr	r3, [pc, #32]	; 61cc8c <_ZN7Vehicle11getFireNodeEb+0x13c>
  61cc68:	e08f0000 	add	r0, pc, r0
  61cc6c:	e08f2002 	add	r2, pc, r2
  61cc70:	e08f3003 	add	r3, pc, r3
  61cc74:	ebf551c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61cc78:	e5943008 	ldr	r3, [r4, #8]
  61cc7c:	eaffffda 	b	61cbec <_ZN7Vehicle11getFireNodeEb+0x9c>
  61cc80:	00868f6c 	.word	0x00868f6c
  61cc84:	0070d12c 	.word	0x0070d12c
  61cc88:	007391bc 	.word	0x007391bc
  61cc8c:	0070d160 	.word	0x0070d160
