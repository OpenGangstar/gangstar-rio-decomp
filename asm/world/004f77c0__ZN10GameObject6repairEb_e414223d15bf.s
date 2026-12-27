/* _ZN10GameObject6repairEb
 * GameObject::repair(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25052
 * Address: 0x004f77c0  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 25052
 * Status: analysis listing
 */

004f77c0 <_ZN10GameObject6repairEb>:
  4f77c0:	e92d4010 	push	{r4, lr}
  4f77c4:	e5d030ed 	ldrb	r3, [r0, #237]
  4f77c8:	e1a04000 	mov	r4, r0
  4f77cc:	e3530000 	cmp	r3, #0	; 0x0
  4f77d0:	0a000001 	beq	4f77dc <_ZN10GameObject6repairEb+0x1c>
  4f77d4:	e3510000 	cmp	r1, #0	; 0x0
  4f77d8:	08bd8010 	popeq	{r4, pc}
  4f77dc:	e5943100 	ldr	r3, [r4, #256]
  4f77e0:	e3a01000 	mov	r1, #0	; 0x0
  4f77e4:	e59420c0 	ldr	r2, [r4, #192]
  4f77e8:	e3530000 	cmp	r3, #0	; 0x0
  4f77ec:	e5c410ec 	strb	r1, [r4, #236]
  4f77f0:	e58420b8 	str	r2, [r4, #184]
  4f77f4:	0a00000b 	beq	4f7828 <_ZN10GameObject6repairEb+0x68>
  4f77f8:	e1a00003 	mov	r0, r3
  4f77fc:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f7800:	e5933000 	ldr	r3, [r3]
  4f7804:	e1a0e00f 	mov	lr, pc
  4f7808:	e593f04c 	ldr	pc, [r3, #76]
  4f780c:	e5943100 	ldr	r3, [r4, #256]
  4f7810:	e59f101c 	ldr	r1, [pc, #28]	; 4f7834 <_ZN10GameObject6repairEb+0x74>
  4f7814:	e1a00003 	mov	r0, r3
  4f7818:	e08f1001 	add	r1, pc, r1
  4f781c:	e5933000 	ldr	r3, [r3]
  4f7820:	e1a0e00f 	mov	lr, pc
  4f7824:	e593f018 	ldr	pc, [r3, #24]
  4f7828:	e3a03000 	mov	r3, #0	; 0x0
  4f782c:	e58430b4 	str	r3, [r4, #180]
  4f7830:	e8bd8010 	pop	{r4, pc}
  4f7834:	0084b104 	.word	0x0084b104
