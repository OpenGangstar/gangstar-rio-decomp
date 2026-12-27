/* _ZN8TombDoor7OnEventEN10GameObject5EventEPv
 * TombDoor::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33267
 * Address: 0x004f8fa0  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33267
 * Status: analysis listing
 */

004f8fa0 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv>:
  4f8fa0:	e3510003 	cmp	r1, #3	; 0x3
  4f8fa4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f8fa8:	e1a04000 	mov	r4, r0
  4f8fac:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4f8fb0:	0a000001 	beq	4f8fbc <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x1c>
  4f8fb4:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4f8fb8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f8fbc:	e5903100 	ldr	r3, [r0, #256]
  4f8fc0:	e3530000 	cmp	r3, #0	; 0x0
  4f8fc4:	0a000022 	beq	4f9054 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0xb4>
  4f8fc8:	e1a00003 	mov	r0, r3
  4f8fcc:	e3a01000 	mov	r1, #0	; 0x0
  4f8fd0:	e5933000 	ldr	r3, [r3]
  4f8fd4:	e28d603c 	add	r6, sp, #60	; 0x3c
  4f8fd8:	e1a0e00f 	mov	lr, pc
  4f8fdc:	e593f044 	ldr	pc, [r3, #68]
  4f8fe0:	e5943100 	ldr	r3, [r4, #256]
  4f8fe4:	e59f10c0 	ldr	r1, [pc, #192]	; 4f90ac <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x10c>
  4f8fe8:	e28d5010 	add	r5, sp, #16	; 0x10
  4f8fec:	e1a00003 	mov	r0, r3
  4f8ff0:	e08f1001 	add	r1, pc, r1
  4f8ff4:	e5933000 	ldr	r3, [r3]
  4f8ff8:	e1a0e00f 	mov	lr, pc
  4f8ffc:	e593f018 	ldr	pc, [r3, #24]
  4f9000:	ebfa5f4a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f9004:	e1a01004 	mov	r1, r4
  4f9008:	e5943000 	ldr	r3, [r4]
  4f900c:	e1a07000 	mov	r7, r0
  4f9010:	e1a00006 	mov	r0, r6
  4f9014:	e1a0e00f 	mov	lr, pc
  4f9018:	e593f06c 	ldr	pc, [r3, #108]
  4f901c:	e59f208c 	ldr	r2, [pc, #140]	; 4f90b0 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x110>
  4f9020:	e1a00005 	mov	r0, r5
  4f9024:	e1a01007 	mov	r1, r7
  4f9028:	e1a03006 	mov	r3, r6
  4f902c:	e08f2002 	add	r2, pc, r2
  4f9030:	e3a0c000 	mov	ip, #0	; 0x0
  4f9034:	eddf7a1b 	flds	s15, [pc, #108]
  4f9038:	e58dc000 	str	ip, [sp]
  4f903c:	edcd7a02 	fsts	s15, [sp, #8]
  4f9040:	e3a0c001 	mov	ip, #1	; 0x1
  4f9044:	e58dc004 	str	ip, [sp, #4]
  4f9048:	eb009086 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f904c:	e1a00005 	mov	r0, r5
  4f9050:	eb107de8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f9054:	e59430b4 	ldr	r3, [r4, #180]
  4f9058:	e3130801 	tst	r3, #65536	; 0x10000
  4f905c:	1a000005 	bne	4f9078 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0xd8>
  4f9060:	e59400b0 	ldr	r0, [r4, #176]
  4f9064:	e3500000 	cmp	r0, #0	; 0x0
  4f9068:	0affffd1 	beq	4f8fb4 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x14>
  4f906c:	e3a01000 	mov	r1, #0	; 0x0
  4f9070:	eb11c4f7 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f9074:	eaffffce 	b	4f8fb4 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x14>
  4f9078:	e3a01000 	mov	r1, #0	; 0x0
  4f907c:	e3a02001 	mov	r2, #1	; 0x1
  4f9080:	e5943000 	ldr	r3, [r4]
  4f9084:	e1a00004 	mov	r0, r4
  4f9088:	e1a0e00f 	mov	lr, pc
  4f908c:	e593f144 	ldr	pc, [r3, #324]
  4f9090:	ebfa5ee2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f9094:	eb016ff4 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f9098:	e59400b0 	ldr	r0, [r4, #176]
  4f909c:	e3500000 	cmp	r0, #0	; 0x0
  4f90a0:	1afffff1 	bne	4f906c <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0xcc>
  4f90a4:	eaffffc2 	b	4f8fb4 <_ZN8TombDoor7OnEventEN10GameObject5EventEPv+0x14>
  4f90a8:	00000000 	.word	0x00000000
  4f90ac:	0084ac9c 	.word	0x0084ac9c
  4f90b0:	0084acbc 	.word	0x0084acbc
