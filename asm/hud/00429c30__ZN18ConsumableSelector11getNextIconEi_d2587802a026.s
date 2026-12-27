/* _ZN18ConsumableSelector11getNextIconEi
 * ConsumableSelector::getNextIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24313
 * Address: 0x00429c30  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24313
 * Status: analysis listing
 */

00429c30 <_ZN18ConsumableSelector11getNextIconEi>:
  429c30:	e59f3030 	ldr	r3, [pc, #48]	; 429c68 <_ZN18ConsumableSelector11getNextIconEi+0x38>
  429c34:	e92d4070 	push	{r4, r5, r6, lr}
  429c38:	e79f3003 	ldr	r3, [pc, r3]
  429c3c:	e590106c 	ldr	r1, [r0, #108]
  429c40:	e1a04000 	mov	r4, r0
  429c44:	e5935000 	ldr	r5, [r3]
  429c48:	ebffff4e 	bl	429988 <_ZNK18ConsumableSelector24translateConsumableFrameEi>
  429c4c:	e1a01000 	mov	r1, r0
  429c50:	e1a00005 	mov	r0, r5
  429c54:	eb023ddb 	bl	4b93c8 <_ZN6Player21getNextConsumableTypeEi>
  429c58:	e1a01000 	mov	r1, r0
  429c5c:	e1a00004 	mov	r0, r4
  429c60:	e8bd4070 	pop	{r4, r5, r6, lr}
  429c64:	eaffff3f 	b	429968 <_ZNK18ConsumableSelector23translateConsumableTypeEi>
  429c68:	00a5efb4 	.word	0x00a5efb4
