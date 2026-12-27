/* _ZN7Vehicle7OnSpawnEv
 * Vehicle::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10819
 * Address: 0x00625dc8  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10819
 * Status: analysis listing
 */

00625dc8 <_ZN7Vehicle7OnSpawnEv>:
  625dc8:	e92d4010 	push	{r4, lr}
  625dcc:	e1a04000 	mov	r4, r0
  625dd0:	e3a01001 	mov	r1, #1	; 0x1
  625dd4:	e5903000 	ldr	r3, [r0]
  625dd8:	e1a0e00f 	mov	lr, pc
  625ddc:	e593f038 	ldr	pc, [r3, #56]
  625de0:	e5943008 	ldr	r3, [r4, #8]
  625de4:	e3a02000 	mov	r2, #0	; 0x0
  625de8:	e1a00004 	mov	r0, r4
  625dec:	e3833002 	orr	r3, r3, #2	; 0x2
  625df0:	e5c425c8 	strb	r2, [r4, #1480]
  625df4:	e5843008 	str	r3, [r4, #8]
  625df8:	ebf695a8 	bl	3cb4a0 <_ZN11LevelObject7OnSpawnEv>
  625dfc:	e5943000 	ldr	r3, [r4]
  625e00:	e1a00004 	mov	r0, r4
  625e04:	e1a0e00f 	mov	lr, pc
  625e08:	e593f0c8 	ldr	pc, [r3, #200]
  625e0c:	e5943024 	ldr	r3, [r4, #36]
  625e10:	e3530000 	cmp	r3, #0	; 0x0
  625e14:	0a000034 	beq	625eec <_ZN7Vehicle7OnSpawnEv+0x124>
  625e18:	e1a00003 	mov	r0, r3
  625e1c:	e3a01001 	mov	r1, #1	; 0x1
  625e20:	e5933000 	ldr	r3, [r3]
  625e24:	e1a0e00f 	mov	lr, pc
  625e28:	e593f054 	ldr	pc, [r3, #84]
  625e2c:	e5943000 	ldr	r3, [r4]
  625e30:	e1a00004 	mov	r0, r4
  625e34:	e1a0e00f 	mov	lr, pc
  625e38:	e593f144 	ldr	pc, [r3, #324]
  625e3c:	e59430e0 	ldr	r3, [r4, #224]
  625e40:	e3530000 	cmp	r3, #0	; 0x0
  625e44:	0a000004 	beq	625e5c <_ZN7Vehicle7OnSpawnEv+0x94>
  625e48:	e1a00003 	mov	r0, r3
  625e4c:	e3a01001 	mov	r1, #1	; 0x1
  625e50:	e5933000 	ldr	r3, [r3]
  625e54:	e1a0e00f 	mov	lr, pc
  625e58:	e593f054 	ldr	pc, [r3, #84]
  625e5c:	e5943008 	ldr	r3, [r4, #8]
  625e60:	e1a00004 	mov	r0, r4
  625e64:	e3a01001 	mov	r1, #1	; 0x1
  625e68:	e3833004 	orr	r3, r3, #4	; 0x4
  625e6c:	e5843008 	str	r3, [r4, #8]
  625e70:	ebfffdf6 	bl	625650 <_ZN7Vehicle5SetUvEb>
  625e74:	e5943130 	ldr	r3, [r4, #304]
  625e78:	e3a01000 	mov	r1, #0	; 0x0
  625e7c:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  625e80:	e1530001 	cmp	r3, r1
  625e84:	e3a00001 	mov	r0, #1	; 0x1
  625e88:	e5841374 	str	r1, [r4, #884]
  625e8c:	e5c411f0 	strb	r1, [r4, #496]
  625e90:	e5c416c0 	strb	r1, [r4, #1728]
  625e94:	e5842370 	str	r2, [r4, #880]
  625e98:	e5c406c1 	strb	r0, [r4, #1729]
  625e9c:	e58426bc 	str	r2, [r4, #1724]
  625ea0:	0a000003 	beq	625eb4 <_ZN7Vehicle7OnSpawnEv+0xec>
  625ea4:	e1a00003 	mov	r0, r3
  625ea8:	e5933000 	ldr	r3, [r3]
  625eac:	e1a0e00f 	mov	lr, pc
  625eb0:	e593f054 	ldr	pc, [r3, #84]
  625eb4:	e1a00004 	mov	r0, r4
  625eb8:	ebf696d7 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  625ebc:	e3500000 	cmp	r0, #0	; 0x0
  625ec0:	1a000005 	bne	625edc <_ZN7Vehicle7OnSpawnEv+0x114>
  625ec4:	e5943000 	ldr	r3, [r4]
  625ec8:	e1a00004 	mov	r0, r4
  625ecc:	e3a01001 	mov	r1, #1	; 0x1
  625ed0:	e3a02000 	mov	r2, #0	; 0x0
  625ed4:	e1a0e00f 	mov	lr, pc
  625ed8:	e593f14c 	ldr	pc, [r3, #332]
  625edc:	e5943518 	ldr	r3, [r4, #1304]
  625ee0:	e3c33002 	bic	r3, r3, #2	; 0x2
  625ee4:	e5843518 	str	r3, [r4, #1304]
  625ee8:	e8bd8010 	pop	{r4, pc}
  625eec:	e59f0020 	ldr	r0, [pc, #32]	; 625f14 <_ZN7Vehicle7OnSpawnEv+0x14c>
  625ef0:	e3a010a6 	mov	r1, #166	; 0xa6
  625ef4:	e59f201c 	ldr	r2, [pc, #28]	; 625f18 <_ZN7Vehicle7OnSpawnEv+0x150>
  625ef8:	e59f301c 	ldr	r3, [pc, #28]	; 625f1c <_ZN7Vehicle7OnSpawnEv+0x154>
  625efc:	e08f0000 	add	r0, pc, r0
  625f00:	e08f2002 	add	r2, pc, r2
  625f04:	e08f3003 	add	r3, pc, r3
  625f08:	ebf52d1c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625f0c:	e5943024 	ldr	r3, [r4, #36]
  625f10:	eaffffc0 	b	625e18 <_ZN7Vehicle7OnSpawnEv+0x50>
  625f14:	00703e98 	.word	0x00703e98
  625f18:	0072fdd0 	.word	0x0072fdd0
  625f1c:	00703ecc 	.word	0x00703ecc
