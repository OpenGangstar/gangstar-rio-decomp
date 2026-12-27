/* _ZN7Structs7LodDescD1Ev
 * Structs::LodDesc::~LodDesc()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31113
 * Address: 0x005dad5c  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31113
 * Status: analysis listing
 */

005dad5c <_ZN7Structs7LodDescD1Ev>:
  5dad5c:	e92d4010 	push	{r4, lr}
  5dad60:	e1a04000 	mov	r4, r0
  5dad64:	e5900054 	ldr	r0, [r0, #84]
  5dad68:	e24dd008 	sub	sp, sp, #8	; 0x8
  5dad6c:	e3500000 	cmp	r0, #0	; 0x0
  5dad70:	0a000001 	beq	5dad7c <_ZN7Structs7LodDescD1Ev+0x20>
  5dad74:	e3a01000 	mov	r1, #0	; 0x0
  5dad78:	ebf6c580 	bl	38c380 <_Z10CustomFreePvi>
  5dad7c:	e5940040 	ldr	r0, [r4, #64]
  5dad80:	e3500000 	cmp	r0, #0	; 0x0
  5dad84:	0a000001 	beq	5dad90 <_ZN7Structs7LodDescD1Ev+0x34>
  5dad88:	e3a01000 	mov	r1, #0	; 0x0
  5dad8c:	ebf6c57b 	bl	38c380 <_Z10CustomFreePvi>
  5dad90:	e594002c 	ldr	r0, [r4, #44]
  5dad94:	e3500000 	cmp	r0, #0	; 0x0
  5dad98:	0a000001 	beq	5dada4 <_ZN7Structs7LodDescD1Ev+0x48>
  5dad9c:	e3a01000 	mov	r1, #0	; 0x0
  5dada0:	ebf6c576 	bl	38c380 <_Z10CustomFreePvi>
  5dada4:	e5940020 	ldr	r0, [r4, #32]
  5dada8:	e3500000 	cmp	r0, #0	; 0x0
  5dadac:	0a000001 	beq	5dadb8 <_ZN7Structs7LodDescD1Ev+0x5c>
  5dadb0:	e3a01000 	mov	r1, #0	; 0x0
  5dadb4:	ebf6c571 	bl	38c380 <_Z10CustomFreePvi>
  5dadb8:	e5940014 	ldr	r0, [r4, #20]
  5dadbc:	e3500000 	cmp	r0, #0	; 0x0
  5dadc0:	0a000001 	beq	5dadcc <_ZN7Structs7LodDescD1Ev+0x70>
  5dadc4:	e3a01000 	mov	r1, #0	; 0x0
  5dadc8:	ebf6c56c 	bl	38c380 <_Z10CustomFreePvi>
  5dadcc:	e5940010 	ldr	r0, [r4, #16]
  5dadd0:	e28d1004 	add	r1, sp, #4	; 0x4
  5dadd4:	e240000c 	sub	r0, r0, #12	; 0xc
  5dadd8:	ebf8a8a0 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5daddc:	e5940004 	ldr	r0, [r4, #4]
  5dade0:	e3500000 	cmp	r0, #0	; 0x0
  5dade4:	0a000001 	beq	5dadf0 <_ZN7Structs7LodDescD1Ev+0x94>
  5dade8:	e3a01000 	mov	r1, #0	; 0x0
  5dadec:	ebf6c563 	bl	38c380 <_Z10CustomFreePvi>
  5dadf0:	e1a00004 	mov	r0, r4
  5dadf4:	e28dd008 	add	sp, sp, #8	; 0x8
  5dadf8:	e8bd8010 	pop	{r4, pc}
