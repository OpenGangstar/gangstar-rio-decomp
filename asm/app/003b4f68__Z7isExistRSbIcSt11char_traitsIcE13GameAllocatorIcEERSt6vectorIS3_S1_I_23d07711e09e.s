/* _Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE
 * isExist(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&, std::vector<std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, GameAllocator<std::basic_string<char, std::char_traits<char>, GameAllocator<char> > > >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25531
 * Address: 0x003b4f68  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:isExist
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25531
 * Status: analysis listing
 */

003b4f68 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE>:
  3b4f68:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3b4f6c:	e8910500 	ldm	r1, {r8, sl}
  3b4f70:	e068a00a 	rsb	sl, r8, sl
  3b4f74:	e1a0a14a 	asr	sl, sl, #2
  3b4f78:	e35a0000 	cmp	sl, #0	; 0x0
  3b4f7c:	da000014 	ble	3b4fd4 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE+0x6c>
  3b4f80:	e5907000 	ldr	r7, [r0]
  3b4f84:	e3a04000 	mov	r4, #0	; 0x0
  3b4f88:	ea000001 	b	3b4f94 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE+0x2c>
  3b4f8c:	e154000a 	cmp	r4, sl
  3b4f90:	0a00000f 	beq	3b4fd4 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE+0x6c>
  3b4f94:	e7983104 	ldr	r3, [r8, r4, lsl #2]
  3b4f98:	e1a01007 	mov	r1, r7
  3b4f9c:	e517500c 	ldr	r5, [r7, #-12]
  3b4fa0:	e2844001 	add	r4, r4, #1	; 0x1
  3b4fa4:	e1a00003 	mov	r0, r3
  3b4fa8:	e513600c 	ldr	r6, [r3, #-12]
  3b4fac:	e1550006 	cmp	r5, r6
  3b4fb0:	31a02005 	movcc	r2, r5
  3b4fb4:	21a02006 	movcs	r2, r6
  3b4fb8:	ebfeef55 	bl	370d14 <memcmp@plt>
  3b4fbc:	e3500000 	cmp	r0, #0	; 0x0
  3b4fc0:	1afffff1 	bne	3b4f8c <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE+0x24>
  3b4fc4:	e1560005 	cmp	r6, r5
  3b4fc8:	1affffef 	bne	3b4f8c <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE+0x24>
  3b4fcc:	e3a00001 	mov	r0, #1	; 0x1
  3b4fd0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3b4fd4:	e3a00000 	mov	r0, #0	; 0x0
  3b4fd8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
