/* _ZN14ScriptCommands26ObjectSetRandomDestination5setupEv
 * ScriptCommands::ObjectSetRandomDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17666
 * Address: 0x0060a014  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17666
 * Status: analysis listing
 */

0060a014 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv>:
  60a014:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  60a018:	e2801010 	add	r1, r0, #16	; 0x10
  60a01c:	e24dd034 	sub	sp, sp, #52	; 0x34
  60a020:	e5900004 	ldr	r0, [r0, #4]
  60a024:	ebf9e294 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60a028:	e3a06002 	mov	r6, #2	; 0x2
  60a02c:	e3a07000 	mov	r7, #0	; 0x0
  60a030:	e590304c 	ldr	r3, [r0, #76]
  60a034:	e1a04000 	mov	r4, r0
  60a038:	e1c381d8 	ldrd	r8, [r3, #24]
  60a03c:	e0082006 	and	r2, r8, r6
  60a040:	e0093007 	and	r3, r9, r7
  60a044:	e1921003 	orrs	r1, r2, r3
  60a048:	1a000001 	bne	60a054 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x40>
  60a04c:	e28dd034 	add	sp, sp, #52	; 0x34
  60a050:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  60a054:	ebfe2740 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  60a058:	e3500000 	cmp	r0, #0	; 0x0
  60a05c:	1afffffa 	bne	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a060:	e5943914 	ldr	r3, [r4, #2324]
  60a064:	e3530000 	cmp	r3, #0	; 0x0
  60a068:	1afffff7 	bne	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a06c:	e5943000 	ldr	r3, [r4]
  60a070:	e1a00004 	mov	r0, r4
  60a074:	e3a01078 	mov	r1, #120	; 0x78
  60a078:	e1a0e00f 	mov	lr, pc
  60a07c:	e593f024 	ldr	pc, [r3, #36]
  60a080:	e3500000 	cmp	r0, #0	; 0x0
  60a084:	1afffff0 	bne	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a088:	e1a00004 	mov	r0, r4
  60a08c:	ebfdcf34 	bl	57dd64 <_ZN9Character20setRandomDestinationEv>
  60a090:	e30038b8 	movw	r3, #2232	; 0x8b8
  60a094:	e3a00c01 	mov	r0, #256	; 0x100
  60a098:	e3a01000 	mov	r1, #0	; 0x0
  60a09c:	e18460d3 	ldrd	r6, [r4, r3]
  60a0a0:	e0062000 	and	r2, r6, r0
  60a0a4:	e0073001 	and	r3, r7, r1
  60a0a8:	e3520c01 	cmp	r2, #256	; 0x100
  60a0ac:	0a00000d 	beq	60a0e8 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0xd4>
  60a0b0:	e3a0c001 	mov	ip, #1	; 0x1
  60a0b4:	e1a00004 	mov	r0, r4
  60a0b8:	e1a0300c 	mov	r3, ip
  60a0bc:	e28d100c 	add	r1, sp, #12	; 0xc
  60a0c0:	e3a02064 	mov	r2, #100	; 0x64
  60a0c4:	eddf7a3d 	flds	s15, [pc, #244]
  60a0c8:	e58dc000 	str	ip, [sp]
  60a0cc:	edcd7a05 	fsts	s15, [sp, #20]
  60a0d0:	e3a0c000 	mov	ip, #0	; 0x0
  60a0d4:	edcd7a03 	fsts	s15, [sp, #12]
  60a0d8:	e58dc004 	str	ip, [sp, #4]
  60a0dc:	edcd7a04 	fsts	s15, [sp, #16]
  60a0e0:	ebfd9c83 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  60a0e4:	eaffffd8 	b	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a0e8:	e3530000 	cmp	r3, #0	; 0x0
  60a0ec:	1affffef 	bne	60a0b0 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x9c>
  60a0f0:	e3a00502 	mov	r0, #8388608	; 0x800000
  60a0f4:	e3a01000 	mov	r1, #0	; 0x0
  60a0f8:	e0062000 	and	r2, r6, r0
  60a0fc:	e0073001 	and	r3, r7, r1
  60a100:	e3520502 	cmp	r2, #8388608	; 0x800000
  60a104:	1affffe9 	bne	60a0b0 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x9c>
  60a108:	e3530000 	cmp	r3, #0	; 0x0
  60a10c:	1affffe7 	bne	60a0b0 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x9c>
  60a110:	e3a00004 	mov	r0, #4	; 0x4
  60a114:	e3a01000 	mov	r1, #0	; 0x0
  60a118:	e0062000 	and	r2, r6, r0
  60a11c:	e0073001 	and	r3, r7, r1
  60a120:	e3520004 	cmp	r2, #4	; 0x4
  60a124:	0a00000d 	beq	60a160 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x14c>
  60a128:	e3a0c001 	mov	ip, #1	; 0x1
  60a12c:	e1a00004 	mov	r0, r4
  60a130:	e1a0300c 	mov	r3, ip
  60a134:	e28d1018 	add	r1, sp, #24	; 0x18
  60a138:	e3a02f7d 	mov	r2, #500	; 0x1f4
  60a13c:	eddf7a1f 	flds	s15, [pc, #124]
  60a140:	e58dc000 	str	ip, [sp]
  60a144:	edcd7a08 	fsts	s15, [sp, #32]
  60a148:	e3a0c000 	mov	ip, #0	; 0x0
  60a14c:	edcd7a06 	fsts	s15, [sp, #24]
  60a150:	e58dc004 	str	ip, [sp, #4]
  60a154:	edcd7a07 	fsts	s15, [sp, #28]
  60a158:	ebfd9c65 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  60a15c:	eaffffba 	b	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a160:	e3530000 	cmp	r3, #0	; 0x0
  60a164:	1affffef 	bne	60a128 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x114>
  60a168:	e5943960 	ldr	r3, [r4, #2400]
  60a16c:	e3530000 	cmp	r3, #0	; 0x0
  60a170:	0a00000e 	beq	60a1b0 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x19c>
  60a174:	e28d5024 	add	r5, sp, #36	; 0x24
  60a178:	e1a01003 	mov	r1, r3
  60a17c:	e1a00005 	mov	r0, r5
  60a180:	e5933000 	ldr	r3, [r3]
  60a184:	e1a0e00f 	mov	lr, pc
  60a188:	e593f06c 	ldr	pc, [r3, #108]
  60a18c:	e1a00004 	mov	r0, r4
  60a190:	e1a01005 	mov	r1, r5
  60a194:	e3a02064 	mov	r2, #100	; 0x64
  60a198:	e3a03001 	mov	r3, #1	; 0x1
  60a19c:	e3a0c000 	mov	ip, #0	; 0x0
  60a1a0:	e58dc004 	str	ip, [sp, #4]
  60a1a4:	e58dc000 	str	ip, [sp]
  60a1a8:	ebfd9c51 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  60a1ac:	eaffffa6 	b	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a1b0:	e1a00004 	mov	r0, r4
  60a1b4:	e1a01003 	mov	r1, r3
  60a1b8:	ebfd82a4 	bl	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  60a1bc:	eaffffa2 	b	60a04c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x38>
  60a1c0:	00000000 	.word	0x00000000
