/* _ZN6Player18resetRentedVehicleEv
 * Player::resetRentedVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27916
 * Address: 0x004b8ff0  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 27916
 * Status: analysis listing
 */

004b8ff0 <_ZN6Player18resetRentedVehicleEv>:
  4b8ff0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b8ff4:	e59f5140 	ldr	r5, [pc, #320]	; 4b913c <_ZN6Player18resetRentedVehicleEv+0x14c>
  4b8ff8:	e59f3140 	ldr	r3, [pc, #320]	; 4b9140 <_ZN6Player18resetRentedVehicleEv+0x150>
  4b8ffc:	e08f5005 	add	r5, pc, r5
  4b9000:	e7953003 	ldr	r3, [r5, r3]
  4b9004:	e5934000 	ldr	r4, [r3]
  4b9008:	e5941cfc 	ldr	r1, [r4, #3324]
  4b900c:	e3510000 	cmp	r1, #0	; 0x0
  4b9010:	0a000002 	beq	4b9020 <_ZN6Player18resetRentedVehicleEv+0x30>
  4b9014:	e59f3128 	ldr	r3, [pc, #296]	; 4b9144 <_ZN6Player18resetRentedVehicleEv+0x154>
  4b9018:	e7950003 	ldr	r0, [r5, r3]
  4b901c:	eb0499f4 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4b9020:	e5941d00 	ldr	r1, [r4, #3328]
  4b9024:	e3510000 	cmp	r1, #0	; 0x0
  4b9028:	0a000002 	beq	4b9038 <_ZN6Player18resetRentedVehicleEv+0x48>
  4b902c:	e59f3110 	ldr	r3, [pc, #272]	; 4b9144 <_ZN6Player18resetRentedVehicleEv+0x154>
  4b9030:	e7950003 	ldr	r0, [r5, r3]
  4b9034:	eb0499ee 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4b9038:	e5941d04 	ldr	r1, [r4, #3332]
  4b903c:	e3510000 	cmp	r1, #0	; 0x0
  4b9040:	0a000002 	beq	4b9050 <_ZN6Player18resetRentedVehicleEv+0x60>
  4b9044:	e59f30f8 	ldr	r3, [pc, #248]	; 4b9144 <_ZN6Player18resetRentedVehicleEv+0x154>
  4b9048:	e7950003 	ldr	r0, [r5, r3]
  4b904c:	eb0499e8 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4b9050:	e59f60f0 	ldr	r6, [pc, #240]	; 4b9148 <_ZN6Player18resetRentedVehicleEv+0x158>
  4b9054:	e3077aec 	movw	r7, #31468	; 0x7aec
  4b9058:	e3407001 	movt	r7, #1	; 0x1
  4b905c:	e7958006 	ldr	r8, [r5, r6]
  4b9060:	e5983000 	ldr	r3, [r8]
  4b9064:	e7930007 	ldr	r0, [r3, r7]
  4b9068:	ebfcc147 	bl	3e958c <_ZN15ShopItemManager12GetRentedCarEv>
  4b906c:	e3500000 	cmp	r0, #0	; 0x0
  4b9070:	0a000006 	beq	4b9090 <_ZN6Player18resetRentedVehicleEv+0xa0>
  4b9074:	e5983000 	ldr	r3, [r8]
  4b9078:	e7930007 	ldr	r0, [r3, r7]
  4b907c:	ebfcc142 	bl	3e958c <_ZN15ShopItemManager12GetRentedCarEv>
  4b9080:	e1a01004 	mov	r1, r4
  4b9084:	e5903000 	ldr	r3, [r0]
  4b9088:	e1a0e00f 	mov	lr, pc
  4b908c:	e593f020 	ldr	pc, [r3, #32]
  4b9090:	e7958006 	ldr	r8, [r5, r6]
  4b9094:	e3077aec 	movw	r7, #31468	; 0x7aec
  4b9098:	e3407001 	movt	r7, #1	; 0x1
  4b909c:	e5983000 	ldr	r3, [r8]
  4b90a0:	e7930007 	ldr	r0, [r3, r7]
  4b90a4:	ebfcc1bc 	bl	3e979c <_ZN15ShopItemManager13GetRentedBoatEv>
  4b90a8:	e3500000 	cmp	r0, #0	; 0x0
  4b90ac:	0a000006 	beq	4b90cc <_ZN6Player18resetRentedVehicleEv+0xdc>
  4b90b0:	e5983000 	ldr	r3, [r8]
  4b90b4:	e7930007 	ldr	r0, [r3, r7]
  4b90b8:	ebfcc1b7 	bl	3e979c <_ZN15ShopItemManager13GetRentedBoatEv>
  4b90bc:	e1a01004 	mov	r1, r4
  4b90c0:	e5903000 	ldr	r3, [r0]
  4b90c4:	e1a0e00f 	mov	lr, pc
  4b90c8:	e593f020 	ldr	pc, [r3, #32]
  4b90cc:	e7956006 	ldr	r6, [r5, r6]
  4b90d0:	e3075aec 	movw	r5, #31468	; 0x7aec
  4b90d4:	e3405001 	movt	r5, #1	; 0x1
  4b90d8:	e5963000 	ldr	r3, [r6]
  4b90dc:	e7930005 	ldr	r0, [r3, r5]
  4b90e0:	ebfcc231 	bl	3e99ac <_ZN15ShopItemManager12GetRentedAirEv>
  4b90e4:	e3500000 	cmp	r0, #0	; 0x0
  4b90e8:	0a000006 	beq	4b9108 <_ZN6Player18resetRentedVehicleEv+0x118>
  4b90ec:	e5963000 	ldr	r3, [r6]
  4b90f0:	e7930005 	ldr	r0, [r3, r5]
  4b90f4:	ebfcc22c 	bl	3e99ac <_ZN15ShopItemManager12GetRentedAirEv>
  4b90f8:	e1a01004 	mov	r1, r4
  4b90fc:	e5903000 	ldr	r3, [r0]
  4b9100:	e1a0e00f 	mov	lr, pc
  4b9104:	e593f020 	ldr	pc, [r3, #32]
  4b9108:	e3a03000 	mov	r3, #0	; 0x0
  4b910c:	e3e02000 	mvn	r2, #0	; 0x0
  4b9110:	e1a00004 	mov	r0, r4
  4b9114:	e5843cf8 	str	r3, [r4, #3320]
  4b9118:	e1a01003 	mov	r1, r3
  4b911c:	e5843cfc 	str	r3, [r4, #3324]
  4b9120:	e5842ce8 	str	r2, [r4, #3304]
  4b9124:	e5842ce0 	str	r2, [r4, #3296]
  4b9128:	e5842ce4 	str	r2, [r4, #3300]
  4b912c:	e5843d00 	str	r3, [r4, #3328]
  4b9130:	e5843d04 	str	r3, [r4, #3332]
  4b9134:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4b9138:	eaffe2de 	b	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4b913c:	009cc4a8 	.word	0x009cc4a8
  4b9140:	00003748 	.word	0x00003748
  4b9144:	00003600 	.word	0x00003600
  4b9148:	000047e0 	.word	0x000047e0
