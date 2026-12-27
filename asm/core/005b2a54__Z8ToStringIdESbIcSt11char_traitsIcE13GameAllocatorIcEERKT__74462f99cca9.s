/* _Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_
 * std::basic_string<char, std::char_traits<char>, GameAllocator<char> > ToString<double>(double const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5932
 * Address: 0x005b2a54  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ToString
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5932
 * Status: analysis listing
 */

005b2a54 <_Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>:
  5b2a54:	e92d4070 	push	{r4, r5, r6, lr}
  5b2a58:	e24dd0c8 	sub	sp, sp, #200	; 0xc8
  5b2a5c:	e1a05000 	mov	r5, r0
  5b2a60:	e1a0000d 	mov	r0, sp
  5b2a64:	e1a06001 	mov	r6, r1
  5b2a68:	eb001319 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5b2a6c:	e1c620d0 	ldrd	r2, [r6]
  5b2a70:	e28d0008 	add	r0, sp, #8	; 0x8
  5b2a74:	eb1accb3 	bl	c65d48 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2dc0c>
  5b2a78:	e28d100c 	add	r1, sp, #12	; 0xc
  5b2a7c:	e28d00bc 	add	r0, sp, #188	; 0xbc
  5b2a80:	e1a0400d 	mov	r4, sp
  5b2a84:	eb1ae1a3 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5b2a88:	e59d60bc 	ldr	r6, [sp, #188]
  5b2a8c:	e3560000 	cmp	r6, #0	; 0x0
  5b2a90:	03e01000 	mvneq	r1, #0	; 0x0
  5b2a94:	0a000002 	beq	5b2aa4 <_Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_+0x50>
  5b2a98:	e1a00006 	mov	r0, r6
  5b2a9c:	ebf6f6b0 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b2aa0:	e0861000 	add	r1, r6, r0
  5b2aa4:	e28d20c4 	add	r2, sp, #196	; 0xc4
  5b2aa8:	e1a00006 	mov	r0, r6
  5b2aac:	ebfb7b8a 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5b2ab0:	e59d30bc 	ldr	r3, [sp, #188]
  5b2ab4:	e28d10c0 	add	r1, sp, #192	; 0xc0
  5b2ab8:	e5850000 	str	r0, [r5]
  5b2abc:	e243000c 	sub	r0, r3, #12	; 0xc
  5b2ac0:	eb1aed2c 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5b2ac4:	e1a0000d 	mov	r0, sp
  5b2ac8:	eb1adb64 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b2acc:	e1a00005 	mov	r0, r5
  5b2ad0:	e28dd0c8 	add	sp, sp, #200	; 0xc8
  5b2ad4:	e8bd8070 	pop	{r4, r5, r6, pc}
