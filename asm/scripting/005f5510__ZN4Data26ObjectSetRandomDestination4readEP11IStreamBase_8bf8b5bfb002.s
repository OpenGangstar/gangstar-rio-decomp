/* _ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase
 * Data::ObjectSetRandomDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 333
 * Address: 0x005f5510  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetRandomDestination
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 333
 * Status: analysis listing
 */

005f5510 <_ZN4Data26ObjectSetRandomDestination4readEP11IStreamBase>:
  5f5510:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f5514:	e2807004 	add	r7, r0, #4	; 0x4
  5f5518:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f551c:	e1a04001 	mov	r4, r1
  5f5520:	e591c000 	ldr	ip, [r1]
  5f5524:	e3a02004 	mov	r2, #4	; 0x4
  5f5528:	e3a03000 	mov	r3, #0	; 0x0
  5f552c:	e1a06000 	mov	r6, r0
  5f5530:	e1a00001 	mov	r0, r1
  5f5534:	e1a01007 	mov	r1, r7
  5f5538:	e1a0e00f 	mov	lr, pc
  5f553c:	e59cf014 	ldr	pc, [ip, #20]
  5f5540:	e28d5004 	add	r5, sp, #4	; 0x4
  5f5544:	e1a00007 	mov	r0, r7
  5f5548:	e2866008 	add	r6, r6, #8	; 0x8
  5f554c:	ebfd4a9d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5550:	e3a02004 	mov	r2, #4	; 0x4
  5f5554:	e3a03000 	mov	r3, #0	; 0x0
  5f5558:	e594c000 	ldr	ip, [r4]
  5f555c:	e1a00004 	mov	r0, r4
  5f5560:	e1a01005 	mov	r1, r5
  5f5564:	e1a0e00f 	mov	lr, pc
  5f5568:	e59cf014 	ldr	pc, [ip, #20]
  5f556c:	e1a00005 	mov	r0, r5
  5f5570:	eb00830a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5574:	e59d1004 	ldr	r1, [sp, #4]
  5f5578:	e1a00006 	mov	r0, r6
  5f557c:	ebfd4ce9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5580:	e1a00006 	mov	r0, r6
  5f5584:	eb008a56 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5588:	e59d2004 	ldr	r2, [sp, #4]
  5f558c:	e3a03000 	mov	r3, #0	; 0x0
  5f5590:	e1a01000 	mov	r1, r0
  5f5594:	e1a00004 	mov	r0, r4
  5f5598:	ebf667a0 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f559c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f55a0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
