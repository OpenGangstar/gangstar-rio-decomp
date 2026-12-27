/* _ZN6GSMain11LoadingMenuD1Ev
 * GSMain::LoadingMenu::~LoadingMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30749
 * Address: 0x003c6854  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30749
 * Status: analysis listing
 */

003c6854 <_ZN6GSMain11LoadingMenuD1Ev>:
  3c6854:	e92d4070 	push	{r4, r5, r6, lr}
  3c6858:	e59f403c 	ldr	r4, [pc, #60]	; 3c689c <_ZN6GSMain11LoadingMenuD1Ev+0x48>
  3c685c:	e59f203c 	ldr	r2, [pc, #60]	; 3c68a0 <_ZN6GSMain11LoadingMenuD1Ev+0x4c>
  3c6860:	e1a05000 	mov	r5, r0
  3c6864:	e08f4004 	add	r4, pc, r4
  3c6868:	e59f3034 	ldr	r3, [pc, #52]	; 3c68a4 <_ZN6GSMain11LoadingMenuD1Ev+0x50>
  3c686c:	e7942002 	ldr	r2, [r4, r2]
  3c6870:	e7943003 	ldr	r3, [r4, r3]
  3c6874:	e2833008 	add	r3, r3, #8	; 0x8
  3c6878:	e5803000 	str	r3, [r0]
  3c687c:	e5920000 	ldr	r0, [r2]
  3c6880:	eb05a344 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c6884:	e59f301c 	ldr	r3, [pc, #28]	; 3c68a8 <_ZN6GSMain11LoadingMenuD1Ev+0x54>
  3c6888:	e3a02000 	mov	r2, #0	; 0x0
  3c688c:	e1a00005 	mov	r0, r5
  3c6890:	e7943003 	ldr	r3, [r4, r3]
  3c6894:	e5c32000 	strb	r2, [r3]
  3c6898:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c689c:	00abec40 	.word	0x00abec40
  3c68a0:	00000654 	.word	0x00000654
  3c68a4:	00001eb4 	.word	0x00001eb4
  3c68a8:	000029b0 	.word	0x000029b0
