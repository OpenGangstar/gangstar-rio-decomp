/* _ZN4CellC1ERKS_
 * Cell::Cell(Cell const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6691
 * Address: 0x005dfa4c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Cell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6691
 * Status: analysis listing
 */

005dfa4c <_ZN4CellC1ERKS_>:
  5dfa4c:	e92d4070 	push	{r4, r5, r6, lr}
  5dfa50:	e8910044 	ldm	r1, {r2, r6}
  5dfa54:	e3a03000 	mov	r3, #0	; 0x0
  5dfa58:	e1a04000 	mov	r4, r0
  5dfa5c:	e5803008 	str	r3, [r0, #8]
  5dfa60:	e0626006 	rsb	r6, r2, r6
  5dfa64:	e5803000 	str	r3, [r0]
  5dfa68:	e5803004 	str	r3, [r0, #4]
  5dfa6c:	e1a05001 	mov	r5, r1
  5dfa70:	e1b06146 	asrs	r6, r6, #2
  5dfa74:	01a00006 	moveq	r0, r6
  5dfa78:	1a000015 	bne	5dfad4 <_ZN4CellC1ERKS_+0x88>
  5dfa7c:	e5840000 	str	r0, [r4]
  5dfa80:	e0806006 	add	r6, r0, r6
  5dfa84:	e9840041 	stmib	r4, {r0, r6}
  5dfa88:	e8950006 	ldm	r5, {r1, r2}
  5dfa8c:	e1510002 	cmp	r1, r2
  5dfa90:	0a00000c 	beq	5dfac8 <_ZN4CellC1ERKS_+0x7c>
  5dfa94:	e281c004 	add	ip, r1, #4	; 0x4
  5dfa98:	e3a03000 	mov	r3, #0	; 0x0
  5dfa9c:	e06cc002 	rsb	ip, ip, r2
  5dfaa0:	e3ccc003 	bic	ip, ip, #3	; 0x3
  5dfaa4:	e28cc004 	add	ip, ip, #4	; 0x4
  5dfaa8:	e0802003 	add	r2, r0, r3
  5dfaac:	e3520000 	cmp	r2, #0	; 0x0
  5dfab0:	17912003 	ldrne	r2, [r1, r3]
  5dfab4:	17802003 	strne	r2, [r0, r3]
  5dfab8:	e2833004 	add	r3, r3, #4	; 0x4
  5dfabc:	e153000c 	cmp	r3, ip
  5dfac0:	1afffff8 	bne	5dfaa8 <_ZN4CellC1ERKS_+0x5c>
  5dfac4:	e0800003 	add	r0, r0, r3
  5dfac8:	e5840004 	str	r0, [r4, #4]
  5dfacc:	e1a00004 	mov	r0, r4
  5dfad0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5dfad4:	e1a06106 	lsl	r6, r6, #2
  5dfad8:	e1a00006 	mov	r0, r6
  5dfadc:	ebf6b221 	bl	38c368 <_Z11CustomAllocj>
  5dfae0:	eaffffe5 	b	5dfa7c <_ZN4CellC1ERKS_+0x30>
