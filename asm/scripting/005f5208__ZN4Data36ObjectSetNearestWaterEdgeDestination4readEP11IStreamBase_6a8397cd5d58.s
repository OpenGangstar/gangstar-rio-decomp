/* _ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase
 * Data::ObjectSetNearestWaterEdgeDestination::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3022
 * Address: 0x005f5208  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetNearestWaterEdgeDestination
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3022
 * Status: analysis listing
 */

005f5208 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase>:
  5f5208:	e92d4070 	push	{r4, r5, r6, lr}
  5f520c:	e1a04001 	mov	r4, r1
  5f5210:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f5214:	e2801004 	add	r1, r0, #4	; 0x4
  5f5218:	e3a03000 	mov	r3, #0	; 0x0
  5f521c:	e1a05000 	mov	r5, r0
  5f5220:	e594c000 	ldr	ip, [r4]
  5f5224:	e1a00004 	mov	r0, r4
  5f5228:	e3a02004 	mov	r2, #4	; 0x4
  5f522c:	e1a0e00f 	mov	lr, pc
  5f5230:	e59cf014 	ldr	pc, [ip, #20]
  5f5234:	e3a03001 	mov	r3, #1	; 0x1
  5f5238:	e3530000 	cmp	r3, #0	; 0x0
  5f523c:	e58d3000 	str	r3, [sp]
  5f5240:	1a00000f 	bne	5f5284 <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x7c>
  5f5244:	e2853005 	add	r3, r5, #5	; 0x5
  5f5248:	e2852006 	add	r2, r5, #6	; 0x6
  5f524c:	e5d20001 	ldrb	r0, [r2, #1]
  5f5250:	e1530002 	cmp	r3, r2
  5f5254:	e5531001 	ldrb	r1, [r3, #-1]
  5f5258:	e0201001 	eor	r1, r0, r1
  5f525c:	e5431001 	strb	r1, [r3, #-1]
  5f5260:	e5d20001 	ldrb	r0, [r2, #1]
  5f5264:	e0211000 	eor	r1, r1, r0
  5f5268:	e5c21001 	strb	r1, [r2, #1]
  5f526c:	e5530001 	ldrb	r0, [r3, #-1]
  5f5270:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5274:	e0211000 	eor	r1, r1, r0
  5f5278:	e5431001 	strb	r1, [r3, #-1]
  5f527c:	e2833001 	add	r3, r3, #1	; 0x1
  5f5280:	3afffff1 	bcc	5f524c <_ZN4Data36ObjectSetNearestWaterEdgeDestination4readEP11IStreamBase+0x44>
  5f5284:	e28d6004 	add	r6, sp, #4	; 0x4
  5f5288:	e3a02004 	mov	r2, #4	; 0x4
  5f528c:	e3a03000 	mov	r3, #0	; 0x0
  5f5290:	e594c000 	ldr	ip, [r4]
  5f5294:	e1a00004 	mov	r0, r4
  5f5298:	e1a01006 	mov	r1, r6
  5f529c:	e1a0e00f 	mov	lr, pc
  5f52a0:	e59cf014 	ldr	pc, [ip, #20]
  5f52a4:	e2855008 	add	r5, r5, #8	; 0x8
  5f52a8:	e1a00006 	mov	r0, r6
  5f52ac:	eb0083bb 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f52b0:	e59d1004 	ldr	r1, [sp, #4]
  5f52b4:	e1a00005 	mov	r0, r5
  5f52b8:	ebfd4d9a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f52bc:	e1a00005 	mov	r0, r5
  5f52c0:	eb008b07 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f52c4:	e59d2004 	ldr	r2, [sp, #4]
  5f52c8:	e3a03000 	mov	r3, #0	; 0x0
  5f52cc:	e1a01000 	mov	r1, r0
  5f52d0:	e1a00004 	mov	r0, r4
  5f52d4:	ebf66851 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f52d8:	e28dd008 	add	sp, sp, #8	; 0x8
  5f52dc:	e8bd8070 	pop	{r4, r5, r6, pc}
