/* _ZN11Application16GetViewportWidthEv
 * Application::GetViewportWidth()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18908
 * Address: 0x00391630  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 18908
 * Status: analysis listing
 */

00391630 <_ZN11Application16GetViewportWidthEv>:
  391630:	e92d4010 	push	{r4, lr}
  391634:	ebffffe3 	bl	3915c8 <_Z14GetVideoDriverv>
  391638:	e59030b0 	ldr	r3, [r0, #176]
  39163c:	e5933000 	ldr	r3, [r3]
  391640:	e593200c 	ldr	r2, [r3, #12]
  391644:	e5930030 	ldr	r0, [r3, #48]
  391648:	e0800002 	add	r0, r0, r2
  39164c:	e8bd8010 	pop	{r4, pc}
