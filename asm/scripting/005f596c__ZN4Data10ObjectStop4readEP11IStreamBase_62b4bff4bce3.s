/* _ZN4Data10ObjectStop4readEP11IStreamBase
 * Data::ObjectStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20791
 * Address: 0x005f596c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20791
 * Status: analysis listing
 */

005f596c <_ZN4Data10ObjectStop4readEP11IStreamBase>:
  5f596c:	e92d4070 	push	{r4, r5, r6, lr}
  5f5970:	e1a04001 	mov	r4, r1
  5f5974:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f5978:	e2801004 	add	r1, r0, #4	; 0x4
  5f597c:	e3a03000 	mov	r3, #0	; 0x0
  5f5980:	e1a05000 	mov	r5, r0
  5f5984:	e594c000 	ldr	ip, [r4]
  5f5988:	e1a00004 	mov	r0, r4
  5f598c:	e3a02004 	mov	r2, #4	; 0x4
  5f5990:	e1a0e00f 	mov	lr, pc
  5f5994:	e59cf014 	ldr	pc, [ip, #20]
  5f5998:	e3a03001 	mov	r3, #1	; 0x1
  5f599c:	e3530000 	cmp	r3, #0	; 0x0
  5f59a0:	e58d3000 	str	r3, [sp]
  5f59a4:	1a00000f 	bne	5f59e8 <_ZN4Data10ObjectStop4readEP11IStreamBase+0x7c>
  5f59a8:	e2853005 	add	r3, r5, #5	; 0x5
  5f59ac:	e2852006 	add	r2, r5, #6	; 0x6
  5f59b0:	e5d20001 	ldrb	r0, [r2, #1]
  5f59b4:	e1530002 	cmp	r3, r2
  5f59b8:	e5531001 	ldrb	r1, [r3, #-1]
  5f59bc:	e0201001 	eor	r1, r0, r1
  5f59c0:	e5431001 	strb	r1, [r3, #-1]
  5f59c4:	e5d20001 	ldrb	r0, [r2, #1]
  5f59c8:	e0211000 	eor	r1, r1, r0
  5f59cc:	e5c21001 	strb	r1, [r2, #1]
  5f59d0:	e5530001 	ldrb	r0, [r3, #-1]
  5f59d4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f59d8:	e0211000 	eor	r1, r1, r0
  5f59dc:	e5431001 	strb	r1, [r3, #-1]
  5f59e0:	e2833001 	add	r3, r3, #1	; 0x1
  5f59e4:	3afffff1 	bcc	5f59b0 <_ZN4Data10ObjectStop4readEP11IStreamBase+0x44>
  5f59e8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f59ec:	e3a02004 	mov	r2, #4	; 0x4
  5f59f0:	e3a03000 	mov	r3, #0	; 0x0
  5f59f4:	e594c000 	ldr	ip, [r4]
  5f59f8:	e1a00004 	mov	r0, r4
  5f59fc:	e1a01006 	mov	r1, r6
  5f5a00:	e1a0e00f 	mov	lr, pc
  5f5a04:	e59cf014 	ldr	pc, [ip, #20]
  5f5a08:	e2855008 	add	r5, r5, #8	; 0x8
  5f5a0c:	e1a00006 	mov	r0, r6
  5f5a10:	eb0081e2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5a14:	e59d1004 	ldr	r1, [sp, #4]
  5f5a18:	e1a00005 	mov	r0, r5
  5f5a1c:	ebfd4bc1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5a20:	e1a00005 	mov	r0, r5
  5f5a24:	eb00892e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5a28:	e59d2004 	ldr	r2, [sp, #4]
  5f5a2c:	e3a03000 	mov	r3, #0	; 0x0
  5f5a30:	e1a01000 	mov	r1, r0
  5f5a34:	e1a00004 	mov	r0, r4
  5f5a38:	ebf66678 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5a3c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f5a40:	e8bd8070 	pop	{r4, r5, r6, pc}
