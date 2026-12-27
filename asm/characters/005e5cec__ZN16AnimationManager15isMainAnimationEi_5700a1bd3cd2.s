/* _ZN16AnimationManager15isMainAnimationEi
 * AnimationManager::isMainAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4322
 * Address: 0x005e5cec  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4322
 * Status: analysis listing
 */

005e5cec <_ZN16AnimationManager15isMainAnimationEi>:
  5e5cec:	e92d4010 	push	{r4, lr}
  5e5cf0:	ebfffff3 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  5e5cf4:	e2200001 	eor	r0, r0, #1	; 0x1
  5e5cf8:	e6ef0070 	uxtb	r0, r0
  5e5cfc:	e8bd8010 	pop	{r4, pc}
