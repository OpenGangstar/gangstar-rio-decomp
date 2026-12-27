/* _ZN14WeaponSelector11getPrevIconEi
 * WeaponSelector::getPrevIcon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35569
 * Address: 0x0043d274  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35569
 * Status: analysis listing
 */

0043d274 <_ZN14WeaponSelector11getPrevIconEi>:
  43d274:	e59f3030 	ldr	r3, [pc, #48]	; 43d2ac <_ZN14WeaponSelector11getPrevIconEi+0x38>
  43d278:	e92d4070 	push	{r4, r5, r6, lr}
  43d27c:	e79f3003 	ldr	r3, [pc, r3]
  43d280:	e590106c 	ldr	r1, [r0, #108]
  43d284:	e1a04000 	mov	r4, r0
  43d288:	e5935000 	ldr	r5, [r3]
  43d28c:	ebfffeea 	bl	43ce3c <_ZNK14WeaponSelector20translateWeaponFrameEi>
  43d290:	e1a01000 	mov	r1, r0
  43d294:	e1a00005 	mov	r0, r5
  43d298:	eb01dc25 	bl	4b4334 <_ZN6Player17getPrevWeaponTypeEi>
  43d29c:	e1a01000 	mov	r1, r0
  43d2a0:	e1a00004 	mov	r0, r4
  43d2a4:	e8bd4070 	pop	{r4, r5, r6, lr}
  43d2a8:	eafffeda 	b	43ce18 <_ZNK14WeaponSelector19translateWeaponTypeEi>
  43d2ac:	00a4b970 	.word	0x00a4b970
