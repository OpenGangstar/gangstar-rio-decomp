/* _ZN6GSMain11LoadingMenuD2Ev
 * GSMain::LoadingMenu::~LoadingMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36289
 * Address: 0x003c67fc  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36289
 * Status: analysis listing
 */

003c67fc <_ZN6GSMain11LoadingMenuD2Ev>:
  3c67fc:	e92d4070 	push	{r4, r5, r6, lr}
  3c6800:	e59f403c 	ldr	r4, [pc, #60]	; 3c6844 <_ZN6GSMain11LoadingMenuD2Ev+0x48>
  3c6804:	e59f203c 	ldr	r2, [pc, #60]	; 3c6848 <_ZN6GSMain11LoadingMenuD2Ev+0x4c>
  3c6808:	e1a05000 	mov	r5, r0
  3c680c:	e08f4004 	add	r4, pc, r4
  3c6810:	e59f3034 	ldr	r3, [pc, #52]	; 3c684c <_ZN6GSMain11LoadingMenuD2Ev+0x50>
  3c6814:	e7942002 	ldr	r2, [r4, r2]
  3c6818:	e7943003 	ldr	r3, [r4, r3]
  3c681c:	e2833008 	add	r3, r3, #8	; 0x8
  3c6820:	e5803000 	str	r3, [r0]
  3c6824:	e5920000 	ldr	r0, [r2]
  3c6828:	eb05a35a 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c682c:	e59f301c 	ldr	r3, [pc, #28]	; 3c6850 <_ZN6GSMain11LoadingMenuD2Ev+0x54>
  3c6830:	e3a02000 	mov	r2, #0	; 0x0
  3c6834:	e1a00005 	mov	r0, r5
  3c6838:	e7943003 	ldr	r3, [r4, r3]
  3c683c:	e5c32000 	strb	r2, [r3]
  3c6840:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c6844:	00abec98 	.word	0x00abec98
  3c6848:	00000654 	.word	0x00000654
  3c684c:	00001eb4 	.word	0x00001eb4
  3c6850:	000029b0 	.word	0x000029b0
