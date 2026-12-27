/* _ZN13CarRentalItem3BuyEP6Playerb
 * CarRentalItem::Buy(Player*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33344
 * Address: 0x004b9f98  Size: 0x350
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33344
 * Status: analysis listing
 */

004b9f98 <_ZN13CarRentalItem3BuyEP6Playerb>:
  4b9f98:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b9f9c:	e59f4330 	ldr	r4, [pc, #816]	; 4ba2d4 <_ZN13CarRentalItem3BuyEP6Playerb+0x33c>
  4b9fa0:	e59fc330 	ldr	ip, [pc, #816]	; 4ba2d8 <_ZN13CarRentalItem3BuyEP6Playerb+0x340>
  4b9fa4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b9fa8:	e08f4004 	add	r4, pc, r4
  4b9fac:	e59f7328 	ldr	r7, [pc, #808]	; 4ba2dc <_ZN13CarRentalItem3BuyEP6Playerb+0x344>
  4b9fb0:	e1a06001 	mov	r6, r1
  4b9fb4:	e5911cf8 	ldr	r1, [r1, #3320]
  4b9fb8:	e794c00c 	ldr	ip, [r4, ip]
  4b9fbc:	e3073aec 	movw	r3, #31468	; 0x7aec
  4b9fc0:	e58d2004 	str	r2, [sp, #4]
  4b9fc4:	e1a05000 	mov	r5, r0
  4b9fc8:	e7940007 	ldr	r0, [r4, r7]
  4b9fcc:	e3403001 	movt	r3, #1	; 0x1
  4b9fd0:	e59c2000 	ldr	r2, [ip]
  4b9fd4:	e3510000 	cmp	r1, #0	; 0x0
  4b9fd8:	e5d00000 	ldrb	r0, [r0]
  4b9fdc:	e7928003 	ldr	r8, [r2, r3]
  4b9fe0:	0a000006 	beq	4ba000 <_ZN13CarRentalItem3BuyEP6Playerb+0x68>
  4b9fe4:	e5912050 	ldr	r2, [r1, #80]
  4b9fe8:	e595301c 	ldr	r3, [r5, #28]
  4b9fec:	e1520003 	cmp	r2, r3
  4b9ff0:	0a00004c 	beq	4ba128 <_ZN13CarRentalItem3BuyEP6Playerb+0x190>
  4b9ff4:	e59f32e4 	ldr	r3, [pc, #740]	; 4ba2e0 <_ZN13CarRentalItem3BuyEP6Playerb+0x348>
  4b9ff8:	e7940003 	ldr	r0, [r4, r3]
  4b9ffc:	eb0495fc 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4ba000:	e5983050 	ldr	r3, [r8, #80]
  4ba004:	e5959038 	ldr	r9, [r5, #56]
  4ba008:	e1a01003 	mov	r1, r3
  4ba00c:	e513a00c 	ldr	sl, [r3, #-12]
  4ba010:	e1a00009 	mov	r0, r9
  4ba014:	e519b00c 	ldr	fp, [r9, #-12]
  4ba018:	e15a000b 	cmp	sl, fp
  4ba01c:	31a0200a 	movcc	r2, sl
  4ba020:	21a0200b 	movcs	r2, fp
  4ba024:	ebfadb3a 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4ba028:	e3500000 	cmp	r0, #0	; 0x0
  4ba02c:	1a000024 	bne	4ba0c4 <_ZN13CarRentalItem3BuyEP6Playerb+0x12c>
  4ba030:	e15b000a 	cmp	fp, sl
  4ba034:	1a000022 	bne	4ba0c4 <_ZN13CarRentalItem3BuyEP6Playerb+0x12c>
  4ba038:	e1a00008 	mov	r0, r8
  4ba03c:	ebfcbd52 	bl	3e958c <_ZN15ShopItemManager12GetRentedCarEv>
  4ba040:	e59f329c 	ldr	r3, [pc, #668]	; 4ba2e4 <_ZN13CarRentalItem3BuyEP6Playerb+0x34c>
  4ba044:	e7943003 	ldr	r3, [r4, r3]
  4ba048:	e5d33000 	ldrb	r3, [r3]
  4ba04c:	e3530000 	cmp	r3, #0	; 0x0
  4ba050:	e1a08000 	mov	r8, r0
  4ba054:	0a000046 	beq	4ba174 <_ZN13CarRentalItem3BuyEP6Playerb+0x1dc>
  4ba058:	e595301c 	ldr	r3, [r5, #28]
  4ba05c:	e3a02000 	mov	r2, #0	; 0x0
  4ba060:	e5862cfc 	str	r2, [r6, #3324]
  4ba064:	e5863ce0 	str	r3, [r6, #3296]
  4ba068:	e7943007 	ldr	r3, [r4, r7]
  4ba06c:	e3580000 	cmp	r8, #0	; 0x0
  4ba070:	e3a02000 	mov	r2, #0	; 0x0
  4ba074:	e5c32000 	strb	r2, [r3]
  4ba078:	0a000004 	beq	4ba090 <_ZN13CarRentalItem3BuyEP6Playerb+0xf8>
  4ba07c:	e1a00008 	mov	r0, r8
  4ba080:	e5983000 	ldr	r3, [r8]
  4ba084:	e1a01006 	mov	r1, r6
  4ba088:	e1a0e00f 	mov	lr, pc
  4ba08c:	e593f020 	ldr	pc, [r3, #32]
  4ba090:	e3a04001 	mov	r4, #1	; 0x1
  4ba094:	e1a01006 	mov	r1, r6
  4ba098:	e5c54012 	strb	r4, [r5, #18]
  4ba09c:	e1a00005 	mov	r0, r5
  4ba0a0:	e5953000 	ldr	r3, [r5]
  4ba0a4:	e1a0e00f 	mov	lr, pc
  4ba0a8:	e593f000 	ldr	pc, [r3]
  4ba0ac:	e3500000 	cmp	r0, #0	; 0x0
  4ba0b0:	05c54010 	strbeq	r4, [r5, #16]
  4ba0b4:	13a00000 	movne	r0, #0	; 0x0
  4ba0b8:	01a00004 	moveq	r0, r4
  4ba0bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  4ba0c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ba0c4:	e598304c 	ldr	r3, [r8, #76]
  4ba0c8:	e1a00009 	mov	r0, r9
  4ba0cc:	e1a01003 	mov	r1, r3
  4ba0d0:	e513a00c 	ldr	sl, [r3, #-12]
  4ba0d4:	e15b000a 	cmp	fp, sl
  4ba0d8:	31a0200b 	movcc	r2, fp
  4ba0dc:	21a0200a 	movcs	r2, sl
  4ba0e0:	ebfadb0b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4ba0e4:	e3500000 	cmp	r0, #0	; 0x0
  4ba0e8:	1a000011 	bne	4ba134 <_ZN13CarRentalItem3BuyEP6Playerb+0x19c>
  4ba0ec:	e15b000a 	cmp	fp, sl
  4ba0f0:	1a00000f 	bne	4ba134 <_ZN13CarRentalItem3BuyEP6Playerb+0x19c>
  4ba0f4:	e1a00008 	mov	r0, r8
  4ba0f8:	ebfcbda7 	bl	3e979c <_ZN15ShopItemManager13GetRentedBoatEv>
  4ba0fc:	e59f31e0 	ldr	r3, [pc, #480]	; 4ba2e4 <_ZN13CarRentalItem3BuyEP6Playerb+0x34c>
  4ba100:	e7943003 	ldr	r3, [r4, r3]
  4ba104:	e5d33000 	ldrb	r3, [r3]
  4ba108:	e3530000 	cmp	r3, #0	; 0x0
  4ba10c:	e1a08000 	mov	r8, r0
  4ba110:	0a00004d 	beq	4ba24c <_ZN13CarRentalItem3BuyEP6Playerb+0x2b4>
  4ba114:	e595301c 	ldr	r3, [r5, #28]
  4ba118:	e3a02000 	mov	r2, #0	; 0x0
  4ba11c:	e5862d00 	str	r2, [r6, #3328]
  4ba120:	e5863ce4 	str	r3, [r6, #3300]
  4ba124:	eaffffcf 	b	4ba068 <_ZN13CarRentalItem3BuyEP6Playerb+0xd0>
  4ba128:	e3500000 	cmp	r0, #0	; 0x0
  4ba12c:	0affffd7 	beq	4ba090 <_ZN13CarRentalItem3BuyEP6Playerb+0xf8>
  4ba130:	eaffffaf 	b	4b9ff4 <_ZN13CarRentalItem3BuyEP6Playerb+0x5c>
  4ba134:	e5983048 	ldr	r3, [r8, #72]
  4ba138:	e1a00009 	mov	r0, r9
  4ba13c:	e1a01003 	mov	r1, r3
  4ba140:	e513a00c 	ldr	sl, [r3, #-12]
  4ba144:	e15b000a 	cmp	fp, sl
  4ba148:	31a0200b 	movcc	r2, fp
  4ba14c:	21a0200a 	movcs	r2, sl
  4ba150:	ebfadaef 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4ba154:	e3500000 	cmp	r0, #0	; 0x0
  4ba158:	1a000001 	bne	4ba164 <_ZN13CarRentalItem3BuyEP6Playerb+0x1cc>
  4ba15c:	e15b000a 	cmp	fp, sl
  4ba160:	0a000016 	beq	4ba1c0 <_ZN13CarRentalItem3BuyEP6Playerb+0x228>
  4ba164:	e7943007 	ldr	r3, [r4, r7]
  4ba168:	e3a02000 	mov	r2, #0	; 0x0
  4ba16c:	e5c32000 	strb	r2, [r3]
  4ba170:	eaffffc6 	b	4ba090 <_ZN13CarRentalItem3BuyEP6Playerb+0xf8>
  4ba174:	e1a00006 	mov	r0, r6
  4ba178:	ebffdee5 	bl	4b1d14 <_ZN6Player28initClosestRentCarSpawnPointEv>
  4ba17c:	e2853038 	add	r3, r5, #56	; 0x38
  4ba180:	e595201c 	ldr	r2, [r5, #28]
  4ba184:	e1a01000 	mov	r1, r0
  4ba188:	e1a00006 	mov	r0, r6
  4ba18c:	ebffded6 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4ba190:	e1a0a000 	mov	sl, r0
  4ba194:	e1a00006 	mov	r0, r6
  4ba198:	e1a0100a 	mov	r1, sl
  4ba19c:	ebffdec5 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4ba1a0:	e59d3004 	ldr	r3, [sp, #4]
  4ba1a4:	e3530000 	cmp	r3, #0	; 0x0
  4ba1a8:	1a00003a 	bne	4ba298 <_ZN13CarRentalItem3BuyEP6Playerb+0x300>
  4ba1ac:	e1a0000a 	mov	r0, sl
  4ba1b0:	e59a3000 	ldr	r3, [sl]
  4ba1b4:	e1a0e00f 	mov	lr, pc
  4ba1b8:	e593f0c4 	ldr	pc, [r3, #196]
  4ba1bc:	eaffffa5 	b	4ba058 <_ZN13CarRentalItem3BuyEP6Playerb+0xc0>
  4ba1c0:	e1a00008 	mov	r0, r8
  4ba1c4:	ebfcbdf8 	bl	3e99ac <_ZN15ShopItemManager12GetRentedAirEv>
  4ba1c8:	e59f3114 	ldr	r3, [pc, #276]	; 4ba2e4 <_ZN13CarRentalItem3BuyEP6Playerb+0x34c>
  4ba1cc:	e7943003 	ldr	r3, [r4, r3]
  4ba1d0:	e5d33000 	ldrb	r3, [r3]
  4ba1d4:	e3530000 	cmp	r3, #0	; 0x0
  4ba1d8:	e1a08000 	mov	r8, r0
  4ba1dc:	1a000015 	bne	4ba238 <_ZN13CarRentalItem3BuyEP6Playerb+0x2a0>
  4ba1e0:	e595201c 	ldr	r2, [r5, #28]
  4ba1e4:	e300311d 	movw	r3, #285	; 0x11d
  4ba1e8:	e1520003 	cmp	r2, r3
  4ba1ec:	0a000035 	beq	4ba2c8 <_ZN13CarRentalItem3BuyEP6Playerb+0x330>
  4ba1f0:	e1a00006 	mov	r0, r6
  4ba1f4:	ebffdf08 	bl	4b1e1c <_ZN6Player28initClosestRentAirSpawnPointEv>
  4ba1f8:	e1a01000 	mov	r1, r0
  4ba1fc:	e2853038 	add	r3, r5, #56	; 0x38
  4ba200:	e595201c 	ldr	r2, [r5, #28]
  4ba204:	e1a00006 	mov	r0, r6
  4ba208:	ebffdeb7 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4ba20c:	e1a0a000 	mov	sl, r0
  4ba210:	e1a00006 	mov	r0, r6
  4ba214:	e1a0100a 	mov	r1, sl
  4ba218:	ebffdea6 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4ba21c:	e59d3004 	ldr	r3, [sp, #4]
  4ba220:	e3530000 	cmp	r3, #0	; 0x0
  4ba224:	1a000023 	bne	4ba2b8 <_ZN13CarRentalItem3BuyEP6Playerb+0x320>
  4ba228:	e1a0000a 	mov	r0, sl
  4ba22c:	e59a3000 	ldr	r3, [sl]
  4ba230:	e1a0e00f 	mov	lr, pc
  4ba234:	e593f0c4 	ldr	pc, [r3, #196]
  4ba238:	e595301c 	ldr	r3, [r5, #28]
  4ba23c:	e3a02000 	mov	r2, #0	; 0x0
  4ba240:	e5862d04 	str	r2, [r6, #3332]
  4ba244:	e5863ce8 	str	r3, [r6, #3304]
  4ba248:	eaffff86 	b	4ba068 <_ZN13CarRentalItem3BuyEP6Playerb+0xd0>
  4ba24c:	e1a00006 	mov	r0, r6
  4ba250:	ebffded0 	bl	4b1d98 <_ZN6Player29initClosestRentBoatSpawnPointEv>
  4ba254:	e2853038 	add	r3, r5, #56	; 0x38
  4ba258:	e595201c 	ldr	r2, [r5, #28]
  4ba25c:	e1a01000 	mov	r1, r0
  4ba260:	e1a00006 	mov	r0, r6
  4ba264:	ebffdea0 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4ba268:	e1a0a000 	mov	sl, r0
  4ba26c:	e1a00006 	mov	r0, r6
  4ba270:	e1a0100a 	mov	r1, sl
  4ba274:	ebffde8f 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4ba278:	e59d3004 	ldr	r3, [sp, #4]
  4ba27c:	e3530000 	cmp	r3, #0	; 0x0
  4ba280:	1a000008 	bne	4ba2a8 <_ZN13CarRentalItem3BuyEP6Playerb+0x310>
  4ba284:	e1a0000a 	mov	r0, sl
  4ba288:	e59a3000 	ldr	r3, [sl]
  4ba28c:	e1a0e00f 	mov	lr, pc
  4ba290:	e593f0c4 	ldr	pc, [r3, #196]
  4ba294:	eaffff9e 	b	4ba114 <_ZN13CarRentalItem3BuyEP6Playerb+0x17c>
  4ba298:	e1a0000a 	mov	r0, sl
  4ba29c:	e3a01001 	mov	r1, #1	; 0x1
  4ba2a0:	eb05c095 	bl	62a4fc <_ZN7Vehicle4rentEb>
  4ba2a4:	eaffffc0 	b	4ba1ac <_ZN13CarRentalItem3BuyEP6Playerb+0x214>
  4ba2a8:	e1a0000a 	mov	r0, sl
  4ba2ac:	e3a01001 	mov	r1, #1	; 0x1
  4ba2b0:	eb05c091 	bl	62a4fc <_ZN7Vehicle4rentEb>
  4ba2b4:	eafffff2 	b	4ba284 <_ZN13CarRentalItem3BuyEP6Playerb+0x2ec>
  4ba2b8:	e1a0000a 	mov	r0, sl
  4ba2bc:	e3a01001 	mov	r1, #1	; 0x1
  4ba2c0:	eb05c08d 	bl	62a4fc <_ZN7Vehicle4rentEb>
  4ba2c4:	eaffffd7 	b	4ba228 <_ZN13CarRentalItem3BuyEP6Playerb+0x290>
  4ba2c8:	e1a00006 	mov	r0, r6
  4ba2cc:	ebffde90 	bl	4b1d14 <_ZN6Player28initClosestRentCarSpawnPointEv>
  4ba2d0:	eaffffc8 	b	4ba1f8 <_ZN13CarRentalItem3BuyEP6Playerb+0x260>
  4ba2d4:	009cb4fc 	.word	0x009cb4fc
  4ba2d8:	000047e0 	.word	0x000047e0
  4ba2dc:	00003e68 	.word	0x00003e68
  4ba2e0:	00003600 	.word	0x00003600
  4ba2e4:	00002770 	.word	0x00002770
