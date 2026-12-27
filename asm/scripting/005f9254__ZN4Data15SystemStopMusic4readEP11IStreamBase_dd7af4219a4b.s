/* _ZN4Data15SystemStopMusic4readEP11IStreamBase
 * Data::SystemStopMusic::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27852
 * Address: 0x005f9254  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemStopMusic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27852
 * Status: analysis listing
 */

005f9254 <_ZN4Data15SystemStopMusic4readEP11IStreamBase>:
  5f9254:	e92d4070 	push	{r4, r5, r6, lr}
  5f9258:	e1a04001 	mov	r4, r1
  5f925c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9260:	e2801004 	add	r1, r0, #4	; 0x4
  5f9264:	e3a03000 	mov	r3, #0	; 0x0
  5f9268:	e1a05000 	mov	r5, r0
  5f926c:	e594c000 	ldr	ip, [r4]
  5f9270:	e1a00004 	mov	r0, r4
  5f9274:	e3a02004 	mov	r2, #4	; 0x4
  5f9278:	e1a0e00f 	mov	lr, pc
  5f927c:	e59cf014 	ldr	pc, [ip, #20]
  5f9280:	e3a03001 	mov	r3, #1	; 0x1
  5f9284:	e3530000 	cmp	r3, #0	; 0x0
  5f9288:	e58d3000 	str	r3, [sp]
  5f928c:	1a00000f 	bne	5f92d0 <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x7c>
  5f9290:	e2853005 	add	r3, r5, #5	; 0x5
  5f9294:	e2852006 	add	r2, r5, #6	; 0x6
  5f9298:	e5d20001 	ldrb	r0, [r2, #1]
  5f929c:	e1530002 	cmp	r3, r2
  5f92a0:	e5531001 	ldrb	r1, [r3, #-1]
  5f92a4:	e0201001 	eor	r1, r0, r1
  5f92a8:	e5431001 	strb	r1, [r3, #-1]
  5f92ac:	e5d20001 	ldrb	r0, [r2, #1]
  5f92b0:	e0211000 	eor	r1, r1, r0
  5f92b4:	e5c21001 	strb	r1, [r2, #1]
  5f92b8:	e5530001 	ldrb	r0, [r3, #-1]
  5f92bc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f92c0:	e0211000 	eor	r1, r1, r0
  5f92c4:	e5431001 	strb	r1, [r3, #-1]
  5f92c8:	e2833001 	add	r3, r3, #1	; 0x1
  5f92cc:	3afffff1 	bcc	5f9298 <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x44>
  5f92d0:	e28d6004 	add	r6, sp, #4	; 0x4
  5f92d4:	e3a02004 	mov	r2, #4	; 0x4
  5f92d8:	e3a03000 	mov	r3, #0	; 0x0
  5f92dc:	e594c000 	ldr	ip, [r4]
  5f92e0:	e1a00004 	mov	r0, r4
  5f92e4:	e1a01006 	mov	r1, r6
  5f92e8:	e1a0e00f 	mov	lr, pc
  5f92ec:	e59cf014 	ldr	pc, [ip, #20]
  5f92f0:	e2855008 	add	r5, r5, #8	; 0x8
  5f92f4:	e1a00006 	mov	r0, r6
  5f92f8:	eb0073a8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f92fc:	e59d1004 	ldr	r1, [sp, #4]
  5f9300:	e1a00005 	mov	r0, r5
  5f9304:	ebfd3d87 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f9308:	e1a00005 	mov	r0, r5
  5f930c:	eb007af4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f9310:	e59d2004 	ldr	r2, [sp, #4]
  5f9314:	e3a03000 	mov	r3, #0	; 0x0
  5f9318:	e1a01000 	mov	r1, r0
  5f931c:	e1a00004 	mov	r0, r4
  5f9320:	ebf6583e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f9324:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9328:	e8bd8070 	pop	{r4, r5, r6, pc}
