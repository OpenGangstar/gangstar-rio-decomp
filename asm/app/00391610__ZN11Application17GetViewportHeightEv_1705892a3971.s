/* _ZN11Application17GetViewportHeightEv
 * Application::GetViewportHeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24364
 * Address: 0x00391610  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 24364
 * Status: analysis listing
 */

00391610 <_ZN11Application17GetViewportHeightEv>:
  391610:	e92d4010 	push	{r4, lr}
  391614:	ebffffeb 	bl	3915c8 <_Z14GetVideoDriverv>
  391618:	e59030b0 	ldr	r3, [r0, #176]
  39161c:	e5933000 	ldr	r3, [r3]
  391620:	e5932010 	ldr	r2, [r3, #16]
  391624:	e5930034 	ldr	r0, [r3, #52]
  391628:	e0800002 	add	r0, r0, r2
  39162c:	e8bd8010 	pop	{r4, pc}
