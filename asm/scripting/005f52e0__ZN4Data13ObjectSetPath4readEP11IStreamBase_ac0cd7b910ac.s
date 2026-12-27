/* _ZN4Data13ObjectSetPath4readEP11IStreamBase
 * Data::ObjectSetPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34992
 * Address: 0x005f52e0  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetPath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34992
 * Status: analysis listing
 */

005f52e0 <_ZN4Data13ObjectSetPath4readEP11IStreamBase>:
  5f52e0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f52e4:	e2807004 	add	r7, r0, #4	; 0x4
  5f52e8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f52ec:	e1a04001 	mov	r4, r1
  5f52f0:	e1a05000 	mov	r5, r0
  5f52f4:	e591c000 	ldr	ip, [r1]
  5f52f8:	e3a02004 	mov	r2, #4	; 0x4
  5f52fc:	e3a03000 	mov	r3, #0	; 0x0
  5f5300:	e1a00001 	mov	r0, r1
  5f5304:	e1a01007 	mov	r1, r7
  5f5308:	e1a0e00f 	mov	lr, pc
  5f530c:	e59cf014 	ldr	pc, [ip, #20]
  5f5310:	e1a00007 	mov	r0, r7
  5f5314:	ebfd4b2b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5318:	e28d6004 	add	r6, sp, #4	; 0x4
  5f531c:	e594c000 	ldr	ip, [r4]
  5f5320:	e3a02001 	mov	r2, #1	; 0x1
  5f5324:	e3a03000 	mov	r3, #0	; 0x0
  5f5328:	e1a00004 	mov	r0, r4
  5f532c:	e2851008 	add	r1, r5, #8	; 0x8
  5f5330:	e285700c 	add	r7, r5, #12	; 0xc
  5f5334:	e1a0e00f 	mov	lr, pc
  5f5338:	e59cf014 	ldr	pc, [ip, #20]
  5f533c:	e594c000 	ldr	ip, [r4]
  5f5340:	e3a02004 	mov	r2, #4	; 0x4
  5f5344:	e3a03000 	mov	r3, #0	; 0x0
  5f5348:	e1a00004 	mov	r0, r4
  5f534c:	e1a01006 	mov	r1, r6
  5f5350:	e1a0e00f 	mov	lr, pc
  5f5354:	e59cf014 	ldr	pc, [ip, #20]
  5f5358:	e1a00006 	mov	r0, r6
  5f535c:	eb00838f 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5360:	e59d1004 	ldr	r1, [sp, #4]
  5f5364:	e1a00007 	mov	r0, r7
  5f5368:	e3a08000 	mov	r8, #0	; 0x0
  5f536c:	ebfd4d6d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5370:	e1a00007 	mov	r0, r7
  5f5374:	eb008ada 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5378:	e59d2004 	ldr	r2, [sp, #4]
  5f537c:	e1a03008 	mov	r3, r8
  5f5380:	e2855010 	add	r5, r5, #16	; 0x10
  5f5384:	e1a0600d 	mov	r6, sp
  5f5388:	e1a01000 	mov	r1, r0
  5f538c:	e1a00004 	mov	r0, r4
  5f5390:	ebf66822 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5394:	e3a02004 	mov	r2, #4	; 0x4
  5f5398:	e3a03000 	mov	r3, #0	; 0x0
  5f539c:	e594c000 	ldr	ip, [r4]
  5f53a0:	e1a00004 	mov	r0, r4
  5f53a4:	e1a0100d 	mov	r1, sp
  5f53a8:	e1a0e00f 	mov	lr, pc
  5f53ac:	e59cf014 	ldr	pc, [ip, #20]
  5f53b0:	e1a0000d 	mov	r0, sp
  5f53b4:	eb008379 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f53b8:	e59d1000 	ldr	r1, [sp]
  5f53bc:	e1a00005 	mov	r0, r5
  5f53c0:	ebfd4d58 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f53c4:	e1a00005 	mov	r0, r5
  5f53c8:	eb008ac5 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f53cc:	e1a03008 	mov	r3, r8
  5f53d0:	e59d2000 	ldr	r2, [sp]
  5f53d4:	e1a01000 	mov	r1, r0
  5f53d8:	e1a00004 	mov	r0, r4
  5f53dc:	ebf6680f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f53e0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f53e4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
