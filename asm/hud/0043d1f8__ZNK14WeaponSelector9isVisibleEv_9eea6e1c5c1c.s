/* _ZNK14WeaponSelector9isVisibleEv
 * WeaponSelector::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33572
 * Address: 0x0043d1f8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33572
 * Status: analysis listing
 */

0043d1f8 <_ZNK14WeaponSelector9isVisibleEv>:
  43d1f8:	e59f3034 	ldr	r3, [pc, #52]	; 43d234 <_ZNK14WeaponSelector9isVisibleEv+0x3c>
  43d1fc:	e92d4010 	push	{r4, lr}
  43d200:	e79f3003 	ldr	r3, [pc, r3]
  43d204:	e1a04000 	mov	r4, r0
  43d208:	e5930000 	ldr	r0, [r3]
  43d20c:	e3500000 	cmp	r0, #0	; 0x0
  43d210:	0a000002 	beq	43d220 <_ZNK14WeaponSelector9isVisibleEv+0x28>
  43d214:	eb01e495 	bl	4b6470 <_ZN6Player18showWeaponSelectorEv>
  43d218:	e3500000 	cmp	r0, #0	; 0x0
  43d21c:	1a000001 	bne	43d228 <_ZNK14WeaponSelector9isVisibleEv+0x30>
  43d220:	e3a00000 	mov	r0, #0	; 0x0
  43d224:	e8bd8010 	pop	{r4, pc}
  43d228:	e1a00004 	mov	r0, r4
  43d22c:	e8bd4010 	pop	{r4, lr}
  43d230:	eafff6ec 	b	43ade8 <_ZNK13SlideSelector9isVisibleEv>
  43d234:	00a4b9ec 	.word	0x00a4b9ec
