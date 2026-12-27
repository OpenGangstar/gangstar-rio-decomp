/* _ZN7isFlashclEP9MenuFlash
 * isFlash::operator()(MenuFlash*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 742
 * Address: 0x005bacf0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:isFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 742
 * Status: analysis listing
 */

005bacf0 <_ZN7isFlashclEP9MenuFlash>:
  5bacf0:	e92d4070 	push	{r4, r5, r6, lr}
  5bacf4:	e5903000 	ldr	r3, [r0]
  5bacf8:	e5916114 	ldr	r6, [r1, #276]
  5bacfc:	e1a00006 	mov	r0, r6
  5bad00:	e5935000 	ldr	r5, [r3]
  5bad04:	ebf6d616 	bl	370564 <strlen@plt>
  5bad08:	e1a01006 	mov	r1, r6
  5bad0c:	e1a04000 	mov	r4, r0
  5bad10:	e1a00005 	mov	r0, r5
  5bad14:	e515500c 	ldr	r5, [r5, #-12]
  5bad18:	e1540005 	cmp	r4, r5
  5bad1c:	31a02004 	movcc	r2, r4
  5bad20:	21a02005 	movcs	r2, r5
  5bad24:	ebf6d7fa 	bl	370d14 <memcmp@plt>
  5bad28:	e3500000 	cmp	r0, #0	; 0x0
  5bad2c:	00640005 	rsbeq	r0, r4, r5
  5bad30:	e2700001 	rsbs	r0, r0, #1	; 0x1
  5bad34:	33a00000 	movcc	r0, #0	; 0x0
  5bad38:	e8bd8070 	pop	{r4, r5, r6, pc}
