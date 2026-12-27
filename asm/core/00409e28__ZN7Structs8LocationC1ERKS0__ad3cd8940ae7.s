/* _ZN7Structs8LocationC1ERKS0_
 * Structs::Location::Location(Structs::Location const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6162
 * Address: 0x00409e28  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6162
 * Status: analysis listing
 */

00409e28 <_ZN7Structs8LocationC1ERKS0_>:
  409e28:	e92d4030 	push	{r4, r5, lr}
  409e2c:	e1a05001 	mov	r5, r1
  409e30:	e1a04000 	mov	r4, r0
  409e34:	e24dd014 	sub	sp, sp, #20	; 0x14
  409e38:	e5d53000 	ldrb	r3, [r5]
  409e3c:	e28d1008 	add	r1, sp, #8	; 0x8
  409e40:	e28d200c 	add	r2, sp, #12	; 0xc
  409e44:	e5c03000 	strb	r3, [r0]
  409e48:	e5950004 	ldr	r0, [r5, #4]
  409e4c:	e240000c 	sub	r0, r0, #12	; 0xc
  409e50:	ebffec92 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  409e54:	e1a0100d 	mov	r1, sp
  409e58:	e28d2004 	add	r2, sp, #4	; 0x4
  409e5c:	e5840004 	str	r0, [r4, #4]
  409e60:	e5d53008 	ldrb	r3, [r5, #8]
  409e64:	e5c43008 	strb	r3, [r4, #8]
  409e68:	e595300c 	ldr	r3, [r5, #12]
  409e6c:	e584300c 	str	r3, [r4, #12]
  409e70:	e5953010 	ldr	r3, [r5, #16]
  409e74:	e5843010 	str	r3, [r4, #16]
  409e78:	e5953014 	ldr	r3, [r5, #20]
  409e7c:	e5843014 	str	r3, [r4, #20]
  409e80:	e5953018 	ldr	r3, [r5, #24]
  409e84:	e5843018 	str	r3, [r4, #24]
  409e88:	e595001c 	ldr	r0, [r5, #28]
  409e8c:	e240000c 	sub	r0, r0, #12	; 0xc
  409e90:	ebffec82 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  409e94:	e584001c 	str	r0, [r4, #28]
  409e98:	e1a00004 	mov	r0, r4
  409e9c:	e28dd014 	add	sp, sp, #20	; 0x14
  409ea0:	e8bd8030 	pop	{r4, r5, pc}
