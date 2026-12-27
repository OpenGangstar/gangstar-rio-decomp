/* _ZN14WeaponSelectorD2Ev
 * WeaponSelector::~WeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19121
 * Address: 0x0043cc88  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19121
 * Status: analysis listing
 */

0043cc88 <_ZN14WeaponSelectorD2Ev>:
  43cc88:	e59f2030 	ldr	r2, [pc, #48]	; 43ccc0 <_ZN14WeaponSelectorD2Ev+0x38>
  43cc8c:	e59f3030 	ldr	r3, [pc, #48]	; 43ccc4 <_ZN14WeaponSelectorD2Ev+0x3c>
  43cc90:	e08f2002 	add	r2, pc, r2
  43cc94:	e92d4010 	push	{r4, lr}
  43cc98:	e7923003 	ldr	r3, [r2, r3]
  43cc9c:	e1a04000 	mov	r4, r0
  43cca0:	e283208c 	add	r2, r3, #140	; 0x8c
  43cca4:	e580200c 	str	r2, [r0, #12]
  43cca8:	e2832008 	add	r2, r3, #8	; 0x8
  43ccac:	e283306c 	add	r3, r3, #108	; 0x6c
  43ccb0:	e880000c 	stm	r0, {r2, r3}
  43ccb4:	ebfff635 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  43ccb8:	e1a00004 	mov	r0, r4
  43ccbc:	e8bd8010 	pop	{r4, pc}
  43ccc0:	00a48814 	.word	0x00a48814
  43ccc4:	000035c0 	.word	0x000035c0
