/* _ZN11Application16startSoundThreadEv
 * Application::startSoundThread()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11138
 * Address: 0x00398ec8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 11138
 * Status: analysis listing
 */

00398ec8 <_ZN11Application16startSoundThreadEv>:
  398ec8:	e92d4070 	push	{r4, r5, r6, lr}
  398ecc:	e3074b15 	movw	r4, #31509	; 0x7b15
  398ed0:	e3404001 	movt	r4, #1	; 0x1
  398ed4:	e1a05000 	mov	r5, r0
  398ed8:	e7d03004 	ldrb	r3, [r0, r4]
  398edc:	e3530000 	cmp	r3, #0	; 0x0
  398ee0:	1a000006 	bne	398f00 <_ZN11Application16startSoundThreadEv+0x38>
  398ee4:	e3073b48 	movw	r3, #31560	; 0x7b48
  398ee8:	e3403001 	movt	r3, #1	; 0x1
  398eec:	e7d52003 	ldrb	r2, [r5, r3]
  398ef0:	e3520000 	cmp	r2, #0	; 0x0
  398ef4:	03a02001 	moveq	r2, #1	; 0x1
  398ef8:	07c52003 	strbeq	r2, [r5, r3]
  398efc:	e8bd8070 	pop	{r4, r5, r6, pc}
  398f00:	ebffdf8a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  398f04:	eb069ee5 	bl	540aa0 <_ZN12SoundManager4initEv>
  398f08:	ebffdf88 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  398f0c:	e1a01000 	mov	r1, r0
  398f10:	e1a00005 	mov	r0, r5
  398f14:	ebfffd17 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  398f18:	eb0a435e 	bl	629c98 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv>
  398f1c:	e3a03000 	mov	r3, #0	; 0x0
  398f20:	e7c53004 	strb	r3, [r5, r4]
  398f24:	eaffffee 	b	398ee4 <_ZN11Application16startSoundThreadEv+0x1c>
