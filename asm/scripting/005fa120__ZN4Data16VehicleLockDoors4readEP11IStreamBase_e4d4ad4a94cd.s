/* _ZN4Data16VehicleLockDoors4readEP11IStreamBase
 * Data::VehicleLockDoors::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1396
 * Address: 0x005fa120  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleLockDoors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1396
 * Status: analysis listing
 */

005fa120 <_ZN4Data16VehicleLockDoors4readEP11IStreamBase>:
  5fa120:	e92d4070 	push	{r4, r5, r6, lr}
  5fa124:	e1a04001 	mov	r4, r1
  5fa128:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fa12c:	e2801004 	add	r1, r0, #4	; 0x4
  5fa130:	e3a03000 	mov	r3, #0	; 0x0
  5fa134:	e1a05000 	mov	r5, r0
  5fa138:	e594c000 	ldr	ip, [r4]
  5fa13c:	e1a00004 	mov	r0, r4
  5fa140:	e3a02004 	mov	r2, #4	; 0x4
  5fa144:	e1a0e00f 	mov	lr, pc
  5fa148:	e59cf014 	ldr	pc, [ip, #20]
  5fa14c:	e3a03001 	mov	r3, #1	; 0x1
  5fa150:	e3530000 	cmp	r3, #0	; 0x0
  5fa154:	e58d3000 	str	r3, [sp]
  5fa158:	1a00000f 	bne	5fa19c <_ZN4Data16VehicleLockDoors4readEP11IStreamBase+0x7c>
  5fa15c:	e2853005 	add	r3, r5, #5	; 0x5
  5fa160:	e2852006 	add	r2, r5, #6	; 0x6
  5fa164:	e5d20001 	ldrb	r0, [r2, #1]
  5fa168:	e1530002 	cmp	r3, r2
  5fa16c:	e5531001 	ldrb	r1, [r3, #-1]
  5fa170:	e0201001 	eor	r1, r0, r1
  5fa174:	e5431001 	strb	r1, [r3, #-1]
  5fa178:	e5d20001 	ldrb	r0, [r2, #1]
  5fa17c:	e0211000 	eor	r1, r1, r0
  5fa180:	e5c21001 	strb	r1, [r2, #1]
  5fa184:	e5530001 	ldrb	r0, [r3, #-1]
  5fa188:	e2422001 	sub	r2, r2, #1	; 0x1
  5fa18c:	e0211000 	eor	r1, r1, r0
  5fa190:	e5431001 	strb	r1, [r3, #-1]
  5fa194:	e2833001 	add	r3, r3, #1	; 0x1
  5fa198:	3afffff1 	bcc	5fa164 <_ZN4Data16VehicleLockDoors4readEP11IStreamBase+0x44>
  5fa19c:	e28d6004 	add	r6, sp, #4	; 0x4
  5fa1a0:	e3a02004 	mov	r2, #4	; 0x4
  5fa1a4:	e3a03000 	mov	r3, #0	; 0x0
  5fa1a8:	e594c000 	ldr	ip, [r4]
  5fa1ac:	e1a00004 	mov	r0, r4
  5fa1b0:	e1a01006 	mov	r1, r6
  5fa1b4:	e1a0e00f 	mov	lr, pc
  5fa1b8:	e59cf014 	ldr	pc, [ip, #20]
  5fa1bc:	e2855008 	add	r5, r5, #8	; 0x8
  5fa1c0:	e1a00006 	mov	r0, r6
  5fa1c4:	eb006ff5 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5fa1c8:	e59d1004 	ldr	r1, [sp, #4]
  5fa1cc:	e1a00005 	mov	r0, r5
  5fa1d0:	ebfd39d4 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5fa1d4:	e1a00005 	mov	r0, r5
  5fa1d8:	eb007741 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5fa1dc:	e59d2004 	ldr	r2, [sp, #4]
  5fa1e0:	e3a03000 	mov	r3, #0	; 0x0
  5fa1e4:	e1a01000 	mov	r1, r0
  5fa1e8:	e1a00004 	mov	r0, r4
  5fa1ec:	ebf6548b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5fa1f0:	e28dd008 	add	sp, sp, #8	; 0x8
  5fa1f4:	e8bd8070 	pop	{r4, r5, r6, pc}
