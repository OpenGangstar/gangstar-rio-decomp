/* _ZN7Vehicle12canBeEnteredEP9Character
 * Vehicle::canBeEntered(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 210
 * Address: 0x0062adcc  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 210
 * Status: analysis listing
 */

0062adcc <_ZN7Vehicle12canBeEnteredEP9Character>:
  62adcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62add0:	e5903008 	ldr	r3, [r0, #8]
  62add4:	e59f6218 	ldr	r6, [pc, #536]	; 62aff4 <_ZN7Vehicle12canBeEnteredEP9Character+0x228>
  62add8:	e24dd014 	sub	sp, sp, #20	; 0x14
  62addc:	e3130802 	tst	r3, #131072	; 0x20000
  62ade0:	e1a04000 	mov	r4, r0
  62ade4:	e08f6006 	add	r6, pc, r6
  62ade8:	e1a08001 	mov	r8, r1
  62adec:	0a000002 	beq	62adfc <_ZN7Vehicle12canBeEnteredEP9Character+0x30>
  62adf0:	e3a00000 	mov	r0, #0	; 0x0
  62adf4:	e28dd014 	add	sp, sp, #20	; 0x14
  62adf8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62adfc:	e5903000 	ldr	r3, [r0]
  62ae00:	e1a0e00f 	mov	lr, pc
  62ae04:	e593f098 	ldr	pc, [r3, #152]
  62ae08:	e3500000 	cmp	r0, #0	; 0x0
  62ae0c:	1afffff7 	bne	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62ae10:	e5943374 	ldr	r3, [r4, #884]
  62ae14:	e3530000 	cmp	r3, #0	; 0x0
  62ae18:	1afffff4 	bne	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62ae1c:	e5d434f4 	ldrb	r3, [r4, #1268]
  62ae20:	e3530000 	cmp	r3, #0	; 0x0
  62ae24:	1a00004c 	bne	62af5c <_ZN7Vehicle12canBeEnteredEP9Character+0x190>
  62ae28:	e5943000 	ldr	r3, [r4]
  62ae2c:	e1a00004 	mov	r0, r4
  62ae30:	e1a0e00f 	mov	lr, pc
  62ae34:	e593f0a0 	ldr	pc, [r3, #160]
  62ae38:	eef37a0e 	fconsts	s15, #62
  62ae3c:	ee070a10 	fmsr	s14, r0
  62ae40:	eeb47ae7 	fcmpes	s14, s15
  62ae44:	eef1fa10 	fmstat
  62ae48:	caffffe8 	bgt	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62ae4c:	e5943000 	ldr	r3, [r4]
  62ae50:	e1a00004 	mov	r0, r4
  62ae54:	e1a01008 	mov	r1, r8
  62ae58:	e1a0e00f 	mov	lr, pc
  62ae5c:	e593f1c8 	ldr	pc, [r3, #456]
  62ae60:	e3500000 	cmp	r0, #0	; 0x0
  62ae64:	0affffe1 	beq	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62ae68:	e59427d0 	ldr	r2, [r4, #2000]
  62ae6c:	e3520000 	cmp	r2, #0	; 0x0
  62ae70:	d3a0b000 	movle	fp, #0	; 0x0
  62ae74:	d58db008 	strle	fp, [sp, #8]
  62ae78:	da000030 	ble	62af40 <_ZN7Vehicle12canBeEnteredEP9Character+0x174>
  62ae7c:	e3a05000 	mov	r5, #0	; 0x0
  62ae80:	e59f1170 	ldr	r1, [pc, #368]	; 62aff8 <_ZN7Vehicle12canBeEnteredEP9Character+0x22c>
  62ae84:	e59f9170 	ldr	r9, [pc, #368]	; 62affc <_ZN7Vehicle12canBeEnteredEP9Character+0x230>
  62ae88:	e1a07005 	mov	r7, r5
  62ae8c:	e59f316c 	ldr	r3, [pc, #364]	; 62b000 <_ZN7Vehicle12canBeEnteredEP9Character+0x234>
  62ae90:	e1a0b005 	mov	fp, r5
  62ae94:	e1a0a006 	mov	sl, r6
  62ae98:	e58d1004 	str	r1, [sp, #4]
  62ae9c:	e08f3003 	add	r3, pc, r3
  62aea0:	e58d5008 	str	r5, [sp, #8]
  62aea4:	e58d300c 	str	r3, [sp, #12]
  62aea8:	e59437dc 	ldr	r3, [r4, #2012]
  62aeac:	e7933005 	ldr	r3, [r3, r5]
  62aeb0:	e3530000 	cmp	r3, #0	; 0x0
  62aeb4:	0a00001c 	beq	62af2c <_ZN7Vehicle12canBeEnteredEP9Character+0x160>
  62aeb8:	e1580003 	cmp	r8, r3
  62aebc:	03a03001 	moveq	r3, #1	; 0x1
  62aec0:	058d3008 	streq	r3, [sp, #8]
  62aec4:	0a000018 	beq	62af2c <_ZN7Vehicle12canBeEnteredEP9Character+0x160>
  62aec8:	e79a6009 	ldr	r6, [sl, r9]
  62aecc:	e5960000 	ldr	r0, [r6]
  62aed0:	e3500000 	cmp	r0, #0	; 0x0
  62aed4:	0a000037 	beq	62afb8 <_ZN7Vehicle12canBeEnteredEP9Character+0x1ec>
  62aed8:	e59328d0 	ldr	r2, [r3, #2256]
  62aedc:	e59818d0 	ldr	r1, [r8, #2256]
  62aee0:	ebf97c8e 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  62aee4:	e3500000 	cmp	r0, #0	; 0x0
  62aee8:	1a00000e 	bne	62af28 <_ZN7Vehicle12canBeEnteredEP9Character+0x15c>
  62aeec:	e59437dc 	ldr	r3, [r4, #2012]
  62aef0:	e59d1004 	ldr	r1, [sp, #4]
  62aef4:	e7933005 	ldr	r3, [r3, r5]
  62aef8:	e79a2001 	ldr	r2, [sl, r1]
  62aefc:	e5d33621 	ldrb	r3, [r3, #1569]
  62af00:	e5922010 	ldr	r2, [r2, #16]
  62af04:	e3530000 	cmp	r3, #0	; 0x0
  62af08:	e5943050 	ldr	r3, [r4, #80]
  62af0c:	028bb001 	addeq	fp, fp, #1	; 0x1
  62af10:	e1a01303 	lsl	r1, r3, #6
  62af14:	e0413183 	sub	r3, r1, r3, lsl #3
  62af18:	e0822003 	add	r2, r2, r3
  62af1c:	e5923010 	ldr	r3, [r2, #16]
  62af20:	e3530006 	cmp	r3, #6	; 0x6
  62af24:	0affffb1 	beq	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62af28:	e59427d0 	ldr	r2, [r4, #2000]
  62af2c:	e2877001 	add	r7, r7, #1	; 0x1
  62af30:	e2855014 	add	r5, r5, #20	; 0x14
  62af34:	e1570002 	cmp	r7, r2
  62af38:	baffffda 	blt	62aea8 <_ZN7Vehicle12canBeEnteredEP9Character+0xdc>
  62af3c:	e1a0600a 	mov	r6, sl
  62af40:	e15b0002 	cmp	fp, r2
  62af44:	0affffa9 	beq	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62af48:	e59d3008 	ldr	r3, [sp, #8]
  62af4c:	e3530000 	cmp	r3, #0	; 0x0
  62af50:	0a00000c 	beq	62af88 <_ZN7Vehicle12canBeEnteredEP9Character+0x1bc>
  62af54:	e3a00001 	mov	r0, #1	; 0x1
  62af58:	eaffffa5 	b	62adf4 <_ZN7Vehicle12canBeEnteredEP9Character+0x28>
  62af5c:	e59f2094 	ldr	r2, [pc, #148]	; 62aff8 <_ZN7Vehicle12canBeEnteredEP9Character+0x22c>
  62af60:	e5943050 	ldr	r3, [r4, #80]
  62af64:	e7962002 	ldr	r2, [r6, r2]
  62af68:	e1a01303 	lsl	r1, r3, #6
  62af6c:	e5922010 	ldr	r2, [r2, #16]
  62af70:	e0413183 	sub	r3, r1, r3, lsl #3
  62af74:	e0823003 	add	r3, r2, r3
  62af78:	e5933010 	ldr	r3, [r3, #16]
  62af7c:	e3530006 	cmp	r3, #6	; 0x6
  62af80:	1affff9a 	bne	62adf0 <_ZN7Vehicle12canBeEnteredEP9Character+0x24>
  62af84:	eaffffa7 	b	62ae28 <_ZN7Vehicle12canBeEnteredEP9Character+0x5c>
  62af88:	e1a00004 	mov	r0, r4
  62af8c:	e3e01000 	mvn	r1, #0	; 0x0
  62af90:	ebffd35a 	bl	61fd00 <_ZNK7Vehicle11getFreeSeatEi>
  62af94:	e3700001 	cmn	r0, #1	; 0x1
  62af98:	1affffed 	bne	62af54 <_ZN7Vehicle12canBeEnteredEP9Character+0x188>
  62af9c:	e59f3060 	ldr	r3, [pc, #96]	; 62b004 <_ZN7Vehicle12canBeEnteredEP9Character+0x238>
  62afa0:	e7963003 	ldr	r3, [r6, r3]
  62afa4:	e5930000 	ldr	r0, [r3]
  62afa8:	e1500008 	cmp	r0, r8
  62afac:	13a00000 	movne	r0, #0	; 0x0
  62afb0:	03a00001 	moveq	r0, #1	; 0x1
  62afb4:	eaffff8e 	b	62adf4 <_ZN7Vehicle12canBeEnteredEP9Character+0x28>
  62afb8:	e3a00001 	mov	r0, #1	; 0x1
  62afbc:	e59d100c 	ldr	r1, [sp, #12]
  62afc0:	e3a02036 	mov	r2, #54	; 0x36
  62afc4:	e1a03000 	mov	r3, r0
  62afc8:	ebf584b7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62afcc:	e58d0000 	str	r0, [sp]
  62afd0:	ebf97b54 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  62afd4:	e59d3000 	ldr	r3, [sp]
  62afd8:	e1a00003 	mov	r0, r3
  62afdc:	e5863000 	str	r3, [r6]
  62afe0:	ebf97b53 	bl	489d34 <_ZN15FactionsManager4initEv>
  62afe4:	e59437dc 	ldr	r3, [r4, #2012]
  62afe8:	e5960000 	ldr	r0, [r6]
  62afec:	e7933005 	ldr	r3, [r3, r5]
  62aff0:	eaffffb8 	b	62aed8 <_ZN7Vehicle12canBeEnteredEP9Character+0x10c>
  62aff4:	0085a6c0 	.word	0x0085a6c0
  62aff8:	00003600 	.word	0x00003600
  62affc:	00002ee4 	.word	0x00002ee4
  62b000:	006ff06c 	.word	0x006ff06c
  62b004:	00003748 	.word	0x00003748
