/* _ZN4Data13TrainSetSpeed4readEP11IStreamBase
 * Data::TrainSetSpeed::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30058
 * Address: 0x005f98c4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TrainSetSpeed
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30058
 * Status: analysis listing
 */

005f98c4 <_ZN4Data13TrainSetSpeed4readEP11IStreamBase>:
  5f98c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f98c8:	e2807004 	add	r7, r0, #4	; 0x4
  5f98cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f98d0:	e1a04001 	mov	r4, r1
  5f98d4:	e591c000 	ldr	ip, [r1]
  5f98d8:	e1a05000 	mov	r5, r0
  5f98dc:	e3a02004 	mov	r2, #4	; 0x4
  5f98e0:	e3a03000 	mov	r3, #0	; 0x0
  5f98e4:	e1a00001 	mov	r0, r1
  5f98e8:	e1a01007 	mov	r1, r7
  5f98ec:	e1a0e00f 	mov	lr, pc
  5f98f0:	e59cf014 	ldr	pc, [ip, #20]
  5f98f4:	e2856008 	add	r6, r5, #8	; 0x8
  5f98f8:	e1a00007 	mov	r0, r7
  5f98fc:	e28d7004 	add	r7, sp, #4	; 0x4
  5f9900:	ebfd39b0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9904:	e594c000 	ldr	ip, [r4]
  5f9908:	e3a02004 	mov	r2, #4	; 0x4
  5f990c:	e3a03000 	mov	r3, #0	; 0x0
  5f9910:	e1a00004 	mov	r0, r4
  5f9914:	e1a01006 	mov	r1, r6
  5f9918:	e1a0e00f 	mov	lr, pc
  5f991c:	e59cf014 	ldr	pc, [ip, #20]
  5f9920:	e1a00006 	mov	r0, r6
  5f9924:	ebfd39a7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9928:	e3a02004 	mov	r2, #4	; 0x4
  5f992c:	e3a03000 	mov	r3, #0	; 0x0
  5f9930:	e594c000 	ldr	ip, [r4]
  5f9934:	e1a00004 	mov	r0, r4
  5f9938:	e1a01007 	mov	r1, r7
  5f993c:	e1a0e00f 	mov	lr, pc
  5f9940:	e59cf014 	ldr	pc, [ip, #20]
  5f9944:	e285500c 	add	r5, r5, #12	; 0xc
  5f9948:	e1a00007 	mov	r0, r7
  5f994c:	eb007213 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f9950:	e59d1004 	ldr	r1, [sp, #4]
  5f9954:	e1a00005 	mov	r0, r5
  5f9958:	ebfd3bf2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f995c:	e1a00005 	mov	r0, r5
  5f9960:	eb00795f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f9964:	e59d2004 	ldr	r2, [sp, #4]
  5f9968:	e3a03000 	mov	r3, #0	; 0x0
  5f996c:	e1a01000 	mov	r1, r0
  5f9970:	e1a00004 	mov	r0, r4
  5f9974:	ebf656a9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f9978:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f997c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
