/* _ZN9Character21startPushOutOfVehicleEP7Vehiclei
 * Character::startPushOutOfVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3118
 * Address: 0x00583084  Size: 0x220
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3118
 * Status: analysis listing
 */

00583084 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei>:
  583084:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  583088:	e5903708 	ldr	r3, [r0, #1800]
  58308c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  583090:	e1a04000 	mov	r4, r0
  583094:	e3530000 	cmp	r3, #0	; 0x0
  583098:	e1a06001 	mov	r6, r1
  58309c:	ba00004b 	blt	5831d0 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x14c>
  5830a0:	e59127d0 	ldr	r2, [r1, #2000]
  5830a4:	e1530002 	cmp	r3, r2
  5830a8:	aa000048 	bge	5831d0 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x14c>
  5830ac:	e0833103 	add	r3, r3, r3, lsl #2
  5830b0:	e59107dc 	ldr	r0, [r1, #2012]
  5830b4:	e0803103 	add	r3, r0, r3, lsl #2
  5830b8:	e5937008 	ldr	r7, [r3, #8]
  5830bc:	e3570000 	cmp	r7, #0	; 0x0
  5830c0:	ba000043 	blt	5831d4 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x150>
  5830c4:	e59117d4 	ldr	r1, [r1, #2004]
  5830c8:	e1570001 	cmp	r7, r1
  5830cc:	aa000040 	bge	5831d4 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x150>
  5830d0:	e59637e8 	ldr	r3, [r6, #2024]
  5830d4:	e3a0102c 	mov	r1, #44	; 0x2c
  5830d8:	e0233791 	mla	r3, r1, r7, r3
  5830dc:	e5933018 	ldr	r3, [r3, #24]
  5830e0:	e3530000 	cmp	r3, #0	; 0x0
  5830e4:	ba00003a 	blt	5831d4 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x150>
  5830e8:	e1520003 	cmp	r2, r3
  5830ec:	da000038 	ble	5831d4 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x150>
  5830f0:	e0833103 	add	r3, r3, r3, lsl #2
  5830f4:	e0800103 	add	r0, r0, r3, lsl #2
  5830f8:	e5908008 	ldr	r8, [r0, #8]
  5830fc:	e1a00006 	mov	r0, r6
  583100:	e1a01008 	mov	r1, r8
  583104:	eb028640 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  583108:	e3500000 	cmp	r0, #0	; 0x0
  58310c:	0a000036 	beq	5831ec <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x168>
  583110:	e1a01008 	mov	r1, r8
  583114:	e1a00006 	mov	r0, r6
  583118:	eb027332 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  58311c:	e1a01008 	mov	r1, r8
  583120:	e3a02000 	mov	r2, #0	; 0x0
  583124:	e3a0a101 	mov	sl, #1073741824	; 0x40000000
  583128:	e3a0b000 	mov	fp, #0	; 0x0
  58312c:	e1a05000 	mov	r5, r0
  583130:	eb004104 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  583134:	e30038b8 	movw	r3, #2232	; 0x8b8
  583138:	e1a00005 	mov	r0, r5
  58313c:	e18580d3 	ldrd	r8, [r5, r3]
  583140:	e188800a 	orr	r8, r8, sl
  583144:	e189900b 	orr	r9, r9, fp
  583148:	e18580f3 	strd	r8, [r5, r3]
  58314c:	ebff9eec 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  583150:	e3500000 	cmp	r0, #0	; 0x0
  583154:	0a000041 	beq	583260 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x1dc>
  583158:	e30038b8 	movw	r3, #2232	; 0x8b8
  58315c:	e3a00402 	mov	r0, #33554432	; 0x2000000
  583160:	e3a01000 	mov	r1, #0	; 0x0
  583164:	e18580d3 	ldrd	r8, [r5, r3]
  583168:	e188a000 	orr	sl, r8, r0
  58316c:	e3e08c01 	mvn	r8, #256	; 0x100
  583170:	e00a0008 	and	r0, sl, r8
  583174:	e3a0a502 	mov	sl, #8388608	; 0x800000
  583178:	e000800a 	and	r8, r0, sl
  58317c:	e189b001 	orr	fp, r9, r1
  583180:	e3580502 	cmp	r8, #8388608	; 0x800000
  583184:	e3e09001 	mvn	r9, #1	; 0x1
  583188:	e00b1009 	and	r1, fp, r9
  58318c:	e3a0b000 	mov	fp, #0	; 0x0
  583190:	e18500f3 	strd	r0, [r5, r3]
  583194:	e001900b 	and	r9, r1, fp
  583198:	0a000028 	beq	583240 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x1bc>
  58319c:	e1a01007 	mov	r1, r7
  5831a0:	e1a00006 	mov	r0, r6
  5831a4:	eb0297e9 	bl	629150 <_ZNK7Vehicle19getPushOutAnimationEi>
  5831a8:	e1a07000 	mov	r7, r0
  5831ac:	e1a00004 	mov	r0, r4
  5831b0:	e1a01007 	mov	r1, r7
  5831b4:	ebffcfdc 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  5831b8:	e3500000 	cmp	r0, #0	; 0x0
  5831bc:	1a00000e 	bne	5831fc <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x178>
  5831c0:	e1a00004 	mov	r0, r4
  5831c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5831c8:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5831cc:	eaff8d40 	b	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  5831d0:	e3e07000 	mvn	r7, #0	; 0x0
  5831d4:	e3e08000 	mvn	r8, #0	; 0x0
  5831d8:	e1a00006 	mov	r0, r6
  5831dc:	e1a01008 	mov	r1, r8
  5831e0:	eb028609 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  5831e4:	e3500000 	cmp	r0, #0	; 0x0
  5831e8:	1affffc8 	bne	583110 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x8c>
  5831ec:	e1a00006 	mov	r0, r6
  5831f0:	e1a01008 	mov	r1, r8
  5831f4:	eb02868f 	bl	624c38 <_ZN7Vehicle8openDoorEi>
  5831f8:	eaffffc4 	b	583110 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x8c>
  5831fc:	e1a00006 	mov	r0, r6
  583200:	eb029831 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  583204:	e2505000 	subs	r5, r0, #0	; 0x0
  583208:	1affffec 	bne	5831c0 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x13c>
  58320c:	e1a02007 	mov	r2, r7
  583210:	e1a00004 	mov	r0, r4
  583214:	e3a010ce 	mov	r1, #206	; 0xce
  583218:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  58321c:	eddf7a1e 	flds	s15, [pc, #120]
  583220:	edcd7a00 	fsts	s15, [sp]
  583224:	ebffd000 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  583228:	e1a00004 	mov	r0, r4
  58322c:	e1a02005 	mov	r2, r5
  583230:	e3a010ce 	mov	r1, #206	; 0xce
  583234:	e28dd00c 	add	sp, sp, #12	; 0xc
  583238:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  58323c:	eaff8d1f 	b	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  583240:	e3590000 	cmp	r9, #0	; 0x0
  583244:	1affffd4 	bne	58319c <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x118>
  583248:	e3e0a502 	mvn	sl, #8388608	; 0x800000
  58324c:	e3e0b000 	mvn	fp, #0	; 0x0
  583250:	e000800a 	and	r8, r0, sl
  583254:	e001900b 	and	r9, r1, fp
  583258:	e18580f3 	strd	r8, [r5, r3]
  58325c:	eaffffce 	b	58319c <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x118>
  583260:	e1a00005 	mov	r0, r5
  583264:	e1a01004 	mov	r1, r4
  583268:	e3a02001 	mov	r2, #1	; 0x1
  58326c:	ebffe1bd 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  583270:	e5854960 	str	r4, [r5, #2400]
  583274:	e1a00004 	mov	r0, r4
  583278:	ebff9ea1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  58327c:	e3500000 	cmp	r0, #0	; 0x0
  583280:	0affffb4 	beq	583158 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0xd4>
  583284:	e59f3014 	ldr	r3, [pc, #20]	; 5832a0 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0x21c>
  583288:	e1a01005 	mov	r1, r5
  58328c:	e79f3003 	ldr	r3, [pc, r3]
  583290:	e5930000 	ldr	r0, [r3]
  583294:	ebfcb934 	bl	4b176c <_ZN6Player11onHijackingEP9Character>
  583298:	eaffffae 	b	583158 <_ZN9Character21startPushOutOfVehicleEP7Vehiclei+0xd4>
  58329c:	42fa0000 	.word	0x42fa0000
  5832a0:	00905960 	.word	0x00905960
