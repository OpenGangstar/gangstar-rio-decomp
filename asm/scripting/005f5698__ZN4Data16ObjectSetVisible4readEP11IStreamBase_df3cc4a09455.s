/* _ZN4Data16ObjectSetVisible4readEP11IStreamBase
 * Data::ObjectSetVisible::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25618
 * Address: 0x005f5698  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetVisible
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25618
 * Status: analysis listing
 */

005f5698 <_ZN4Data16ObjectSetVisible4readEP11IStreamBase>:
  5f5698:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f569c:	e2807004 	add	r7, r0, #4	; 0x4
  5f56a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f56a4:	e1a04001 	mov	r4, r1
  5f56a8:	e1a05000 	mov	r5, r0
  5f56ac:	e591c000 	ldr	ip, [r1]
  5f56b0:	e3a02004 	mov	r2, #4	; 0x4
  5f56b4:	e3a03000 	mov	r3, #0	; 0x0
  5f56b8:	e1a00001 	mov	r0, r1
  5f56bc:	e1a01007 	mov	r1, r7
  5f56c0:	e1a0e00f 	mov	lr, pc
  5f56c4:	e59cf014 	ldr	pc, [ip, #20]
  5f56c8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f56cc:	e1a00007 	mov	r0, r7
  5f56d0:	e2857008 	add	r7, r5, #8	; 0x8
  5f56d4:	ebfd4a3b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f56d8:	e594c000 	ldr	ip, [r4]
  5f56dc:	e3a02004 	mov	r2, #4	; 0x4
  5f56e0:	e3a03000 	mov	r3, #0	; 0x0
  5f56e4:	e1a00004 	mov	r0, r4
  5f56e8:	e1a01006 	mov	r1, r6
  5f56ec:	e1a0e00f 	mov	lr, pc
  5f56f0:	e59cf014 	ldr	pc, [ip, #20]
  5f56f4:	e1a00006 	mov	r0, r6
  5f56f8:	eb0082a8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f56fc:	e59d1004 	ldr	r1, [sp, #4]
  5f5700:	e1a00007 	mov	r0, r7
  5f5704:	ebfd4c87 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5708:	e1a00007 	mov	r0, r7
  5f570c:	eb0089f4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5710:	e59d2004 	ldr	r2, [sp, #4]
  5f5714:	e3a03000 	mov	r3, #0	; 0x0
  5f5718:	e1a01000 	mov	r1, r0
  5f571c:	e1a00004 	mov	r0, r4
  5f5720:	ebf6673e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5724:	e1a00004 	mov	r0, r4
  5f5728:	e285100c 	add	r1, r5, #12	; 0xc
  5f572c:	e594c000 	ldr	ip, [r4]
  5f5730:	e3a02001 	mov	r2, #1	; 0x1
  5f5734:	e3a03000 	mov	r3, #0	; 0x0
  5f5738:	e1a0e00f 	mov	lr, pc
  5f573c:	e59cf014 	ldr	pc, [ip, #20]
  5f5740:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5744:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
