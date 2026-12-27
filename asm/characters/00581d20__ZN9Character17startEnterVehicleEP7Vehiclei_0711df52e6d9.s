/* _ZN9Character17startEnterVehicleEP7Vehiclei
 * Character::startEnterVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 958
 * Address: 0x00581d20  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 958
 * Status: analysis listing
 */

00581d20 <_ZN9Character17startEnterVehicleEP7Vehiclei>:
  581d20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  581d24:	e1a05001 	mov	r5, r1
  581d28:	e24dd008 	sub	sp, sp, #8	; 0x8
  581d2c:	e1a06002 	mov	r6, r2
  581d30:	e1a04000 	mov	r4, r0
  581d34:	ebfff94f 	bl	580278 <_ZN9Character13stopSprintingEv>
  581d38:	e1a00005 	mov	r0, r5
  581d3c:	eb029989 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  581d40:	e1a00004 	mov	r0, r4
  581d44:	e3a01000 	mov	r1, #0	; 0x0
  581d48:	ebffb751 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  581d4c:	e3560000 	cmp	r6, #0	; 0x0
  581d50:	ba000002 	blt	581d60 <_ZN9Character17startEnterVehicleEP7Vehiclei+0x40>
  581d54:	e59537d4 	ldr	r3, [r5, #2004]
  581d58:	e1560003 	cmp	r6, r3
  581d5c:	ba000018 	blt	581dc4 <_ZN9Character17startEnterVehicleEP7Vehiclei+0xa4>
  581d60:	e3e03000 	mvn	r3, #0	; 0x0
  581d64:	e5843708 	str	r3, [r4, #1800]
  581d68:	e59f3100 	ldr	r3, [pc, #256]	; 581e70 <_ZN9Character17startEnterVehicleEP7Vehiclei+0x150>
  581d6c:	e79f7003 	ldr	r7, [pc, r3]
  581d70:	e5970000 	ldr	r0, [r7]
  581d74:	e3500000 	cmp	r0, #0	; 0x0
  581d78:	0a00002e 	beq	581e38 <_ZN9Character17startEnterVehicleEP7Vehiclei+0x118>
  581d7c:	e1a02005 	mov	r2, r5
  581d80:	e1a01004 	mov	r1, r4
  581d84:	eb018f2a 	bl	5e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  581d88:	e1a01006 	mov	r1, r6
  581d8c:	e1a00005 	mov	r0, r5
  581d90:	eb029c9e 	bl	629010 <_ZNK7Vehicle17getEnterAnimationEi>
  581d94:	e1a07000 	mov	r7, r0
  581d98:	e1a00004 	mov	r0, r4
  581d9c:	e1a01007 	mov	r1, r7
  581da0:	ebffd4e1 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  581da4:	e3500000 	cmp	r0, #0	; 0x0
  581da8:	1a00000a 	bne	581dd8 <_ZN9Character17startEnterVehicleEP7Vehiclei+0xb8>
  581dac:	e3a03001 	mov	r3, #1	; 0x1
  581db0:	e1a00004 	mov	r0, r4
  581db4:	e5c4361f 	strb	r3, [r4, #1567]
  581db8:	e28dd008 	add	sp, sp, #8	; 0x8
  581dbc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  581dc0:	eaff9243 	b	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  581dc4:	e59537e8 	ldr	r3, [r5, #2024]
  581dc8:	e3a0202c 	mov	r2, #44	; 0x2c
  581dcc:	e0233692 	mla	r3, r2, r6, r3
  581dd0:	e5933014 	ldr	r3, [r3, #20]
  581dd4:	eaffffe2 	b	581d64 <_ZN9Character17startEnterVehicleEP7Vehiclei+0x44>
  581dd8:	e1a00005 	mov	r0, r5
  581ddc:	eb029d3a 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  581de0:	e3500000 	cmp	r0, #0	; 0x0
  581de4:	1afffff0 	bne	581dac <_ZN9Character17startEnterVehicleEP7Vehiclei+0x8c>
  581de8:	e1a01006 	mov	r1, r6
  581dec:	e1a00005 	mov	r0, r5
  581df0:	eb02a3c6 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  581df4:	e2501000 	subs	r1, r0, #0	; 0x0
  581df8:	0a000001 	beq	581e04 <_ZN9Character17startEnterVehicleEP7Vehiclei+0xe4>
  581dfc:	e1a00004 	mov	r0, r4
  581e00:	ebffc659 	bl	57376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>
  581e04:	e59530ec 	ldr	r3, [r5, #236]
  581e08:	e1a02007 	mov	r2, r7
  581e0c:	e1a00004 	mov	r0, r4
  581e10:	e3a010b8 	mov	r1, #184	; 0xb8
  581e14:	eddf7a14 	flds	s15, [pc, #80]
  581e18:	edcd7a00 	fsts	s15, [sp]
  581e1c:	ebffd502 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  581e20:	e1a00004 	mov	r0, r4
  581e24:	e3a010b8 	mov	r1, #184	; 0xb8
  581e28:	e3a02000 	mov	r2, #0	; 0x0
  581e2c:	e28dd008 	add	sp, sp, #8	; 0x8
  581e30:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  581e34:	eaff9221 	b	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  581e38:	e59f1034 	ldr	r1, [pc, #52]	; 581e74 <_ZN9Character17startEnterVehicleEP7Vehiclei+0x154>
  581e3c:	e3a020c0 	mov	r2, #192	; 0xc0
  581e40:	e3a03001 	mov	r3, #1	; 0x1
  581e44:	e3a0004c 	mov	r0, #76	; 0x4c
  581e48:	e08f1001 	add	r1, pc, r1
  581e4c:	ebf82916 	bl	38c2ac <_Z11CustomAllocjPKcii>
  581e50:	e1a08000 	mov	r8, r0
  581e54:	eb018e97 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  581e58:	e1a00008 	mov	r0, r8
  581e5c:	e5878000 	str	r8, [r7]
  581e60:	eb018ee5 	bl	5e59fc <_ZN16AnimationManager4initEv>
  581e64:	e5970000 	ldr	r0, [r7]
  581e68:	eaffffc3 	b	581d7c <_ZN9Character17startEnterVehicleEP7Vehiclei+0x5c>
  581e6c:	42fa0000 	.word	0x42fa0000
  581e70:	00907d70 	.word	0x00907d70
  581e74:	007b4bb0 	.word	0x007b4bb0
