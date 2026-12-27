/* _ZNK11Application16IsSecondScreenOnEv
 * Application::IsSecondScreenOn() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3198
 * Address: 0x0039f990  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 3198
 * Status: analysis listing
 */

0039f990 <_ZNK11Application16IsSecondScreenOnEv>:
  39f990:	e3073b28 	movw	r3, #31528	; 0x7b28
  39f994:	e3403001 	movt	r3, #1	; 0x1
  39f998:	e7900003 	ldr	r0, [r0, r3]
  39f99c:	e2500000 	subs	r0, r0, #0	; 0x0
  39f9a0:	13a00001 	movne	r0, #1	; 0x1
  39f9a4:	e12fff1e 	bx	lr
