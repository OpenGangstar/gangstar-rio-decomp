/* _ZN11ApplicationD0Ev
 * Application::~Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31300
 * Address: 0x003925c8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 31300
 * Status: analysis listing
 */

003925c8 <_ZN11ApplicationD0Ev>:
  3925c8:	e92d4010 	push	{r4, lr}
  3925cc:	e1a04000 	mov	r4, r0
  3925d0:	ebffff94 	bl	392428 <_ZN11ApplicationD1Ev>
  3925d4:	e1a00004 	mov	r0, r4
  3925d8:	ebffe821 	bl	38c664 <_ZdlPv>
  3925dc:	e1a00004 	mov	r0, r4
  3925e0:	e8bd8010 	pop	{r4, pc}
