/* _ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb
 * CControlManager::enterVehicle(Character*, Vehicle*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 446
 * Address: 0x0043e094  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 446
 * Status: analysis listing
 */

0043e094 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb>:
  43e094:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43e098:	e1a06002 	mov	r6, r2
  43e09c:	e5dd2018 	ldrb	r2, [sp, #24]
  43e0a0:	e1a04000 	mov	r4, r0
  43e0a4:	e5c03022 	strb	r3, [r0, #34]
  43e0a8:	e3a03001 	mov	r3, #1	; 0x1
  43e0ac:	e5c03023 	strb	r3, [r0, #35]
  43e0b0:	e596304c 	ldr	r3, [r6, #76]
  43e0b4:	e5933010 	ldr	r3, [r3, #16]
  43e0b8:	e3530007 	cmp	r3, #7	; 0x7
  43e0bc:	aa00000c 	bge	43e0f4 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0x60>
  43e0c0:	e5945008 	ldr	r5, [r4, #8]
  43e0c4:	e3a07001 	mov	r7, #1	; 0x1
  43e0c8:	e3520000 	cmp	r2, #0	; 0x0
  43e0cc:	1a00000e 	bne	43e10c <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0x78>
  43e0d0:	e1a00005 	mov	r0, r5
  43e0d4:	e1a01006 	mov	r1, r6
  43e0d8:	e5953000 	ldr	r3, [r5]
  43e0dc:	e1a0e00f 	mov	lr, pc
  43e0e0:	e593f024 	ldr	pc, [r3, #36]
  43e0e4:	e1a00004 	mov	r0, r4
  43e0e8:	e1a01007 	mov	r1, r7
  43e0ec:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43e0f0:	ea0000d2 	b	43e440 <_ZN15CControlManager5enterEi>
  43e0f4:	e3530008 	cmp	r3, #8	; 0x8
  43e0f8:	ca000021 	bgt	43e184 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0xf0>
  43e0fc:	e3520000 	cmp	r2, #0	; 0x0
  43e100:	e590500c 	ldr	r5, [r0, #12]
  43e104:	e3a07002 	mov	r7, #2	; 0x2
  43e108:	0afffff0 	beq	43e0d0 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0x3c>
  43e10c:	e5943000 	ldr	r3, [r4]
  43e110:	e1a00003 	mov	r0, r3
  43e114:	e5933000 	ldr	r3, [r3]
  43e118:	e1a0e00f 	mov	lr, pc
  43e11c:	e593f020 	ldr	pc, [r3, #32]
  43e120:	e5943000 	ldr	r3, [r4]
  43e124:	e1a00003 	mov	r0, r3
  43e128:	e5933000 	ldr	r3, [r3]
  43e12c:	e1a0e00f 	mov	lr, pc
  43e130:	e593f010 	ldr	pc, [r3, #16]
  43e134:	e5845000 	str	r5, [r4]
  43e138:	e1a00005 	mov	r0, r5
  43e13c:	e1a01006 	mov	r1, r6
  43e140:	e5953000 	ldr	r3, [r5]
  43e144:	e1a0e00f 	mov	lr, pc
  43e148:	e593f024 	ldr	pc, [r3, #36]
  43e14c:	e5943000 	ldr	r3, [r4]
  43e150:	e309199a 	movw	r1, #39322	; 0x999a
  43e154:	e1a00003 	mov	r0, r3
  43e158:	e3431e99 	movt	r1, #16025	; 0x3e99
  43e15c:	e5933000 	ldr	r3, [r3]
  43e160:	e1a0e00f 	mov	lr, pc
  43e164:	e593f00c 	ldr	pc, [r3, #12]
  43e168:	e5943000 	ldr	r3, [r4]
  43e16c:	e1a00003 	mov	r0, r3
  43e170:	e5933000 	ldr	r3, [r3]
  43e174:	e1a0e00f 	mov	lr, pc
  43e178:	e593f01c 	ldr	pc, [r3, #28]
  43e17c:	e5847028 	str	r7, [r4, #40]
  43e180:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e184:	e3530029 	cmp	r3, #41	; 0x29
  43e188:	1affffcc 	bne	43e0c0 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0x2c>
  43e18c:	e5905018 	ldr	r5, [r0, #24]
  43e190:	e3a07005 	mov	r7, #5	; 0x5
  43e194:	eaffffcb 	b	43e0c8 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb+0x34>
