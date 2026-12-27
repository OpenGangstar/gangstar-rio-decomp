/* _ZN7Vehicle11updateNitroEi
 * Vehicle::updateNitro(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16636
 * Address: 0x0062de04  Size: 0x28c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16636
 * Status: analysis listing
 */

0062de04 <_ZN7Vehicle11updateNitroEi>:
  62de04:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  62de08:	e59037d0 	ldr	r3, [r0, #2000]
  62de0c:	e59f526c 	ldr	r5, [pc, #620]	; 62e080 <_ZN7Vehicle11updateNitroEi+0x27c>
  62de10:	e24dd074 	sub	sp, sp, #116	; 0x74
  62de14:	e3530000 	cmp	r3, #0	; 0x0
  62de18:	e1a04000 	mov	r4, r0
  62de1c:	e08f5005 	add	r5, pc, r5
  62de20:	e1a07001 	mov	r7, r1
  62de24:	da000008 	ble	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62de28:	e59027dc 	ldr	r2, [r0, #2012]
  62de2c:	e5923000 	ldr	r3, [r2]
  62de30:	e3530000 	cmp	r3, #0	; 0x0
  62de34:	0a000004 	beq	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62de38:	e59f6244 	ldr	r6, [pc, #580]	; 62e084 <_ZN7Vehicle11updateNitroEi+0x280>
  62de3c:	e7951006 	ldr	r1, [r5, r6]
  62de40:	e591c000 	ldr	ip, [r1]
  62de44:	e15c0003 	cmp	ip, r3
  62de48:	0a000001 	beq	62de54 <_ZN7Vehicle11updateNitroEi+0x50>
  62de4c:	e28dd074 	add	sp, sp, #116	; 0x74
  62de50:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  62de54:	e5d034fc 	ldrb	r3, [r0, #1276]
  62de58:	e3530000 	cmp	r3, #0	; 0x0
  62de5c:	0a000027 	beq	62df00 <_ZN7Vehicle11updateNitroEi+0xfc>
  62de60:	e5903500 	ldr	r3, [r0, #1280]
  62de64:	e302c710 	movw	ip, #10000	; 0x2710
  62de68:	e0873003 	add	r3, r7, r3
  62de6c:	e5803500 	str	r3, [r0, #1280]
  62de70:	e153000c 	cmp	r3, ip
  62de74:	ca000048 	bgt	62df9c <_ZN7Vehicle11updateNitroEi+0x198>
  62de78:	e5923000 	ldr	r3, [r2]
  62de7c:	e5912000 	ldr	r2, [r1]
  62de80:	e1520003 	cmp	r2, r3
  62de84:	1afffff0 	bne	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62de88:	e2803e4f 	add	r3, r0, #1264	; 0x4f0
  62de8c:	e3a06000 	mov	r6, #0	; 0x0
  62de90:	e2833008 	add	r3, r3, #8	; 0x8
  62de94:	edd37a00 	flds	s15, [r3]
  62de98:	eef57ac0 	fcmpezs	s15
  62de9c:	eef1fa10 	fmstat
  62dea0:	da00003f 	ble	62dfa4 <_ZN7Vehicle11updateNitroEi+0x1a0>
  62dea4:	ebfb4dbe 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62dea8:	e59434f8 	ldr	r3, [r4, #1272]
  62deac:	e1a01007 	mov	r1, r7
  62deb0:	e3a0204b 	mov	r2, #75	; 0x4b
  62deb4:	ebfb4de7 	bl	501658 <_ZN13CameraManager6addFovEiif>
  62deb8:	e5d437c0 	ldrb	r3, [r4, #1984]
  62debc:	e3530000 	cmp	r3, #0	; 0x0
  62dec0:	12845e79 	addne	r5, r4, #1936	; 0x790
  62dec4:	12855008 	addne	r5, r5, #8	; 0x8
  62dec8:	0a00004e 	beq	62e008 <_ZN7Vehicle11updateNitroEi+0x204>
  62decc:	ebf58b97 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62ded0:	e28d6058 	add	r6, sp, #88	; 0x58
  62ded4:	e1a01004 	mov	r1, r4
  62ded8:	e5943000 	ldr	r3, [r4]
  62dedc:	e1a07000 	mov	r7, r0
  62dee0:	e1a00006 	mov	r0, r6
  62dee4:	e1a0e00f 	mov	lr, pc
  62dee8:	e593f06c 	ldr	pc, [r3, #108]
  62deec:	e1a00007 	mov	r0, r7
  62def0:	e1a01005 	mov	r1, r5
  62def4:	e1a02006 	mov	r2, r6
  62def8:	ebfc5240 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  62defc:	eaffffd2 	b	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62df00:	edd07a26 	flds	s15, [r0, #152]
  62df04:	ed907a3e 	flds	s14, [r0, #248]
  62df08:	eef47ac7 	fcmpes	s15, s14
  62df0c:	eef1fa10 	fmstat
  62df10:	ca000016 	bgt	62df70 <_ZN7Vehicle11updateNitroEi+0x16c>
  62df14:	ebffaa8a 	bl	618944 <_ZN7Vehicle14resetMaxSpeedsEv>
  62df18:	ebfb4da1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62df1c:	ebfb4ff9 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  62df20:	eddf7a53 	flds	s15, [pc, #332]
  62df24:	ee070a10 	fmsr	s14, r0
  62df28:	eeb47a67 	fcmps	s14, s15
  62df2c:	eef1fa10 	fmstat
  62df30:	daffffc5 	ble	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62df34:	e59437d0 	ldr	r3, [r4, #2000]
  62df38:	e3530000 	cmp	r3, #0	; 0x0
  62df3c:	d3a02000 	movle	r2, #0	; 0x0
  62df40:	c59437dc 	ldrgt	r3, [r4, #2012]
  62df44:	c5932000 	ldrgt	r2, [r3]
  62df48:	e7953006 	ldr	r3, [r5, r6]
  62df4c:	e5933000 	ldr	r3, [r3]
  62df50:	e1530002 	cmp	r3, r2
  62df54:	1affffbc 	bne	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62df58:	ebfb4d91 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62df5c:	e1a01007 	mov	r1, r7
  62df60:	e3a02032 	mov	r2, #50	; 0x32
  62df64:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  62df68:	ebfb4dd7 	bl	5016cc <_ZN13CameraManager6subFovEiif>
  62df6c:	eaffffb6 	b	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62df70:	ed9f7a40 	flds	s14, [pc, #256]
  62df74:	ee277a87 	fmuls	s14, s15, s14
  62df78:	edc07a3d 	fsts	s15, [r0, #244]
  62df7c:	ee171a90 	fmrs	r1, s15
  62df80:	eddf7a3d 	flds	s15, [pc, #244]
  62df84:	e3a02001 	mov	r2, #1	; 0x1
  62df88:	eec77a27 	fdivs	s15, s14, s15
  62df8c:	ee173a90 	fmrs	r3, s15
  62df90:	e58035a8 	str	r3, [r0, #1448]
  62df94:	ebfffca0 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  62df98:	eaffffde 	b	62df18 <_ZN7Vehicle11updateNitroEi+0x114>
  62df9c:	ebffff30 	bl	62dc64 <_ZN7Vehicle14clearWithNitroEv>
  62dfa0:	eaffffa9 	b	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62dfa4:	ebfb4d7e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62dfa8:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  62dfac:	e1a01007 	mov	r1, r7
  62dfb0:	e3a02032 	mov	r2, #50	; 0x32
  62dfb4:	ebfb4dc4 	bl	5016cc <_ZN13CameraManager6subFovEiif>
  62dfb8:	e5d437c0 	ldrb	r3, [r4, #1984]
  62dfbc:	e3530000 	cmp	r3, #0	; 0x0
  62dfc0:	0affffa1 	beq	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62dfc4:	ebf58b59 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62dfc8:	e2841e79 	add	r1, r4, #1936	; 0x790
  62dfcc:	e1a02006 	mov	r2, r6
  62dfd0:	e2811008 	add	r1, r1, #8	; 0x8
  62dfd4:	e28d5008 	add	r5, sp, #8	; 0x8
  62dfd8:	e1a07000 	mov	r7, r0
  62dfdc:	ebfc4d38 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  62dfe0:	e59f20a0 	ldr	r2, [pc, #160]	; 62e088 <_ZN7Vehicle11updateNitroEi+0x284>
  62dfe4:	e3a03000 	mov	r3, #0	; 0x0
  62dfe8:	e1a00005 	mov	r0, r5
  62dfec:	e1a01007 	mov	r1, r7
  62dff0:	e5c437c0 	strb	r3, [r4, #1984]
  62dff4:	e08f2002 	add	r2, pc, r2
  62dff8:	eb000469 	bl	62f1a4 <_ZN10VehicleTabD0Ev+0xdd4>
  62dffc:	e1a00005 	mov	r0, r5
  62e000:	eb0ba9fc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  62e004:	eaffff90 	b	62de4c <_ZN7Vehicle11updateNitroEi+0x48>
  62e008:	ebf58b48 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62e00c:	e28da064 	add	sl, sp, #100	; 0x64
  62e010:	e1a01004 	mov	r1, r4
  62e014:	e5943000 	ldr	r3, [r4]
  62e018:	e28d7030 	add	r7, sp, #48	; 0x30
  62e01c:	e2845e79 	add	r5, r4, #1936	; 0x790
  62e020:	e2855008 	add	r5, r5, #8	; 0x8
  62e024:	e1a08000 	mov	r8, r0
  62e028:	e1a0000a 	mov	r0, sl
  62e02c:	e1a0e00f 	mov	lr, pc
  62e030:	e593f06c 	ldr	pc, [r3, #108]
  62e034:	e59f2050 	ldr	r2, [pc, #80]	; 62e08c <_ZN7Vehicle11updateNitroEi+0x288>
  62e038:	e1a0300a 	mov	r3, sl
  62e03c:	e1a01008 	mov	r1, r8
  62e040:	e08f2002 	add	r2, pc, r2
  62e044:	e1a00007 	mov	r0, r7
  62e048:	e58d6004 	str	r6, [sp, #4]
  62e04c:	e3a06001 	mov	r6, #1	; 0x1
  62e050:	e58d6000 	str	r6, [sp]
  62e054:	eb000480 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  62e058:	e1a01007 	mov	r1, r7
  62e05c:	e1a00005 	mov	r0, r5
  62e060:	eb0baa47 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  62e064:	e1a00007 	mov	r0, r7
  62e068:	eb0ba9e2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  62e06c:	e5c467c0 	strb	r6, [r4, #1984]
  62e070:	eaffff95 	b	62decc <_ZN7Vehicle11updateNitroEi+0xc8>
  62e074:	42480000 	.word	0x42480000
  62e078:	45610000 	.word	0x45610000
  62e07c:	447a0000 	.word	0x447a0000
  62e080:	00857688 	.word	0x00857688
  62e084:	00003748 	.word	0x00003748
  62e088:	0072781c 	.word	0x0072781c
  62e08c:	007277e0 	.word	0x007277e0
