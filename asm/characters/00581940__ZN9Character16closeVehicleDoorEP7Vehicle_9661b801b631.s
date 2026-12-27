/* _ZN9Character16closeVehicleDoorEP7Vehicle
 * Character::closeVehicleDoor(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29756
 * Address: 0x00581940  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29756
 * Status: analysis listing
 */

00581940 <_ZN9Character16closeVehicleDoorEP7Vehicle>:
  581940:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  581944:	e5d0361f 	ldrb	r3, [r0, #1567]
  581948:	e24dd00c 	sub	sp, sp, #12	; 0xc
  58194c:	e1a04000 	mov	r4, r0
  581950:	e3530000 	cmp	r3, #0	; 0x0
  581954:	e1a05001 	mov	r5, r1
  581958:	0a000029 	beq	581a04 <_ZN9Character16closeVehicleDoorEP7Vehicle+0xc4>
  58195c:	e5903708 	ldr	r3, [r0, #1800]
  581960:	e3530000 	cmp	r3, #0	; 0x0
  581964:	ba000002 	blt	581974 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x34>
  581968:	e59127d0 	ldr	r2, [r1, #2000]
  58196c:	e1530002 	cmp	r3, r2
  581970:	ba00001e 	blt	5819f0 <_ZN9Character16closeVehicleDoorEP7Vehicle+0xb0>
  581974:	e3e06000 	mvn	r6, #0	; 0x0
  581978:	e1a00005 	mov	r0, r5
  58197c:	e1a01006 	mov	r1, r6
  581980:	eb028c0e 	bl	6249c0 <_ZNK7Vehicle12isDoorClosedEi>
  581984:	e3500000 	cmp	r0, #0	; 0x0
  581988:	0a000006 	beq	5819a8 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x68>
  58198c:	e5943708 	ldr	r3, [r4, #1800]
  581990:	e3530000 	cmp	r3, #0	; 0x0
  581994:	ba000002 	blt	5819a4 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x64>
  581998:	e59527d0 	ldr	r2, [r5, #2000]
  58199c:	e1530002 	cmp	r3, r2
  5819a0:	ba000048 	blt	581ac8 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x188>
  5819a4:	e3e06000 	mvn	r6, #0	; 0x0
  5819a8:	e1a01006 	mov	r1, r6
  5819ac:	e1a00005 	mov	r0, r5
  5819b0:	eb029db6 	bl	629090 <_ZNK7Vehicle31getCloseDoorFromInsideAnimationEi>
  5819b4:	e1a07000 	mov	r7, r0
  5819b8:	e1a00004 	mov	r0, r4
  5819bc:	e1a01007 	mov	r1, r7
  5819c0:	ebffd5d9 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  5819c4:	e3500000 	cmp	r0, #0	; 0x0
  5819c8:	1a000032 	bne	581a98 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x158>
  5819cc:	e3760001 	cmn	r6, #1	; 0x1
  5819d0:	0a000004 	beq	5819e8 <_ZN9Character16closeVehicleDoorEP7Vehicle+0xa8>
  5819d4:	e1a00005 	mov	r0, r5
  5819d8:	e1a01006 	mov	r1, r6
  5819dc:	eb028c58 	bl	624b44 <_ZN7Vehicle9closeDoorEi>
  5819e0:	e3e03000 	mvn	r3, #0	; 0x0
  5819e4:	e5843704 	str	r3, [r4, #1796]
  5819e8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5819ec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5819f0:	e0833103 	add	r3, r3, r3, lsl #2
  5819f4:	e59127dc 	ldr	r2, [r1, #2012]
  5819f8:	e0823103 	add	r3, r2, r3, lsl #2
  5819fc:	e5936008 	ldr	r6, [r3, #8]
  581a00:	eaffffdc 	b	581978 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x38>
  581a04:	e59f313c 	ldr	r3, [pc, #316]	; 581b48 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x208>
  581a08:	e5906704 	ldr	r6, [r0, #1796]
  581a0c:	e79f7003 	ldr	r7, [pc, r3]
  581a10:	e5970000 	ldr	r0, [r7]
  581a14:	e3500000 	cmp	r0, #0	; 0x0
  581a18:	0a00003b 	beq	581b0c <_ZN9Character16closeVehicleDoorEP7Vehicle+0x1cc>
  581a1c:	e1a02005 	mov	r2, r5
  581a20:	e1a01004 	mov	r1, r4
  581a24:	eb019002 	bl	5e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  581a28:	e1a01006 	mov	r1, r6
  581a2c:	e1a00005 	mov	r0, r5
  581a30:	eb029da6 	bl	6290d0 <_ZNK7Vehicle32getCloseDoorFromOutsideAnimationEi>
  581a34:	e1a07000 	mov	r7, r0
  581a38:	e1a00004 	mov	r0, r4
  581a3c:	e1a01007 	mov	r1, r7
  581a40:	ebffd5b9 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  581a44:	e3500000 	cmp	r0, #0	; 0x0
  581a48:	1a000023 	bne	581adc <_ZN9Character16closeVehicleDoorEP7Vehicle+0x19c>
  581a4c:	e59fc0f8 	ldr	ip, [pc, #248]	; 581b4c <_ZN9Character16closeVehicleDoorEP7Vehicle+0x20c>
  581a50:	e1a00004 	mov	r0, r4
  581a54:	e3a0104f 	mov	r1, #79	; 0x4f
  581a58:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581a5c:	e3a0307d 	mov	r3, #125	; 0x7d
  581a60:	e79fc00c 	ldr	ip, [pc, ip]
  581a64:	e58dc000 	str	ip, [sp]
  581a68:	ebffd707 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  581a6c:	e30038b8 	movw	r3, #2232	; 0x8b8
  581a70:	e3e0a000 	mvn	sl, #0	; 0x0
  581a74:	e3e0b004 	mvn	fp, #4	; 0x4
  581a78:	e1a00004 	mov	r0, r4
  581a7c:	e18480d3 	ldrd	r8, [r4, r3]
  581a80:	e3a01000 	mov	r1, #0	; 0x0
  581a84:	e008800a 	and	r8, r8, sl
  581a88:	e009900b 	and	r9, r9, fp
  581a8c:	e18480f3 	strd	r8, [r4, r3]
  581a90:	ebfff1b7 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  581a94:	eaffffcc 	b	5819cc <_ZN9Character16closeVehicleDoorEP7Vehicle+0x8c>
  581a98:	e1a02007 	mov	r2, r7
  581a9c:	e1a00004 	mov	r0, r4
  581aa0:	e3a010d3 	mov	r1, #211	; 0xd3
  581aa4:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  581aa8:	eddf7a24 	flds	s15, [pc, #144]
  581aac:	edcd7a00 	fsts	s15, [sp]
  581ab0:	ebffd5dd 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  581ab4:	e1a00004 	mov	r0, r4
  581ab8:	e3a010d3 	mov	r1, #211	; 0xd3
  581abc:	e3a02000 	mov	r2, #0	; 0x0
  581ac0:	ebff92fe 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  581ac4:	eaffffc0 	b	5819cc <_ZN9Character16closeVehicleDoorEP7Vehicle+0x8c>
  581ac8:	e0833103 	add	r3, r3, r3, lsl #2
  581acc:	e59527dc 	ldr	r2, [r5, #2012]
  581ad0:	e0823103 	add	r3, r2, r3, lsl #2
  581ad4:	e593600c 	ldr	r6, [r3, #12]
  581ad8:	eaffffb2 	b	5819a8 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x68>
  581adc:	e1a02007 	mov	r2, r7
  581ae0:	e1a00004 	mov	r0, r4
  581ae4:	e3a010d3 	mov	r1, #211	; 0xd3
  581ae8:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  581aec:	eddf7a14 	flds	s15, [pc, #80]
  581af0:	edcd7a00 	fsts	s15, [sp]
  581af4:	ebffd5cc 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  581af8:	e1a00004 	mov	r0, r4
  581afc:	e3a010d3 	mov	r1, #211	; 0xd3
  581b00:	e3a02000 	mov	r2, #0	; 0x0
  581b04:	ebff92ed 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  581b08:	eaffffcf 	b	581a4c <_ZN9Character16closeVehicleDoorEP7Vehicle+0x10c>
  581b0c:	e59f103c 	ldr	r1, [pc, #60]	; 581b50 <_ZN9Character16closeVehicleDoorEP7Vehicle+0x210>
  581b10:	e3a020c0 	mov	r2, #192	; 0xc0
  581b14:	e3a03001 	mov	r3, #1	; 0x1
  581b18:	e3a0004c 	mov	r0, #76	; 0x4c
  581b1c:	e08f1001 	add	r1, pc, r1
  581b20:	ebf829e1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  581b24:	e1a08000 	mov	r8, r0
  581b28:	eb018f62 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  581b2c:	e1a00008 	mov	r0, r8
  581b30:	e5878000 	str	r8, [r7]
  581b34:	eb018fb0 	bl	5e59fc <_ZN16AnimationManager4initEv>
  581b38:	e5970000 	ldr	r0, [r7]
  581b3c:	eaffffb6 	b	581a1c <_ZN9Character16closeVehicleDoorEP7Vehicle+0xdc>
  581b40:	00000000 	.word	0x00000000
  581b44:	42fa0000 	.word	0x42fa0000
  581b48:	009080d0 	.word	0x009080d0
  581b4c:	00905d84 	.word	0x00905d84
  581b50:	007b4edc 	.word	0x007b4edc
