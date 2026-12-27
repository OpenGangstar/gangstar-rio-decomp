/* _ZN4Data14ActorExitClimb4readEP11IStreamBase
 * Data::ActorExitClimb::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3238
 * Address: 0x005ee118  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorExitClimb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3238
 * Status: analysis listing
 */

005ee118 <_ZN4Data14ActorExitClimb4readEP11IStreamBase>:
  5ee118:	e92d4070 	push	{r4, r5, r6, lr}
  5ee11c:	e1a04001 	mov	r4, r1
  5ee120:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee124:	e2801004 	add	r1, r0, #4	; 0x4
  5ee128:	e3a03000 	mov	r3, #0	; 0x0
  5ee12c:	e1a05000 	mov	r5, r0
  5ee130:	e594c000 	ldr	ip, [r4]
  5ee134:	e1a00004 	mov	r0, r4
  5ee138:	e3a02004 	mov	r2, #4	; 0x4
  5ee13c:	e1a0e00f 	mov	lr, pc
  5ee140:	e59cf014 	ldr	pc, [ip, #20]
  5ee144:	e3a03001 	mov	r3, #1	; 0x1
  5ee148:	e3530000 	cmp	r3, #0	; 0x0
  5ee14c:	e58d3000 	str	r3, [sp]
  5ee150:	1a00000f 	bne	5ee194 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x7c>
  5ee154:	e2853005 	add	r3, r5, #5	; 0x5
  5ee158:	e2852006 	add	r2, r5, #6	; 0x6
  5ee15c:	e5d20001 	ldrb	r0, [r2, #1]
  5ee160:	e1530002 	cmp	r3, r2
  5ee164:	e5531001 	ldrb	r1, [r3, #-1]
  5ee168:	e0201001 	eor	r1, r0, r1
  5ee16c:	e5431001 	strb	r1, [r3, #-1]
  5ee170:	e5d20001 	ldrb	r0, [r2, #1]
  5ee174:	e0211000 	eor	r1, r1, r0
  5ee178:	e5c21001 	strb	r1, [r2, #1]
  5ee17c:	e5530001 	ldrb	r0, [r3, #-1]
  5ee180:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee184:	e0211000 	eor	r1, r1, r0
  5ee188:	e5431001 	strb	r1, [r3, #-1]
  5ee18c:	e2833001 	add	r3, r3, #1	; 0x1
  5ee190:	3afffff1 	bcc	5ee15c <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x44>
  5ee194:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee198:	e3a02004 	mov	r2, #4	; 0x4
  5ee19c:	e3a03000 	mov	r3, #0	; 0x0
  5ee1a0:	e594c000 	ldr	ip, [r4]
  5ee1a4:	e1a00004 	mov	r0, r4
  5ee1a8:	e1a01006 	mov	r1, r6
  5ee1ac:	e1a0e00f 	mov	lr, pc
  5ee1b0:	e59cf014 	ldr	pc, [ip, #20]
  5ee1b4:	e2855008 	add	r5, r5, #8	; 0x8
  5ee1b8:	e1a00006 	mov	r0, r6
  5ee1bc:	eb009ff7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee1c0:	e59d1004 	ldr	r1, [sp, #4]
  5ee1c4:	e1a00005 	mov	r0, r5
  5ee1c8:	ebfd69d6 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee1cc:	e1a00005 	mov	r0, r5
  5ee1d0:	eb00a743 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee1d4:	e59d2004 	ldr	r2, [sp, #4]
  5ee1d8:	e3a03000 	mov	r3, #0	; 0x0
  5ee1dc:	e1a01000 	mov	r1, r0
  5ee1e0:	e1a00004 	mov	r0, r4
  5ee1e4:	ebf6848d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee1e8:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee1ec:	e8bd8070 	pop	{r4, r5, r6, pc}
