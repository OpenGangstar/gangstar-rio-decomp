/* _ZN4Data12PlayerSwitch4readEP11IStreamBase
 * Data::PlayerSwitch::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20410
 * Address: 0x005f61d4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerSwitch
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20410
 * Status: analysis listing
 */

005f61d4 <_ZN4Data12PlayerSwitch4readEP11IStreamBase>:
  5f61d4:	e92d4070 	push	{r4, r5, r6, lr}
  5f61d8:	e1a04001 	mov	r4, r1
  5f61dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f61e0:	e2801004 	add	r1, r0, #4	; 0x4
  5f61e4:	e3a03000 	mov	r3, #0	; 0x0
  5f61e8:	e1a05000 	mov	r5, r0
  5f61ec:	e594c000 	ldr	ip, [r4]
  5f61f0:	e1a00004 	mov	r0, r4
  5f61f4:	e3a02004 	mov	r2, #4	; 0x4
  5f61f8:	e1a0e00f 	mov	lr, pc
  5f61fc:	e59cf014 	ldr	pc, [ip, #20]
  5f6200:	e3a03001 	mov	r3, #1	; 0x1
  5f6204:	e3530000 	cmp	r3, #0	; 0x0
  5f6208:	e58d3000 	str	r3, [sp]
  5f620c:	1a00000f 	bne	5f6250 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x7c>
  5f6210:	e2853005 	add	r3, r5, #5	; 0x5
  5f6214:	e2852006 	add	r2, r5, #6	; 0x6
  5f6218:	e5d20001 	ldrb	r0, [r2, #1]
  5f621c:	e1530002 	cmp	r3, r2
  5f6220:	e5531001 	ldrb	r1, [r3, #-1]
  5f6224:	e0201001 	eor	r1, r0, r1
  5f6228:	e5431001 	strb	r1, [r3, #-1]
  5f622c:	e5d20001 	ldrb	r0, [r2, #1]
  5f6230:	e0211000 	eor	r1, r1, r0
  5f6234:	e5c21001 	strb	r1, [r2, #1]
  5f6238:	e5530001 	ldrb	r0, [r3, #-1]
  5f623c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6240:	e0211000 	eor	r1, r1, r0
  5f6244:	e5431001 	strb	r1, [r3, #-1]
  5f6248:	e2833001 	add	r3, r3, #1	; 0x1
  5f624c:	3afffff1 	bcc	5f6218 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x44>
  5f6250:	e28d6004 	add	r6, sp, #4	; 0x4
  5f6254:	e3a02004 	mov	r2, #4	; 0x4
  5f6258:	e3a03000 	mov	r3, #0	; 0x0
  5f625c:	e594c000 	ldr	ip, [r4]
  5f6260:	e1a00004 	mov	r0, r4
  5f6264:	e1a01006 	mov	r1, r6
  5f6268:	e1a0e00f 	mov	lr, pc
  5f626c:	e59cf014 	ldr	pc, [ip, #20]
  5f6270:	e2855008 	add	r5, r5, #8	; 0x8
  5f6274:	e1a00006 	mov	r0, r6
  5f6278:	eb007fc8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f627c:	e59d1004 	ldr	r1, [sp, #4]
  5f6280:	e1a00005 	mov	r0, r5
  5f6284:	ebfd49a7 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6288:	e1a00005 	mov	r0, r5
  5f628c:	eb008714 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f6290:	e59d2004 	ldr	r2, [sp, #4]
  5f6294:	e3a03000 	mov	r3, #0	; 0x0
  5f6298:	e1a01000 	mov	r1, r0
  5f629c:	e1a00004 	mov	r0, r4
  5f62a0:	ebf6645e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f62a4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f62a8:	e8bd8070 	pop	{r4, r5, r6, pc}
