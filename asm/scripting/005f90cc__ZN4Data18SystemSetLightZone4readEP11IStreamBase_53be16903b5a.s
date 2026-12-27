/* _ZN4Data18SystemSetLightZone4readEP11IStreamBase
 * Data::SystemSetLightZone::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5958
 * Address: 0x005f90cc  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemSetLightZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5958
 * Status: analysis listing
 */

005f90cc <_ZN4Data18SystemSetLightZone4readEP11IStreamBase>:
  5f90cc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f90d0:	e1a04001 	mov	r4, r1
  5f90d4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f90d8:	e2801004 	add	r1, r0, #4	; 0x4
  5f90dc:	e3a03000 	mov	r3, #0	; 0x0
  5f90e0:	e1a05000 	mov	r5, r0
  5f90e4:	e594c000 	ldr	ip, [r4]
  5f90e8:	e1a00004 	mov	r0, r4
  5f90ec:	e3a02004 	mov	r2, #4	; 0x4
  5f90f0:	e1a0e00f 	mov	lr, pc
  5f90f4:	e59cf014 	ldr	pc, [ip, #20]
  5f90f8:	e3a03001 	mov	r3, #1	; 0x1
  5f90fc:	e3530000 	cmp	r3, #0	; 0x0
  5f9100:	e58d3000 	str	r3, [sp]
  5f9104:	1a00000f 	bne	5f9148 <_ZN4Data18SystemSetLightZone4readEP11IStreamBase+0x7c>
  5f9108:	e2853005 	add	r3, r5, #5	; 0x5
  5f910c:	e2852006 	add	r2, r5, #6	; 0x6
  5f9110:	e5d20001 	ldrb	r0, [r2, #1]
  5f9114:	e1530002 	cmp	r3, r2
  5f9118:	e5531001 	ldrb	r1, [r3, #-1]
  5f911c:	e0201001 	eor	r1, r0, r1
  5f9120:	e5431001 	strb	r1, [r3, #-1]
  5f9124:	e5d20001 	ldrb	r0, [r2, #1]
  5f9128:	e0211000 	eor	r1, r1, r0
  5f912c:	e5c21001 	strb	r1, [r2, #1]
  5f9130:	e5530001 	ldrb	r0, [r3, #-1]
  5f9134:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9138:	e0211000 	eor	r1, r1, r0
  5f913c:	e5431001 	strb	r1, [r3, #-1]
  5f9140:	e2833001 	add	r3, r3, #1	; 0x1
  5f9144:	3afffff1 	bcc	5f9110 <_ZN4Data18SystemSetLightZone4readEP11IStreamBase+0x44>
  5f9148:	e2857008 	add	r7, r5, #8	; 0x8
  5f914c:	e594c000 	ldr	ip, [r4]
  5f9150:	e3a02004 	mov	r2, #4	; 0x4
  5f9154:	e3a03000 	mov	r3, #0	; 0x0
  5f9158:	e1a00004 	mov	r0, r4
  5f915c:	e1a01007 	mov	r1, r7
  5f9160:	e1a0e00f 	mov	lr, pc
  5f9164:	e59cf014 	ldr	pc, [ip, #20]
  5f9168:	e28d6004 	add	r6, sp, #4	; 0x4
  5f916c:	e1a00007 	mov	r0, r7
  5f9170:	e285500c 	add	r5, r5, #12	; 0xc
  5f9174:	ebfd3b93 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9178:	e3a02004 	mov	r2, #4	; 0x4
  5f917c:	e3a03000 	mov	r3, #0	; 0x0
  5f9180:	e594c000 	ldr	ip, [r4]
  5f9184:	e1a00004 	mov	r0, r4
  5f9188:	e1a01006 	mov	r1, r6
  5f918c:	e1a0e00f 	mov	lr, pc
  5f9190:	e59cf014 	ldr	pc, [ip, #20]
  5f9194:	e1a00006 	mov	r0, r6
  5f9198:	eb007400 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f919c:	e59d1004 	ldr	r1, [sp, #4]
  5f91a0:	e1a00005 	mov	r0, r5
  5f91a4:	ebfd3ddf 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f91a8:	e1a00005 	mov	r0, r5
  5f91ac:	eb007b4c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f91b0:	e59d2004 	ldr	r2, [sp, #4]
  5f91b4:	e3a03000 	mov	r3, #0	; 0x0
  5f91b8:	e1a01000 	mov	r1, r0
  5f91bc:	e1a00004 	mov	r0, r4
  5f91c0:	ebf65896 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f91c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f91c8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
