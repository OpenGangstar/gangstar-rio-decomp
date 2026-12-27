/* _ZN14WeaponSelectorD1Ev
 * WeaponSelector::~WeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7320
 * Address: 0x0043ccd0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7320
 * Status: analysis listing
 */

0043ccd0 <_ZN14WeaponSelectorD1Ev>:
  43ccd0:	e59f2030 	ldr	r2, [pc, #48]	; 43cd08 <_ZN14WeaponSelectorD1Ev+0x38>
  43ccd4:	e59f3030 	ldr	r3, [pc, #48]	; 43cd0c <_ZN14WeaponSelectorD1Ev+0x3c>
  43ccd8:	e08f2002 	add	r2, pc, r2
  43ccdc:	e92d4010 	push	{r4, lr}
  43cce0:	e7923003 	ldr	r3, [r2, r3]
  43cce4:	e1a04000 	mov	r4, r0
  43cce8:	e283208c 	add	r2, r3, #140	; 0x8c
  43ccec:	e580200c 	str	r2, [r0, #12]
  43ccf0:	e2832008 	add	r2, r3, #8	; 0x8
  43ccf4:	e283306c 	add	r3, r3, #108	; 0x6c
  43ccf8:	e880000c 	stm	r0, {r2, r3}
  43ccfc:	ebfff623 	bl	43a590 <_ZN13SlideSelectorD2Ev>
  43cd00:	e1a00004 	mov	r0, r4
  43cd04:	e8bd8010 	pop	{r4, pc}
  43cd08:	00a487cc 	.word	0x00a487cc
  43cd0c:	000035c0 	.word	0x000035c0
