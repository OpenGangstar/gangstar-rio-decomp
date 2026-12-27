/* _ZN4Shop3NewEb
 * Shop::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14676
 * Address: 0x0062f854  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14676
 * Status: analysis listing
 */

0062f854 <_ZN4Shop3NewEb>:
  62f854:	e59f102c 	ldr	r1, [pc, #44]	; 62f888 <_ZN4Shop3NewEb+0x34>
  62f858:	e3a020e3 	mov	r2, #227	; 0xe3
  62f85c:	e92d4070 	push	{r4, r5, r6, lr}
  62f860:	e3a03001 	mov	r3, #1	; 0x1
  62f864:	e1a04000 	mov	r4, r0
  62f868:	e08f1001 	add	r1, pc, r1
  62f86c:	e3a000a4 	mov	r0, #164	; 0xa4
  62f870:	ebf5728d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62f874:	e1a01004 	mov	r1, r4
  62f878:	e1a05000 	mov	r5, r0
  62f87c:	eb000021 	bl	62f908 <_ZN4ShopC1Eb>
  62f880:	e1a00005 	mov	r0, r5
  62f884:	e8bd8070 	pop	{r4, r5, r6, pc}
  62f888:	006fe044 	.word	0x006fe044
