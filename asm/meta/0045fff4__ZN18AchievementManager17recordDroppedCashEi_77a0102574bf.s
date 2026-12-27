/* _ZN18AchievementManager17recordDroppedCashEi
 * AchievementManager::recordDroppedCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22618
 * Address: 0x0045fff4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22618
 * Status: analysis listing
 */

0045fff4 <_ZN18AchievementManager17recordDroppedCashEi>:
  45fff4:	e92d4070 	push	{r4, r5, r6, lr}
  45fff8:	e1a04001 	mov	r4, r1
  45fffc:	e1a02004 	mov	r2, r4
  460000:	e3a01001 	mov	r1, #1	; 0x1
  460004:	e1a05000 	mov	r5, r0
  460008:	ebfffadf 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  46000c:	e1a00005 	mov	r0, r5
  460010:	e1a02004 	mov	r2, r4
  460014:	e3a01003 	mov	r1, #3	; 0x3
  460018:	e8bd4070 	pop	{r4, r5, r6, lr}
  46001c:	eafffada 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
