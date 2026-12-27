/* _ZN18ConsumableSelector11getPrevIconEi
 * ConsumableSelector::getPrevIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18055
 * Address: 0x00429c6c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18055
 * Status: analysis listing
 */

00429c6c <_ZN18ConsumableSelector11getPrevIconEi>:
  429c6c:	e59f3030 	ldr	r3, [pc, #48]	; 429ca4 <_ZN18ConsumableSelector11getPrevIconEi+0x38>
  429c70:	e92d4070 	push	{r4, r5, r6, lr}
  429c74:	e79f3003 	ldr	r3, [pc, r3]
  429c78:	e590106c 	ldr	r1, [r0, #108]
  429c7c:	e1a04000 	mov	r4, r0
  429c80:	e5935000 	ldr	r5, [r3]
  429c84:	ebffff3f 	bl	429988 <_ZNK18ConsumableSelector24translateConsumableFrameEi>
  429c88:	e1a01000 	mov	r1, r0
  429c8c:	e1a00005 	mov	r0, r5
  429c90:	eb023dd2 	bl	4b93e0 <_ZN6Player21getPrevConsumableTypeEi>
  429c94:	e1a01000 	mov	r1, r0
  429c98:	e1a00004 	mov	r0, r4
  429c9c:	e8bd4070 	pop	{r4, r5, r6, lr}
  429ca0:	eaffff30 	b	429968 <_ZNK18ConsumableSelector23translateConsumableTypeEi>
  429ca4:	00a5ef78 	.word	0x00a5ef78
