/* _ZN11Application7getTimeEv
 * Application::getTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13111
 * Address: 0x0038ab80  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 13111
 * Status: analysis listing
 */

0038ab80 <_ZN11Application7getTimeEv>:
  38ab80:	e59f202c 	ldr	r2, [pc, #44]	; 38abb4 <_ZN11Application7getTimeEv+0x34>
  38ab84:	e3073abc 	movw	r3, #31420	; 0x7abc
  38ab88:	e92d4010 	push	{r4, lr}
  38ab8c:	e79f2002 	ldr	r2, [pc, r2]
  38ab90:	e3403001 	movt	r3, #1	; 0x1
  38ab94:	e5922000 	ldr	r2, [r2]
  38ab98:	e7923003 	ldr	r3, [r2, r3]
  38ab9c:	e593301c 	ldr	r3, [r3, #28]
  38aba0:	e1a00003 	mov	r0, r3
  38aba4:	e5933000 	ldr	r3, [r3]
  38aba8:	e1a0e00f 	mov	lr, pc
  38abac:	e593f010 	ldr	pc, [r3, #16]
  38abb0:	e8bd8010 	pop	{r4, pc}
  38abb4:	00aff0f8 	.word	0x00aff0f8
