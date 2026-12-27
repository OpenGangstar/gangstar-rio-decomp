/* _ZN10GameObject17setDestroyedStateEb
 * GameObject::setDestroyedState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32651
 * Address: 0x004f7838  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 32651
 * Status: analysis listing
 */

004f7838 <_ZN10GameObject17setDestroyedStateEb>:
  4f7838:	e3510000 	cmp	r1, #0	; 0x0
  4f783c:	e92d4010 	push	{r4, lr}
  4f7840:	e1a04000 	mov	r4, r0
  4f7844:	0a000012 	beq	4f7894 <_ZN10GameObject17setDestroyedStateEb+0x5c>
  4f7848:	e5903100 	ldr	r3, [r0, #256]
  4f784c:	e3a01000 	mov	r1, #0	; 0x0
  4f7850:	e3a02001 	mov	r2, #1	; 0x1
  4f7854:	e58010b8 	str	r1, [r0, #184]
  4f7858:	e1530001 	cmp	r3, r1
  4f785c:	e5c020ec 	strb	r2, [r0, #236]
  4f7860:	08bd8010 	popeq	{r4, pc}
  4f7864:	e1a00003 	mov	r0, r3
  4f7868:	e5933000 	ldr	r3, [r3]
  4f786c:	e1a0e00f 	mov	lr, pc
  4f7870:	e593f044 	ldr	pc, [r3, #68]
  4f7874:	e5943100 	ldr	r3, [r4, #256]
  4f7878:	e59f1060 	ldr	r1, [pc, #96]	; 4f78e0 <_ZN10GameObject17setDestroyedStateEb+0xa8>
  4f787c:	e1a00003 	mov	r0, r3
  4f7880:	e08f1001 	add	r1, pc, r1
  4f7884:	e5933000 	ldr	r3, [r3]
  4f7888:	e1a0e00f 	mov	lr, pc
  4f788c:	e593f018 	ldr	pc, [r3, #24]
  4f7890:	e8bd8010 	pop	{r4, pc}
  4f7894:	e5903100 	ldr	r3, [r0, #256]
  4f7898:	e59020c0 	ldr	r2, [r0, #192]
  4f789c:	e3530000 	cmp	r3, #0	; 0x0
  4f78a0:	e5c010ec 	strb	r1, [r0, #236]
  4f78a4:	e58020b8 	str	r2, [r0, #184]
  4f78a8:	08bd8010 	popeq	{r4, pc}
  4f78ac:	e1a00003 	mov	r0, r3
  4f78b0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f78b4:	e5933000 	ldr	r3, [r3]
  4f78b8:	e1a0e00f 	mov	lr, pc
  4f78bc:	e593f04c 	ldr	pc, [r3, #76]
  4f78c0:	e5943100 	ldr	r3, [r4, #256]
  4f78c4:	e59f1018 	ldr	r1, [pc, #24]	; 4f78e4 <_ZN10GameObject17setDestroyedStateEb+0xac>
  4f78c8:	e1a00003 	mov	r0, r3
  4f78cc:	e08f1001 	add	r1, pc, r1
  4f78d0:	e5933000 	ldr	r3, [r3]
  4f78d4:	e1a0e00f 	mov	lr, pc
  4f78d8:	e593f018 	ldr	pc, [r3, #24]
  4f78dc:	e8bd8010 	pop	{r4, pc}
  4f78e0:	0084c648 	.word	0x0084c648
  4f78e4:	0084b050 	.word	0x0084b050
