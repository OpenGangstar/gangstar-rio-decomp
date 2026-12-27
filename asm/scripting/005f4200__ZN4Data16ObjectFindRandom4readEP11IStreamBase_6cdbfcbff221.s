/* _ZN4Data16ObjectFindRandom4readEP11IStreamBase
 * Data::ObjectFindRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13051
 * Address: 0x005f4200  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectFindRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13051
 * Status: analysis listing
 */

005f4200 <_ZN4Data16ObjectFindRandom4readEP11IStreamBase>:
  5f4200:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4204:	e1a04001 	mov	r4, r1
  5f4208:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f420c:	e2801004 	add	r1, r0, #4	; 0x4
  5f4210:	e3a03000 	mov	r3, #0	; 0x0
  5f4214:	e1a05000 	mov	r5, r0
  5f4218:	e594c000 	ldr	ip, [r4]
  5f421c:	e1a00004 	mov	r0, r4
  5f4220:	e3a02004 	mov	r2, #4	; 0x4
  5f4224:	e1a0e00f 	mov	lr, pc
  5f4228:	e59cf014 	ldr	pc, [ip, #20]
  5f422c:	e3a03001 	mov	r3, #1	; 0x1
  5f4230:	e3530000 	cmp	r3, #0	; 0x0
  5f4234:	e58d3004 	str	r3, [sp, #4]
  5f4238:	1a00000f 	bne	5f427c <_ZN4Data16ObjectFindRandom4readEP11IStreamBase+0x7c>
  5f423c:	e2853005 	add	r3, r5, #5	; 0x5
  5f4240:	e2852006 	add	r2, r5, #6	; 0x6
  5f4244:	e5d20001 	ldrb	r0, [r2, #1]
  5f4248:	e1530002 	cmp	r3, r2
  5f424c:	e5531001 	ldrb	r1, [r3, #-1]
  5f4250:	e0201001 	eor	r1, r0, r1
  5f4254:	e5431001 	strb	r1, [r3, #-1]
  5f4258:	e5d20001 	ldrb	r0, [r2, #1]
  5f425c:	e0211000 	eor	r1, r1, r0
  5f4260:	e5c21001 	strb	r1, [r2, #1]
  5f4264:	e5530001 	ldrb	r0, [r3, #-1]
  5f4268:	e2422001 	sub	r2, r2, #1	; 0x1
  5f426c:	e0211000 	eor	r1, r1, r0
  5f4270:	e5431001 	strb	r1, [r3, #-1]
  5f4274:	e2833001 	add	r3, r3, #1	; 0x1
  5f4278:	3afffff1 	bcc	5f4244 <_ZN4Data16ObjectFindRandom4readEP11IStreamBase+0x44>
  5f427c:	e28d700c 	add	r7, sp, #12	; 0xc
  5f4280:	e594c000 	ldr	ip, [r4]
  5f4284:	e3a02004 	mov	r2, #4	; 0x4
  5f4288:	e3a03000 	mov	r3, #0	; 0x0
  5f428c:	e1a00004 	mov	r0, r4
  5f4290:	e1a01007 	mov	r1, r7
  5f4294:	e1a0e00f 	mov	lr, pc
  5f4298:	e59cf014 	ldr	pc, [ip, #20]
  5f429c:	e2856008 	add	r6, r5, #8	; 0x8
  5f42a0:	e1a00007 	mov	r0, r7
  5f42a4:	e285700c 	add	r7, r5, #12	; 0xc
  5f42a8:	eb0087bc 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f42ac:	e59d100c 	ldr	r1, [sp, #12]
  5f42b0:	e1a00006 	mov	r0, r6
  5f42b4:	ebfd519b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f42b8:	e1a00006 	mov	r0, r6
  5f42bc:	eb008f08 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f42c0:	e59d200c 	ldr	r2, [sp, #12]
  5f42c4:	e3a03000 	mov	r3, #0	; 0x0
  5f42c8:	e28d6008 	add	r6, sp, #8	; 0x8
  5f42cc:	e1a01000 	mov	r1, r0
  5f42d0:	e1a00004 	mov	r0, r4
  5f42d4:	ebf66c51 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f42d8:	e594c000 	ldr	ip, [r4]
  5f42dc:	e3a02004 	mov	r2, #4	; 0x4
  5f42e0:	e3a03000 	mov	r3, #0	; 0x0
  5f42e4:	e1a00004 	mov	r0, r4
  5f42e8:	e1a01007 	mov	r1, r7
  5f42ec:	e1a0e00f 	mov	lr, pc
  5f42f0:	e59cf014 	ldr	pc, [ip, #20]
  5f42f4:	e1a00007 	mov	r0, r7
  5f42f8:	ebfd4f32 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f42fc:	e594c000 	ldr	ip, [r4]
  5f4300:	e3a02004 	mov	r2, #4	; 0x4
  5f4304:	e3a03000 	mov	r3, #0	; 0x0
  5f4308:	e1a00004 	mov	r0, r4
  5f430c:	e1a01006 	mov	r1, r6
  5f4310:	e1a0e00f 	mov	lr, pc
  5f4314:	e59cf014 	ldr	pc, [ip, #20]
  5f4318:	e2857010 	add	r7, r5, #16	; 0x10
  5f431c:	e1a00006 	mov	r0, r6
  5f4320:	e2855014 	add	r5, r5, #20	; 0x14
  5f4324:	eb00879d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4328:	e59d1008 	ldr	r1, [sp, #8]
  5f432c:	e1a00007 	mov	r0, r7
  5f4330:	ebfd517c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4334:	e1a00007 	mov	r0, r7
  5f4338:	eb008ee9 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f433c:	e59d2008 	ldr	r2, [sp, #8]
  5f4340:	e3a03000 	mov	r3, #0	; 0x0
  5f4344:	e1a01000 	mov	r1, r0
  5f4348:	e1a00004 	mov	r0, r4
  5f434c:	ebf66c33 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4350:	e1a00004 	mov	r0, r4
  5f4354:	e594c000 	ldr	ip, [r4]
  5f4358:	e1a01005 	mov	r1, r5
  5f435c:	e3a02004 	mov	r2, #4	; 0x4
  5f4360:	e3a03000 	mov	r3, #0	; 0x0
  5f4364:	e1a0e00f 	mov	lr, pc
  5f4368:	e59cf014 	ldr	pc, [ip, #20]
  5f436c:	e1a00005 	mov	r0, r5
  5f4370:	ebfd4f14 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4374:	e28dd014 	add	sp, sp, #20	; 0x14
  5f4378:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
