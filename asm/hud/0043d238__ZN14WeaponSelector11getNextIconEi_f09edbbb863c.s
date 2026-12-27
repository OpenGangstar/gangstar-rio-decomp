/* _ZN14WeaponSelector11getNextIconEi
 * WeaponSelector::getNextIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6801
 * Address: 0x0043d238  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6801
 * Status: analysis listing
 */

0043d238 <_ZN14WeaponSelector11getNextIconEi>:
  43d238:	e59f3030 	ldr	r3, [pc, #48]	; 43d270 <_ZN14WeaponSelector11getNextIconEi+0x38>
  43d23c:	e92d4070 	push	{r4, r5, r6, lr}
  43d240:	e79f3003 	ldr	r3, [pc, r3]
  43d244:	e590106c 	ldr	r1, [r0, #108]
  43d248:	e1a04000 	mov	r4, r0
  43d24c:	e5935000 	ldr	r5, [r3]
  43d250:	ebfffef9 	bl	43ce3c <_ZNK14WeaponSelector20translateWeaponFrameEi>
  43d254:	e1a01000 	mov	r1, r0
  43d258:	e1a00005 	mov	r0, r5
  43d25c:	eb01dc28 	bl	4b4304 <_ZN6Player17getNextWeaponTypeEi>
  43d260:	e1a01000 	mov	r1, r0
  43d264:	e1a00004 	mov	r0, r4
  43d268:	e8bd4070 	pop	{r4, r5, r6, lr}
  43d26c:	eafffee9 	b	43ce18 <_ZNK14WeaponSelector19translateWeaponTypeEi>
  43d270:	00a4b9ac 	.word	0x00a4b9ac
