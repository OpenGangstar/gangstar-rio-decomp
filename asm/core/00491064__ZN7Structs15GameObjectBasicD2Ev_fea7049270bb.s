/* _ZN7Structs15GameObjectBasicD2Ev
 * Structs::GameObjectBasic::~GameObjectBasic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14197
 * Address: 0x00491064  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14197
 * Status: analysis listing
 */

00491064 <_ZN7Structs15GameObjectBasicD2Ev>:
  491064:	e92d4010 	push	{r4, lr}
  491068:	e1a04000 	mov	r4, r0
  49106c:	e5900034 	ldr	r0, [r0, #52]
  491070:	e24dd010 	sub	sp, sp, #16	; 0x10
  491074:	e28d100c 	add	r1, sp, #12	; 0xc
  491078:	e240000c 	sub	r0, r0, #12	; 0xc
  49107c:	ebfdcff7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  491080:	e5940030 	ldr	r0, [r4, #48]
  491084:	e28d1008 	add	r1, sp, #8	; 0x8
  491088:	e240000c 	sub	r0, r0, #12	; 0xc
  49108c:	ebfdcff3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  491090:	e5940028 	ldr	r0, [r4, #40]
  491094:	e28d1004 	add	r1, sp, #4	; 0x4
  491098:	e240000c 	sub	r0, r0, #12	; 0xc
  49109c:	ebfdcfef 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4910a0:	e594000c 	ldr	r0, [r4, #12]
  4910a4:	e3500000 	cmp	r0, #0	; 0x0
  4910a8:	0a000001 	beq	4910b4 <_ZN7Structs15GameObjectBasicD2Ev+0x50>
  4910ac:	e3a01000 	mov	r1, #0	; 0x0
  4910b0:	ebfbecb2 	bl	38c380 <_Z10CustomFreePvi>
  4910b4:	e5940004 	ldr	r0, [r4, #4]
  4910b8:	e1a0100d 	mov	r1, sp
  4910bc:	e240000c 	sub	r0, r0, #12	; 0xc
  4910c0:	ebfdcfe6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4910c4:	e1a00004 	mov	r0, r4
  4910c8:	e28dd010 	add	sp, sp, #16	; 0x10
  4910cc:	e8bd8010 	pop	{r4, pc}
