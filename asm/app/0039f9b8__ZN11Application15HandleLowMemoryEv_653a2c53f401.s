/* _ZN11Application15HandleLowMemoryEv
 * Application::HandleLowMemory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35557
 * Address: 0x0039f9b8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 35557
 * Status: analysis listing
 */

0039f9b8 <_ZN11Application15HandleLowMemoryEv>:
  39f9b8:	e92d4010 	push	{r4, lr}
  39f9bc:	ebffc701 	bl	3915c8 <_Z14GetVideoDriverv>
  39f9c0:	e5903000 	ldr	r3, [r0]
  39f9c4:	e1a0e00f 	mov	lr, pc
  39f9c8:	e593f090 	ldr	pc, [r3, #144]
  39f9cc:	ebffc701 	bl	3915d8 <_Z17GetTextureManagerv>
  39f9d0:	e8bd4010 	pop	{r4, lr}
  39f9d4:	ea0ef4dd 	b	75cd50 <_ZN6glitch5video15CTextureManager32unloadTexturesMarkedAsUnloadableEv>
