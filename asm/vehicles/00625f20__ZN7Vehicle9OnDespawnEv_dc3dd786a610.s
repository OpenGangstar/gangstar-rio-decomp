/* _ZN7Vehicle9OnDespawnEv
 * Vehicle::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3922
 * Address: 0x00625f20  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 3922
 * Status: analysis listing
 */

00625f20 <_ZN7Vehicle9OnDespawnEv>:
  625f20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  625f24:	e1a04000 	mov	r4, r0
  625f28:	ebf69587 	bl	3cb54c <_ZN11LevelObject9OnDespawnEv>
  625f2c:	e30e3c78 	movw	r3, #60536	; 0xec78
  625f30:	e1a00004 	mov	r0, r4
  625f34:	e5942008 	ldr	r2, [r4, #8]
  625f38:	e34f3fff 	movt	r3, #65535	; 0xffff
  625f3c:	e58436b8 	str	r3, [r4, #1720]
  625f40:	e3c23a01 	bic	r3, r2, #4096	; 0x1000
  625f44:	e5843008 	str	r3, [r4, #8]
  625f48:	eb00037f 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  625f4c:	e3a01000 	mov	r1, #0	; 0x0
  625f50:	e1a00004 	mov	r0, r4
  625f54:	eb000e1f 	bl	6297d8 <_ZN7Vehicle6repairEb>
  625f58:	e1a00004 	mov	r0, r4
  625f5c:	e5943000 	ldr	r3, [r4]
  625f60:	e1a0e00f 	mov	lr, pc
  625f64:	e593f0c4 	ldr	pc, [r3, #196]
  625f68:	e1a00004 	mov	r0, r4
  625f6c:	e5943000 	ldr	r3, [r4]
  625f70:	e1a0e00f 	mov	lr, pc
  625f74:	e593f0cc 	ldr	pc, [r3, #204]
  625f78:	e5943000 	ldr	r3, [r4]
  625f7c:	e1a00004 	mov	r0, r4
  625f80:	e3a01001 	mov	r1, #1	; 0x1
  625f84:	e1a0e00f 	mov	lr, pc
  625f88:	e593f180 	ldr	pc, [r3, #384]
  625f8c:	e59427d0 	ldr	r2, [r4, #2000]
  625f90:	e3520000 	cmp	r2, #0	; 0x0
  625f94:	da000029 	ble	626040 <_ZN7Vehicle9OnDespawnEv+0x120>
  625f98:	e59437dc 	ldr	r3, [r4, #2012]
  625f9c:	e5931000 	ldr	r1, [r3]
  625fa0:	e3510000 	cmp	r1, #0	; 0x0
  625fa4:	0a000013 	beq	625ff8 <_ZN7Vehicle9OnDespawnEv+0xd8>
  625fa8:	e5913008 	ldr	r3, [r1, #8]
  625fac:	e3833080 	orr	r3, r3, #128	; 0x80
  625fb0:	e5813008 	str	r3, [r1, #8]
  625fb4:	e59437d0 	ldr	r3, [r4, #2000]
  625fb8:	e3a01000 	mov	r1, #0	; 0x0
  625fbc:	e3530000 	cmp	r3, #0	; 0x0
  625fc0:	d3a00000 	movle	r0, #0	; 0x0
  625fc4:	c59437dc 	ldrgt	r3, [r4, #2012]
  625fc8:	c5930000 	ldrgt	r0, [r3]
  625fcc:	ebfd3617 	bl	573830 <_ZN9Character15reparentToWorldEb>
  625fd0:	e59437d0 	ldr	r3, [r4, #2000]
  625fd4:	e3530000 	cmp	r3, #0	; 0x0
  625fd8:	d3a00000 	movle	r0, #0	; 0x0
  625fdc:	c59437dc 	ldrgt	r3, [r4, #2012]
  625fe0:	c5930000 	ldrgt	r0, [r3]
  625fe4:	ebf637f6 	bl	3b3fc4 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>
  625fe8:	e59427d0 	ldr	r2, [r4, #2000]
  625fec:	e3520000 	cmp	r2, #0	; 0x0
  625ff0:	da000012 	ble	626040 <_ZN7Vehicle9OnDespawnEv+0x120>
  625ff4:	e59437dc 	ldr	r3, [r4, #2012]
  625ff8:	e3a05000 	mov	r5, #0	; 0x0
  625ffc:	e1a06005 	mov	r6, r5
  626000:	e1a07005 	mov	r7, r5
  626004:	ea000000 	b	62600c <_ZN7Vehicle9OnDespawnEv+0xec>
  626008:	e59437dc 	ldr	r3, [r4, #2012]
  62600c:	e7933005 	ldr	r3, [r3, r5]
  626010:	e2866001 	add	r6, r6, #1	; 0x1
  626014:	e2530000 	subs	r0, r3, #0	; 0x0
  626018:	0a000005 	beq	626034 <_ZN7Vehicle9OnDespawnEv+0x114>
  62601c:	e5933000 	ldr	r3, [r3]
  626020:	e1a0e00f 	mov	lr, pc
  626024:	e593f1d8 	ldr	pc, [r3, #472]
  626028:	e59437dc 	ldr	r3, [r4, #2012]
  62602c:	e7837005 	str	r7, [r3, r5]
  626030:	e59427d0 	ldr	r2, [r4, #2000]
  626034:	e1560002 	cmp	r6, r2
  626038:	e2855014 	add	r5, r5, #20	; 0x14
  62603c:	bafffff1 	blt	626008 <_ZN7Vehicle9OnDespawnEv+0xe8>
  626040:	e3a01000 	mov	r1, #0	; 0x0
  626044:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  626048:	e5943000 	ldr	r3, [r4]
  62604c:	e1a00004 	mov	r0, r4
  626050:	e1a0e00f 	mov	lr, pc
  626054:	e593f14c 	ldr	pc, [r3, #332]
  626058:	e1a00004 	mov	r0, r4
  62605c:	ebf69654 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  626060:	e3500000 	cmp	r0, #0	; 0x0
  626064:	1a000008 	bne	62608c <_ZN7Vehicle9OnDespawnEv+0x16c>
  626068:	e5943024 	ldr	r3, [r4, #36]
  62606c:	e3530000 	cmp	r3, #0	; 0x0
  626070:	0a00000a 	beq	6260a0 <_ZN7Vehicle9OnDespawnEv+0x180>
  626074:	e1a00003 	mov	r0, r3
  626078:	e3a01000 	mov	r1, #0	; 0x0
  62607c:	e5933000 	ldr	r3, [r3]
  626080:	e1a0e00f 	mov	lr, pc
  626084:	e593f054 	ldr	pc, [r3, #84]
  626088:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62608c:	e1a00004 	mov	r0, r4
  626090:	e5943000 	ldr	r3, [r4]
  626094:	e1a0e00f 	mov	lr, pc
  626098:	e593f008 	ldr	pc, [r3, #8]
  62609c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  6260a0:	e59f0020 	ldr	r0, [pc, #32]	; 6260c8 <_ZN7Vehicle9OnDespawnEv+0x1a8>
  6260a4:	e3a010a6 	mov	r1, #166	; 0xa6
  6260a8:	e59f201c 	ldr	r2, [pc, #28]	; 6260cc <_ZN7Vehicle9OnDespawnEv+0x1ac>
  6260ac:	e59f301c 	ldr	r3, [pc, #28]	; 6260d0 <_ZN7Vehicle9OnDespawnEv+0x1b0>
  6260b0:	e08f0000 	add	r0, pc, r0
  6260b4:	e08f2002 	add	r2, pc, r2
  6260b8:	e08f3003 	add	r3, pc, r3
  6260bc:	ebf52caf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  6260c0:	e5943024 	ldr	r3, [r4, #36]
  6260c4:	eaffffea 	b	626074 <_ZN7Vehicle9OnDespawnEv+0x154>
  6260c8:	00703ce4 	.word	0x00703ce4
  6260cc:	0072fc1c 	.word	0x0072fc1c
  6260d0:	00703d18 	.word	0x00703d18
