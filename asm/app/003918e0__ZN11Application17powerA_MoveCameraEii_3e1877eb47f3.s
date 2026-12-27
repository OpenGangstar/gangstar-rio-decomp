/* _ZN11Application17powerA_MoveCameraEii
 * Application::powerA_MoveCamera(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34865
 * Address: 0x003918e0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 34865
 * Status: analysis listing
 */

003918e0 <_ZN11Application17powerA_MoveCameraEii>:
  3918e0:	e92d4070 	push	{r4, r5, r6, lr}
  3918e4:	e1a05001 	mov	r5, r1
  3918e8:	e1a04002 	mov	r4, r2
  3918ec:	ebffe481 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3918f0:	e3a02001 	mov	r2, #1	; 0x1
  3918f4:	e59030bc 	ldr	r3, [r0, #188]
  3918f8:	e5c3206a 	strb	r2, [r3, #106]
  3918fc:	eb05bf28 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  391900:	e1a01005 	mov	r1, r5
  391904:	e1a02004 	mov	r2, r4
  391908:	e590301c 	ldr	r3, [r0, #28]
  39190c:	e1a00003 	mov	r0, r3
  391910:	e5933000 	ldr	r3, [r3]
  391914:	e1a0e00f 	mov	lr, pc
  391918:	e593f028 	ldr	pc, [r3, #40]
  39191c:	e8bd8070 	pop	{r4, r5, r6, pc}
