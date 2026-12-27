/* _ZN14ScriptCommands12ScriptAssign5setupEv
 * ScriptCommands::ScriptAssign::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35671
 * Address: 0x0060da64  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35671
 * Status: analysis listing
 */

0060da64 <_ZN14ScriptCommands12ScriptAssign5setupEv>:
  60da64:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  60da68:	e2801010 	add	r1, r0, #16	; 0x10
  60da6c:	e24dd024 	sub	sp, sp, #36	; 0x24
  60da70:	e1a04000 	mov	r4, r0
  60da74:	e5900004 	ldr	r0, [r0, #4]
  60da78:	ebf9d3ff 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60da7c:	e5945014 	ldr	r5, [r4, #20]
  60da80:	e59f11fc 	ldr	r1, [pc, #508]	; 60dc84 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x220>
  60da84:	e08f1001 	add	r1, pc, r1
  60da88:	e1a07000 	mov	r7, r0
  60da8c:	e1a00005 	mov	r0, r5
  60da90:	ebf58be8 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60da94:	e3500000 	cmp	r0, #0	; 0x0
  60da98:	0a000026 	beq	60db38 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xd4>
  60da9c:	e5943004 	ldr	r3, [r4, #4]
  60daa0:	e5936018 	ldr	r6, [r3, #24]
  60daa4:	e3560000 	cmp	r6, #0	; 0x0
  60daa8:	0a000020 	beq	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60daac:	e59f11d4 	ldr	r1, [pc, #468]	; 60dc88 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x224>
  60dab0:	e1a00005 	mov	r0, r5
  60dab4:	e08f1001 	add	r1, pc, r1
  60dab8:	ebf58bde 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60dabc:	e3500000 	cmp	r0, #0	; 0x0
  60dac0:	05867834 	streq	r7, [r6, #2100]
  60dac4:	0a000019 	beq	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dac8:	e59f11bc 	ldr	r1, [pc, #444]	; 60dc8c <_ZN14ScriptCommands12ScriptAssign5setupEv+0x228>
  60dacc:	e1a00005 	mov	r0, r5
  60dad0:	e08f1001 	add	r1, pc, r1
  60dad4:	ebf58bd7 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60dad8:	e3500000 	cmp	r0, #0	; 0x0
  60dadc:	0a000018 	beq	60db44 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xe0>
  60dae0:	e59f11a8 	ldr	r1, [pc, #424]	; 60dc90 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x22c>
  60dae4:	e1a00005 	mov	r0, r5
  60dae8:	e08f1001 	add	r1, pc, r1
  60daec:	ebf58bd1 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60daf0:	e3500000 	cmp	r0, #0	; 0x0
  60daf4:	0a00002c 	beq	60dbac <_ZN14ScriptCommands12ScriptAssign5setupEv+0x148>
  60daf8:	e59f1194 	ldr	r1, [pc, #404]	; 60dc94 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x230>
  60dafc:	e1a00005 	mov	r0, r5
  60db00:	e08f1001 	add	r1, pc, r1
  60db04:	ebf58bcb 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60db08:	e2504000 	subs	r4, r0, #0	; 0x0
  60db0c:	1a00002a 	bne	60dbbc <_ZN14ScriptCommands12ScriptAssign5setupEv+0x158>
  60db10:	e596304c 	ldr	r3, [r6, #76]
  60db14:	e3a01000 	mov	r1, #0	; 0x0
  60db18:	e3a00002 	mov	r0, #2	; 0x2
  60db1c:	e1c381d8 	ldrd	r8, [r3, #24]
  60db20:	e0082000 	and	r2, r8, r0
  60db24:	e0093001 	and	r3, r9, r1
  60db28:	e1921003 	orrs	r1, r2, r3
  60db2c:	1a000038 	bne	60dc14 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x1b0>
  60db30:	e28dd024 	add	sp, sp, #36	; 0x24
  60db34:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  60db38:	e5943004 	ldr	r3, [r4, #4]
  60db3c:	e5837018 	str	r7, [r3, #24]
  60db40:	eafffffa 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60db44:	e59f114c 	ldr	r1, [pc, #332]	; 60dc98 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x234>
  60db48:	e5940010 	ldr	r0, [r4, #16]
  60db4c:	e08f1001 	add	r1, pc, r1
  60db50:	ebf58bb8 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60db54:	e2504000 	subs	r4, r0, #0	; 0x0
  60db58:	1a000013 	bne	60dbac <_ZN14ScriptCommands12ScriptAssign5setupEv+0x148>
  60db5c:	e596304c 	ldr	r3, [r6, #76]
  60db60:	e3a01000 	mov	r1, #0	; 0x0
  60db64:	e3a00002 	mov	r0, #2	; 0x2
  60db68:	e1c381d8 	ldrd	r8, [r3, #24]
  60db6c:	e0082000 	and	r2, r8, r0
  60db70:	e0093001 	and	r3, r9, r1
  60db74:	e1921003 	orrs	r1, r2, r3
  60db78:	128d5014 	addne	r5, sp, #20	; 0x14
  60db7c:	0affffeb 	beq	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60db80:	e1a01006 	mov	r1, r6
  60db84:	e1a00005 	mov	r0, r5
  60db88:	ebfd7a91 	bl	56c5d4 <_ZNK9Character19getCoverDestinationEv>
  60db8c:	e1a00006 	mov	r0, r6
  60db90:	e1a01005 	mov	r1, r5
  60db94:	e3a0201f 	mov	r2, #31	; 0x1f
  60db98:	e3a03001 	mov	r3, #1	; 0x1
  60db9c:	e58d4004 	str	r4, [sp, #4]
  60dba0:	e58d4000 	str	r4, [sp]
  60dba4:	ebfd8dd2 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  60dba8:	eaffffe0 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dbac:	e1a00006 	mov	r0, r6
  60dbb0:	e1a01007 	mov	r1, r7
  60dbb4:	ebfd9fa5 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  60dbb8:	eaffffdc 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dbbc:	e59f10d8 	ldr	r1, [pc, #216]	; 60dc9c <_ZN14ScriptCommands12ScriptAssign5setupEv+0x238>
  60dbc0:	e1a00005 	mov	r0, r5
  60dbc4:	e08f1001 	add	r1, pc, r1
  60dbc8:	ebf58b9a 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60dbcc:	e3500000 	cmp	r0, #0	; 0x0
  60dbd0:	0a00000d 	beq	60dc0c <_ZN14ScriptCommands12ScriptAssign5setupEv+0x1a8>
  60dbd4:	e59f10c4 	ldr	r1, [pc, #196]	; 60dca0 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x23c>
  60dbd8:	e1a00005 	mov	r0, r5
  60dbdc:	e08f1001 	add	r1, pc, r1
  60dbe0:	ebf58b94 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60dbe4:	e3500000 	cmp	r0, #0	; 0x0
  60dbe8:	1a00000b 	bne	60dc1c <_ZN14ScriptCommands12ScriptAssign5setupEv+0x1b8>
  60dbec:	e596304c 	ldr	r3, [r6, #76]
  60dbf0:	e3a01000 	mov	r1, #0	; 0x0
  60dbf4:	e3a00002 	mov	r0, #2	; 0x2
  60dbf8:	e1c341d8 	ldrd	r4, [r3, #24]
  60dbfc:	e0042000 	and	r2, r4, r0
  60dc00:	e0053001 	and	r3, r5, r1
  60dc04:	e1921003 	orrs	r1, r2, r3
  60dc08:	0affffc8 	beq	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dc0c:	e5867960 	str	r7, [r6, #2400]
  60dc10:	eaffffc6 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dc14:	e28d5008 	add	r5, sp, #8	; 0x8
  60dc18:	eaffffd8 	b	60db80 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x11c>
  60dc1c:	e59f1080 	ldr	r1, [pc, #128]	; 60dca4 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x240>
  60dc20:	e1a00005 	mov	r0, r5
  60dc24:	e08f1001 	add	r1, pc, r1
  60dc28:	ebf58b82 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  60dc2c:	e3500000 	cmp	r0, #0	; 0x0
  60dc30:	1affffbe 	bne	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dc34:	e597304c 	ldr	r3, [r7, #76]
  60dc38:	e3a01000 	mov	r1, #0	; 0x0
  60dc3c:	e3a00002 	mov	r0, #2	; 0x2
  60dc40:	e1c341d8 	ldrd	r4, [r3, #24]
  60dc44:	e0042000 	and	r2, r4, r0
  60dc48:	e0053001 	and	r3, r5, r1
  60dc4c:	e1921003 	orrs	r1, r2, r3
  60dc50:	1a000003 	bne	60dc64 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x200>
  60dc54:	e1a00006 	mov	r0, r6
  60dc58:	e1a01007 	mov	r1, r7
  60dc5c:	ebfdc144 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  60dc60:	eaffffb2 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dc64:	e1a00007 	mov	r0, r7
  60dc68:	e5973000 	ldr	r3, [r7]
  60dc6c:	e1a0e00f 	mov	lr, pc
  60dc70:	e593f140 	ldr	pc, [r3, #320]
  60dc74:	e1a01000 	mov	r1, r0
  60dc78:	e1a00006 	mov	r0, r6
  60dc7c:	ebfdc13c 	bl	57e174 <_ZN9Character12aiSetVehicleEP11LevelObject>
  60dc80:	eaffffaa 	b	60db30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xcc>
  60dc84:	0072b298 	.word	0x0072b298
  60dc88:	0072b270 	.word	0x0072b270
  60dc8c:	007461c8 	.word	0x007461c8
  60dc90:	0072b244 	.word	0x0072b244
  60dc94:	007405c8 	.word	0x007405c8
  60dc98:	0074057c 	.word	0x0074057c
  60dc9c:	007402cc 	.word	0x007402cc
  60dca0:	0073f850 	.word	0x0073f850
  60dca4:	00741724 	.word	0x00741724
