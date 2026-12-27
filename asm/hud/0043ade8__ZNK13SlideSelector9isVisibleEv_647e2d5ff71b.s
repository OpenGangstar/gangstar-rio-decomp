/* _ZNK13SlideSelector9isVisibleEv
 * SlideSelector::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29851
 * Address: 0x0043ade8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29851
 * Status: analysis listing
 */

0043ade8 <_ZNK13SlideSelector9isVisibleEv>:
  43ade8:	e92d4010 	push	{r4, lr}
  43adec:	e5900024 	ldr	r0, [r0, #36]
  43adf0:	e2100001 	ands	r0, r0, #1	; 0x1
  43adf4:	08bd8010 	popeq	{r4, pc}
  43adf8:	ebfd5788 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43adfc:	eb046ec2 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43ae00:	e2200001 	eor	r0, r0, #1	; 0x1
  43ae04:	e6ef0070 	uxtb	r0, r0
  43ae08:	e8bd8010 	pop	{r4, pc}
