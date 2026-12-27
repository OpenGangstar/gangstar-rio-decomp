/* _ZN7Structs15GameObjectBasicD1Ev
 * Structs::GameObjectBasic::~GameObjectBasic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5388
 * Address: 0x005db738  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5388
 * Status: analysis listing
 */

005db738 <_ZN7Structs15GameObjectBasicD1Ev>:
  5db738:	e92d4010 	push	{r4, lr}
  5db73c:	e1a04000 	mov	r4, r0
  5db740:	e5900034 	ldr	r0, [r0, #52]
  5db744:	e24dd010 	sub	sp, sp, #16	; 0x10
  5db748:	e28d100c 	add	r1, sp, #12	; 0xc
  5db74c:	e240000c 	sub	r0, r0, #12	; 0xc
  5db750:	ebf8a642 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5db754:	e5940030 	ldr	r0, [r4, #48]
  5db758:	e28d1008 	add	r1, sp, #8	; 0x8
  5db75c:	e240000c 	sub	r0, r0, #12	; 0xc
  5db760:	ebf8a63e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5db764:	e5940028 	ldr	r0, [r4, #40]
  5db768:	e28d1004 	add	r1, sp, #4	; 0x4
  5db76c:	e240000c 	sub	r0, r0, #12	; 0xc
  5db770:	ebf8a63a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5db774:	e594000c 	ldr	r0, [r4, #12]
  5db778:	e3500000 	cmp	r0, #0	; 0x0
  5db77c:	0a000001 	beq	5db788 <_ZN7Structs15GameObjectBasicD1Ev+0x50>
  5db780:	e3a01000 	mov	r1, #0	; 0x0
  5db784:	ebf6c2fd 	bl	38c380 <_Z10CustomFreePvi>
  5db788:	e5940004 	ldr	r0, [r4, #4]
  5db78c:	e1a0100d 	mov	r1, sp
  5db790:	e240000c 	sub	r0, r0, #12	; 0xc
  5db794:	ebf8a631 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5db798:	e1a00004 	mov	r0, r4
  5db79c:	e28dd010 	add	sp, sp, #16	; 0x10
  5db7a0:	e8bd8010 	pop	{r4, pc}
