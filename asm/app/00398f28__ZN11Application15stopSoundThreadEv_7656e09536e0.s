/* _ZN11Application15stopSoundThreadEv
 * Application::stopSoundThread()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20814
 * Address: 0x00398f28  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 20814
 * Status: analysis listing
 */

00398f28 <_ZN11Application15stopSoundThreadEv>:
  398f28:	e92d4070 	push	{r4, r5, r6, lr}
  398f2c:	e3074b48 	movw	r4, #31560	; 0x7b48
  398f30:	e3404001 	movt	r4, #1	; 0x1
  398f34:	e1a05000 	mov	r5, r0
  398f38:	e7d03004 	ldrb	r3, [r0, r4]
  398f3c:	e3530000 	cmp	r3, #0	; 0x0
  398f40:	08bd8070 	popeq	{r4, r5, r6, pc}
  398f44:	ebffdf79 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  398f48:	eb069ff5 	bl	540f24 <_ZN12SoundManager15stopLowFpsMusicEv>
  398f4c:	e3a03000 	mov	r3, #0	; 0x0
  398f50:	e7c53004 	strb	r3, [r5, r4]
  398f54:	e8bd8070 	pop	{r4, r5, r6, pc}
