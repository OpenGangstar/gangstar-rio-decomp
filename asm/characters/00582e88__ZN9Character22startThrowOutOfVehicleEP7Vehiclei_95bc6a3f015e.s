/* _ZN9Character22startThrowOutOfVehicleEP7Vehiclei
 * Character::startThrowOutOfVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 127
 * Address: 0x00582e88  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 127
 * Status: analysis listing
 */

00582e88 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei>:
  582e88:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  582e8c:	e1a05000 	mov	r5, r0
  582e90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  582e94:	e1a00001 	mov	r0, r1
  582e98:	e1a04001 	mov	r4, r1
  582e9c:	e1a06002 	mov	r6, r2
  582ea0:	eb029530 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  582ea4:	e59f31a4 	ldr	r3, [pc, #420]	; 583050 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x1c8>
  582ea8:	e79f7003 	ldr	r7, [pc, r3]
  582eac:	e5970000 	ldr	r0, [r7]
  582eb0:	e3500000 	cmp	r0, #0	; 0x0
  582eb4:	0a000057 	beq	583018 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x190>
  582eb8:	e1a02004 	mov	r2, r4
  582ebc:	e1a01005 	mov	r1, r5
  582ec0:	eb018adb 	bl	5e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  582ec4:	e1a01006 	mov	r1, r6
  582ec8:	e1a00004 	mov	r0, r4
  582ecc:	eb02988f 	bl	629110 <_ZNK7Vehicle20getThrowOutAnimationEi>
  582ed0:	e1a07000 	mov	r7, r0
  582ed4:	e1a00005 	mov	r0, r5
  582ed8:	e1a01007 	mov	r1, r7
  582edc:	ebffd092 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  582ee0:	e3500000 	cmp	r0, #0	; 0x0
  582ee4:	1a000033 	bne	582fb8 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x130>
  582ee8:	e1a00005 	mov	r0, r5
  582eec:	ebff8df8 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  582ef0:	e3560000 	cmp	r6, #0	; 0x0
  582ef4:	ba000002 	blt	582f04 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x7c>
  582ef8:	e59437d4 	ldr	r3, [r4, #2004]
  582efc:	e1560003 	cmp	r6, r3
  582f00:	ba000017 	blt	582f64 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0xdc>
  582f04:	e3e01000 	mvn	r1, #0	; 0x0
  582f08:	e1a00004 	mov	r0, r4
  582f0c:	e3a07000 	mov	r7, #0	; 0x0
  582f10:	eb0273b4 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  582f14:	e1a01006 	mov	r1, r6
  582f18:	e3a02000 	mov	r2, #0	; 0x0
  582f1c:	e3a06101 	mov	r6, #1073741824	; 0x40000000
  582f20:	e1a04000 	mov	r4, r0
  582f24:	eb004187 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  582f28:	e30038b8 	movw	r3, #2232	; 0x8b8
  582f2c:	e1a00004 	mov	r0, r4
  582f30:	e18480d3 	ldrd	r8, [r4, r3]
  582f34:	e188a006 	orr	sl, r8, r6
  582f38:	e189b007 	orr	fp, r9, r7
  582f3c:	e3e08c01 	mvn	r8, #256	; 0x100
  582f40:	e3e09000 	mvn	r9, #0	; 0x0
  582f44:	e00a6008 	and	r6, sl, r8
  582f48:	e00b7009 	and	r7, fp, r9
  582f4c:	e18460f3 	strd	r6, [r4, r3]
  582f50:	ebff9f6b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  582f54:	e3500000 	cmp	r0, #0	; 0x0
  582f58:	0a000006 	beq	582f78 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0xf0>
  582f5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  582f60:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  582f64:	e59437e8 	ldr	r3, [r4, #2024]
  582f68:	e3a0202c 	mov	r2, #44	; 0x2c
  582f6c:	e0233692 	mla	r3, r2, r6, r3
  582f70:	e5931014 	ldr	r1, [r3, #20]
  582f74:	eaffffe3 	b	582f08 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x80>
  582f78:	e1a00004 	mov	r0, r4
  582f7c:	e1a01005 	mov	r1, r5
  582f80:	e3a02001 	mov	r2, #1	; 0x1
  582f84:	ebffe277 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  582f88:	e5845960 	str	r5, [r4, #2400]
  582f8c:	e1a00005 	mov	r0, r5
  582f90:	ebff9f5b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  582f94:	e3500000 	cmp	r0, #0	; 0x0
  582f98:	0affffef 	beq	582f5c <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0xd4>
  582f9c:	e59f30b0 	ldr	r3, [pc, #176]	; 583054 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x1cc>
  582fa0:	e1a01004 	mov	r1, r4
  582fa4:	e79f3003 	ldr	r3, [pc, r3]
  582fa8:	e5930000 	ldr	r0, [r3]
  582fac:	e28dd00c 	add	sp, sp, #12	; 0xc
  582fb0:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  582fb4:	eafcb9ec 	b	4b176c <_ZN6Player11onHijackingEP9Character>
  582fb8:	e1a00004 	mov	r0, r4
  582fbc:	eb0298c2 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  582fc0:	e3500000 	cmp	r0, #0	; 0x0
  582fc4:	1affffc7 	bne	582ee8 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x60>
  582fc8:	e1a01006 	mov	r1, r6
  582fcc:	e1a00004 	mov	r0, r4
  582fd0:	eb029f4e 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  582fd4:	e2501000 	subs	r1, r0, #0	; 0x0
  582fd8:	0a000002 	beq	582fe8 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x160>
  582fdc:	e1a00005 	mov	r0, r5
  582fe0:	e3a02001 	mov	r2, #1	; 0x1
  582fe4:	ebffc18b 	bl	573618 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb>
  582fe8:	e1a02007 	mov	r2, r7
  582fec:	e1a00005 	mov	r0, r5
  582ff0:	e3a010ce 	mov	r1, #206	; 0xce
  582ff4:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  582ff8:	eddf7a13 	flds	s15, [pc, #76]
  582ffc:	edcd7a00 	fsts	s15, [sp]
  583000:	ebffd089 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  583004:	e1a00005 	mov	r0, r5
  583008:	e3a010ce 	mov	r1, #206	; 0xce
  58300c:	e3a02000 	mov	r2, #0	; 0x0
  583010:	ebff8daa 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  583014:	eaffffb5 	b	582ef0 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x68>
  583018:	e59f1038 	ldr	r1, [pc, #56]	; 583058 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x1d0>
  58301c:	e3a020c0 	mov	r2, #192	; 0xc0
  583020:	e3a03001 	mov	r3, #1	; 0x1
  583024:	e3a0004c 	mov	r0, #76	; 0x4c
  583028:	e08f1001 	add	r1, pc, r1
  58302c:	ebf8249e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  583030:	e1a08000 	mov	r8, r0
  583034:	eb018a1f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  583038:	e1a00008 	mov	r0, r8
  58303c:	e5878000 	str	r8, [r7]
  583040:	eb018a6d 	bl	5e59fc <_ZN16AnimationManager4initEv>
  583044:	e5970000 	ldr	r0, [r7]
  583048:	eaffff9a 	b	582eb8 <_ZN9Character22startThrowOutOfVehicleEP7Vehiclei+0x30>
  58304c:	42fa0000 	.word	0x42fa0000
  583050:	00906c34 	.word	0x00906c34
  583054:	00905c48 	.word	0x00905c48
  583058:	007b39d0 	.word	0x007b39d0
