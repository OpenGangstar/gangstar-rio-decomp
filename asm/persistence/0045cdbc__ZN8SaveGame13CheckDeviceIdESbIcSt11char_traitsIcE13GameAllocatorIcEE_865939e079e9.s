/* _ZN8SaveGame13CheckDeviceIdESbIcSt11char_traitsIcE13GameAllocatorIcEE
 * SaveGame::CheckDeviceId(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27309
 * Address: 0x0045cdbc  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27309
 * Status: analysis listing
 */

0045cdbc <_ZN8SaveGame13CheckDeviceIdESbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  45cdbc:	e92d4010 	push	{r4, lr}
  45cdc0:	e24dd020 	sub	sp, sp, #32	; 0x20
  45cdc4:	e28d000c 	add	r0, sp, #12	; 0xc
  45cdc8:	ebfcc944 	bl	38f2e0 <_Z19getDeviceIdentifierv>
  45cdcc:	e59d400c 	ldr	r4, [sp, #12]
  45cdd0:	e3540000 	cmp	r4, #0	; 0x0
  45cdd4:	03e01000 	mvneq	r1, #0	; 0x0
  45cdd8:	0a000002 	beq	45cde8 <_ZN8SaveGame13CheckDeviceIdESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2c>
  45cddc:	e1a00004 	mov	r0, r4
  45cde0:	ebfc4ddf 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  45cde4:	e0841000 	add	r1, r4, r0
  45cde8:	e28d201c 	add	r2, sp, #28	; 0x1c
  45cdec:	e1a00004 	mov	r0, r4
  45cdf0:	eb00d2b9 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  45cdf4:	e28d1004 	add	r1, sp, #4	; 0x4
  45cdf8:	e58d0004 	str	r0, [sp, #4]
  45cdfc:	e28d0008 	add	r0, sp, #8	; 0x8
  45ce00:	ebfcc8c3 	bl	38f114 <_Z3md5SbIcSt11char_traitsIcE13GameAllocatorIcEE>
  45ce04:	e59d0004 	ldr	r0, [sp, #4]
  45ce08:	e28d1018 	add	r1, sp, #24	; 0x18
  45ce0c:	e240000c 	sub	r0, r0, #12	; 0xc
  45ce10:	ebfea092 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45ce14:	e59d0008 	ldr	r0, [sp, #8]
  45ce18:	e28d1014 	add	r1, sp, #20	; 0x14
  45ce1c:	e240000c 	sub	r0, r0, #12	; 0xc
  45ce20:	ebfea08e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45ce24:	e59d000c 	ldr	r0, [sp, #12]
  45ce28:	e28d1010 	add	r1, sp, #16	; 0x10
  45ce2c:	e240000c 	sub	r0, r0, #12	; 0xc
  45ce30:	eb204450 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  45ce34:	e28dd020 	add	sp, sp, #32	; 0x20
  45ce38:	e8bd8010 	pop	{r4, pc}
