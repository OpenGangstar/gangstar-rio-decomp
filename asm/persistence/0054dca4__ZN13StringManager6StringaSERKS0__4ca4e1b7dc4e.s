/* _ZN13StringManager6StringaSERKS0_
 * StringManager::String::operator=(StringManager::String const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28641
 * Address: 0x0054dca4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28641
 * Status: analysis listing
 */

0054dca4 <_ZN13StringManager6StringaSERKS0_>:
  54dca4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  54dca8:	e1a04000 	mov	r4, r0
  54dcac:	e5903000 	ldr	r3, [r0]
  54dcb0:	e24dd014 	sub	sp, sp, #20	; 0x14
  54dcb4:	e5910000 	ldr	r0, [r1]
  54dcb8:	e1a05001 	mov	r5, r1
  54dcbc:	e1530000 	cmp	r3, r0
  54dcc0:	0a00000a 	beq	54dcf0 <_ZN13StringManager6StringaSERKS0_+0x4c>
  54dcc4:	e28d6008 	add	r6, sp, #8	; 0x8
  54dcc8:	e28d2004 	add	r2, sp, #4	; 0x4
  54dccc:	e1a01006 	mov	r1, r6
  54dcd0:	e240000c 	sub	r0, r0, #12	; 0xc
  54dcd4:	ebfadcf1 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  54dcd8:	e1a01006 	mov	r1, r6
  54dcdc:	e1a07000 	mov	r7, r0
  54dce0:	e5940000 	ldr	r0, [r4]
  54dce4:	e240000c 	sub	r0, r0, #12	; 0xc
  54dce8:	ebfadcdc 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  54dcec:	e5847000 	str	r7, [r4]
  54dcf0:	e5950004 	ldr	r0, [r5, #4]
  54dcf4:	e5943004 	ldr	r3, [r4, #4]
  54dcf8:	e1530000 	cmp	r3, r0
  54dcfc:	0a00000b 	beq	54dd30 <_ZN13StringManager6StringaSERKS0_+0x8c>
  54dd00:	e240000c 	sub	r0, r0, #12	; 0xc
  54dd04:	e28d1008 	add	r1, sp, #8	; 0x8
  54dd08:	e28d200c 	add	r2, sp, #12	; 0xc
  54dd0c:	ebffec61 	bl	548e98 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep7_M_grabERKS1_S5_>
  54dd10:	e5945004 	ldr	r5, [r4, #4]
  54dd14:	e59f3040 	ldr	r3, [pc, #64]	; 54dd5c <_ZN13StringManager6StringaSERKS0_+0xb8>
  54dd18:	e245500c 	sub	r5, r5, #12	; 0xc
  54dd1c:	e79f3003 	ldr	r3, [pc, r3]
  54dd20:	e1550003 	cmp	r5, r3
  54dd24:	e1a06000 	mov	r6, r0
  54dd28:	1a000003 	bne	54dd3c <_ZN13StringManager6StringaSERKS0_+0x98>
  54dd2c:	e5846004 	str	r6, [r4, #4]
  54dd30:	e1a00004 	mov	r0, r4
  54dd34:	e28dd014 	add	sp, sp, #20	; 0x14
  54dd38:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  54dd3c:	e2850008 	add	r0, r5, #8	; 0x8
  54dd40:	e3e01000 	mvn	r1, #0	; 0x0
  54dd44:	eb1cd865 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54dd48:	e3500000 	cmp	r0, #0	; 0x0
  54dd4c:	cafffff6 	bgt	54dd2c <_ZN13StringManager6StringaSERKS0_+0x88>
  54dd50:	e1a00005 	mov	r0, r5
  54dd54:	ebf8fa42 	bl	38c664 <_ZdlPv>
  54dd58:	eafffff3 	b	54dd2c <_ZN13StringManager6StringaSERKS0_+0x88>
  54dd5c:	009380a0 	.word	0x009380a0
