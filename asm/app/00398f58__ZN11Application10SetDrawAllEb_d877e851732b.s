/* _ZN11Application10SetDrawAllEb
 * Application::SetDrawAll(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26656
 * Address: 0x00398f58  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 26656
 * Status: analysis listing
 */

00398f58 <_ZN11Application10SetDrawAllEb>:
  398f58:	e3073b14 	movw	r3, #31508	; 0x7b14
  398f5c:	e3403001 	movt	r3, #1	; 0x1
  398f60:	e7c01003 	strb	r1, [r0, r3]
  398f64:	e12fff1e 	bx	lr
