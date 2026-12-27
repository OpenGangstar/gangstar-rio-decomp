/* _ZNK11Application23GetSecondScreenSafeAreaERiS0_
 * Application::GetSecondScreenSafeArea(int&, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16100
 * Address: 0x0039f96c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 16100
 * Status: analysis listing
 */

0039f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>:
  39f96c:	e3073b40 	movw	r3, #31552	; 0x7b40
  39f970:	e307cb44 	movw	ip, #31556	; 0x7b44
  39f974:	e3403001 	movt	r3, #1	; 0x1
  39f978:	e340c001 	movt	ip, #1	; 0x1
  39f97c:	e7903003 	ldr	r3, [r0, r3]
  39f980:	e5813000 	str	r3, [r1]
  39f984:	e790300c 	ldr	r3, [r0, ip]
  39f988:	e5823000 	str	r3, [r2]
  39f98c:	e12fff1e 	bx	lr
