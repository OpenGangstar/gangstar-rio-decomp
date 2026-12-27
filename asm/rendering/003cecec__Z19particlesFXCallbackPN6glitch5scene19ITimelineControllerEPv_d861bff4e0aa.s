/* _Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv
 * particlesFXCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21207
 * Address: 0x003cecec  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:particlesFXCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21207
 * Status: analysis listing
 */

003cecec <_Z19particlesFXCallbackPN6glitch5scene19ITimelineControllerEPv>:
  3cecec:	e92d4070 	push	{r4, r5, r6, lr}
  3cecf0:	e2504000 	subs	r4, r0, #0	; 0x0
  3cecf4:	e1a05001 	mov	r5, r1
  3cecf8:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cecfc:	e5943000 	ldr	r3, [r4]
  3ced00:	e1a0e00f 	mov	lr, pc
  3ced04:	e593f048 	ldr	pc, [r3, #72]
  3ced08:	e3500000 	cmp	r0, #0	; 0x0
  3ced0c:	18bd8070 	popne	{r4, r5, r6, pc}
  3ced10:	e1a00004 	mov	r0, r4
  3ced14:	e5941014 	ldr	r1, [r4, #20]
  3ced18:	e5943000 	ldr	r3, [r4]
  3ced1c:	e1a0e00f 	mov	lr, pc
  3ced20:	e593f010 	ldr	pc, [r3, #16]
  3ced24:	e5943000 	ldr	r3, [r4]
  3ced28:	e1a00004 	mov	r0, r4
  3ced2c:	e3a01000 	mov	r1, #0	; 0x0
  3ced30:	e1a0e00f 	mov	lr, pc
  3ced34:	e593f04c 	ldr	pc, [r3, #76]
  3ced38:	e5d5300c 	ldrb	r3, [r5, #12]
  3ced3c:	e3530000 	cmp	r3, #0	; 0x0
  3ced40:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ced44:	e1a00005 	mov	r0, r5
  3ced48:	e8bd4070 	pop	{r4, r5, r6, lr}
  3ced4c:	eafffeab 	b	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
