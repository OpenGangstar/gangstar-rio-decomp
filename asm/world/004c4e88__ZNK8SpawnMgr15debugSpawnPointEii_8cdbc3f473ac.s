/* _ZNK8SpawnMgr15debugSpawnPointEii
 * SpawnMgr::debugSpawnPoint(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33756
 * Address: 0x004c4e88  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33756
 * Status: analysis listing
 */

004c4e88 <_ZNK8SpawnMgr15debugSpawnPointEii>:
  4c4e88:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c4e8c:	ed2d8b02 	vstmdb	sp!, {d8}
  4c4e90:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c4e94:	e1a08001 	mov	r8, r1
  4c4e98:	e30e10ac 	movw	r1, #57516	; 0xe0ac
  4c4e9c:	e7903003 	ldr	r3, [r0, r3]
  4c4ea0:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4c4ea4:	e7901001 	ldr	r1, [r0, r1]
  4c4ea8:	e1a05000 	mov	r5, r0
  4c4eac:	e58d2020 	str	r2, [sp, #32]
  4c4eb0:	e0612003 	rsb	r2, r1, r3
  4c4eb4:	e59fb1e8 	ldr	fp, [pc, #488]	; 4c50a4 <_ZNK8SpawnMgr15debugSpawnPointEii+0x21c>
  4c4eb8:	e1b02122 	lsrs	r2, r2, #2
  4c4ebc:	e08fb00b 	add	fp, pc, fp
  4c4ec0:	0a00002d 	beq	4c4f7c <_ZNK8SpawnMgr15debugSpawnPointEii+0xf4>
  4c4ec4:	e59f21dc 	ldr	r2, [pc, #476]	; 4c50a8 <_ZNK8SpawnMgr15debugSpawnPointEii+0x220>
  4c4ec8:	e3a06000 	mov	r6, #0	; 0x0
  4c4ecc:	e1a04006 	mov	r4, r6
  4c4ed0:	e3e09000 	mvn	r9, #0	; 0x0
  4c4ed4:	e28da034 	add	sl, sp, #52	; 0x34
  4c4ed8:	ed9f8a70 	flds	s16, [pc, #448]
  4c4edc:	e58d2010 	str	r2, [sp, #16]
  4c4ee0:	e28d2058 	add	r2, sp, #88	; 0x58
  4c4ee4:	e58d2024 	str	r2, [sp, #36]
  4c4ee8:	e28d204c 	add	r2, sp, #76	; 0x4c
  4c4eec:	e58d200c 	str	r2, [sp, #12]
  4c4ef0:	e28d2040 	add	r2, sp, #64	; 0x40
  4c4ef4:	e58d2014 	str	r2, [sp, #20]
  4c4ef8:	e28d2064 	add	r2, sp, #100	; 0x64
  4c4efc:	e58d2018 	str	r2, [sp, #24]
  4c4f00:	e28d2028 	add	r2, sp, #40	; 0x28
  4c4f04:	e58d201c 	str	r2, [sp, #28]
  4c4f08:	ea000004 	b	4c4f20 <_ZNK8SpawnMgr15debugSpawnPointEii+0x98>
  4c4f0c:	e0612003 	rsb	r2, r1, r3
  4c4f10:	e2844001 	add	r4, r4, #1	; 0x1
  4c4f14:	e1a06004 	mov	r6, r4
  4c4f18:	e1540142 	cmp	r4, r2, asr #2
  4c4f1c:	2a000016 	bcs	4c4f7c <_ZNK8SpawnMgr15debugSpawnPointEii+0xf4>
  4c4f20:	e791c106 	ldr	ip, [r1, r6, lsl #2]
  4c4f24:	e1a06106 	lsl	r6, r6, #2
  4c4f28:	e59c2088 	ldr	r2, [ip, #136]
  4c4f2c:	e1520008 	cmp	r2, r8
  4c4f30:	1afffff5 	bne	4c4f0c <_ZNK8SpawnMgr15debugSpawnPointEii+0x84>
  4c4f34:	e59d3020 	ldr	r3, [sp, #32]
  4c4f38:	e30e20ac 	movw	r2, #57516	; 0xe0ac
  4c4f3c:	e59d0024 	ldr	r0, [sp, #36]
  4c4f40:	e1a07002 	mov	r7, r2
  4c4f44:	e3730001 	cmn	r3, #1	; 0x1
  4c4f48:	0a00000e 	beq	4c4f88 <_ZNK8SpawnMgr15debugSpawnPointEii+0x100>
  4c4f4c:	e1a01003 	mov	r1, r3
  4c4f50:	e59c308c 	ldr	r3, [ip, #140]
  4c4f54:	e1530001 	cmp	r3, r1
  4c4f58:	0a00000a 	beq	4c4f88 <_ZNK8SpawnMgr15debugSpawnPointEii+0x100>
  4c4f5c:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c4f60:	e7951002 	ldr	r1, [r5, r2]
  4c4f64:	e2844001 	add	r4, r4, #1	; 0x1
  4c4f68:	e7953003 	ldr	r3, [r5, r3]
  4c4f6c:	e1a06004 	mov	r6, r4
  4c4f70:	e0612003 	rsb	r2, r1, r3
  4c4f74:	e1540142 	cmp	r4, r2, asr #2
  4c4f78:	3affffe8 	bcc	4c4f20 <_ZNK8SpawnMgr15debugSpawnPointEii+0x98>
  4c4f7c:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4c4f80:	ecbd8b02 	vldmia	sp!, {d8}
  4c4f84:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c4f88:	e7953002 	ldr	r3, [r5, r2]
  4c4f8c:	e5cd9064 	strb	r9, [sp, #100]
  4c4f90:	e5cd9065 	strb	r9, [sp, #101]
  4c4f94:	e5cd9066 	strb	r9, [sp, #102]
  4c4f98:	e5cd9067 	strb	r9, [sp, #103]
  4c4f9c:	e793c006 	ldr	ip, [r3, r6]
  4c4fa0:	e1a0100c 	mov	r1, ip
  4c4fa4:	e59c3000 	ldr	r3, [ip]
  4c4fa8:	e98d1004 	stmib	sp, {r2, ip}
  4c4fac:	e1a0e00f 	mov	lr, pc
  4c4fb0:	e593f06c 	ldr	pc, [r3, #108]
  4c4fb4:	e99d1004 	ldmib	sp, {r2, ip}
  4c4fb8:	e3a03000 	mov	r3, #0	; 0x0
  4c4fbc:	e59d1024 	ldr	r1, [sp, #36]
  4c4fc0:	e7952002 	ldr	r2, [r5, r2]
  4c4fc4:	e1a0000c 	mov	r0, ip
  4c4fc8:	e7922006 	ldr	r2, [r2, r6]
  4c4fcc:	e5922088 	ldr	r2, [r2, #136]
  4c4fd0:	ebfff1a8 	bl	4c1678 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject>
  4c4fd4:	e3a03000 	mov	r3, #0	; 0x0
  4c4fd8:	e1500003 	cmp	r0, r3
  4c4fdc:	15cd3066 	strbne	r3, [sp, #102]
  4c4fe0:	15cd9067 	strbne	r9, [sp, #103]
  4c4fe4:	15cd9064 	strbne	r9, [sp, #100]
  4c4fe8:	15cd3065 	strbne	r3, [sp, #101]
  4c4fec:	e7953007 	ldr	r3, [r5, r7]
  4c4ff0:	e59d000c 	ldr	r0, [sp, #12]
  4c4ff4:	e7933006 	ldr	r3, [r3, r6]
  4c4ff8:	e1a01003 	mov	r1, r3
  4c4ffc:	e5933000 	ldr	r3, [r3]
  4c5000:	e1a0e00f 	mov	lr, pc
  4c5004:	e593f06c 	ldr	pc, [r3, #108]
  4c5008:	e59d2010 	ldr	r2, [sp, #16]
  4c500c:	e59d0014 	ldr	r0, [sp, #20]
  4c5010:	e79b6002 	ldr	r6, [fp, r2]
  4c5014:	e5963000 	ldr	r3, [r6]
  4c5018:	e1a01003 	mov	r1, r3
  4c501c:	e5933000 	ldr	r3, [r3]
  4c5020:	e1a0e00f 	mov	lr, pc
  4c5024:	e593f06c 	ldr	pc, [r3, #108]
  4c5028:	eddd7a12 	flds	s15, [sp, #72]
  4c502c:	ee777a88 	fadds	s15, s15, s16
  4c5030:	e3001000 	movw	r1, #0	; 0x0
  4c5034:	e3a02f5a 	mov	r2, #360	; 0x168
  4c5038:	e59d3018 	ldr	r3, [sp, #24]
  4c503c:	e59d000c 	ldr	r0, [sp, #12]
  4c5040:	e3441248 	movt	r1, #16968	; 0x4248
  4c5044:	edcd7a15 	fsts	s15, [sp, #84]
  4c5048:	ebfbb7bb 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4c504c:	e5963000 	ldr	r3, [r6]
  4c5050:	eddd7a13 	flds	s15, [sp, #76]
  4c5054:	e1a0000a 	mov	r0, sl
  4c5058:	edcd7a0a 	fsts	s15, [sp, #40]
  4c505c:	e1a01003 	mov	r1, r3
  4c5060:	eddd7a14 	flds	s15, [sp, #80]
  4c5064:	edcd7a0b 	fsts	s15, [sp, #44]
  4c5068:	eddd7a15 	flds	s15, [sp, #84]
  4c506c:	edcd7a0c 	fsts	s15, [sp, #48]
  4c5070:	e5933000 	ldr	r3, [r3]
  4c5074:	e1a0e00f 	mov	lr, pc
  4c5078:	e593f06c 	ldr	pc, [r3, #108]
  4c507c:	e1a0100a 	mov	r1, sl
  4c5080:	e59d3064 	ldr	r3, [sp, #100]
  4c5084:	e3a02000 	mov	r2, #0	; 0x0
  4c5088:	e59d001c 	ldr	r0, [sp, #28]
  4c508c:	ebfbb8ae 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  4c5090:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4c5094:	e7951007 	ldr	r1, [r5, r7]
  4c5098:	e7953003 	ldr	r3, [r5, r3]
  4c509c:	eaffff9a 	b	4c4f0c <_ZNK8SpawnMgr15debugSpawnPointEii+0x84>
  4c50a0:	42c80000 	.word	0x42c80000
  4c50a4:	009c05e8 	.word	0x009c05e8
  4c50a8:	00003748 	.word	0x00003748
