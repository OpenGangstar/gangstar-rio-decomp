/* _Z26particlesFXCallbackSpecialPN6glitch5scene19ITimelineControllerEPv
 * particlesFXCallbackSpecial(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36189
 * Address: 0x003ced50  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:particlesFXCallbackSpecial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36189
 * Status: analysis listing
 */

003ced50 <_Z26particlesFXCallbackSpecialPN6glitch5scene19ITimelineControllerEPv>:
  3ced50:	e92d4070 	push	{r4, r5, r6, lr}
  3ced54:	e2504000 	subs	r4, r0, #0	; 0x0
  3ced58:	e1a05001 	mov	r5, r1
  3ced5c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ced60:	e5943000 	ldr	r3, [r4]
  3ced64:	e1a0e00f 	mov	lr, pc
  3ced68:	e593f048 	ldr	pc, [r3, #72]
  3ced6c:	e3500000 	cmp	r0, #0	; 0x0
  3ced70:	18bd8070 	popne	{r4, r5, r6, pc}
  3ced74:	e1a00004 	mov	r0, r4
  3ced78:	e5941010 	ldr	r1, [r4, #16]
  3ced7c:	e5943000 	ldr	r3, [r4]
  3ced80:	e1a0e00f 	mov	lr, pc
  3ced84:	e593f010 	ldr	pc, [r3, #16]
  3ced88:	e5943000 	ldr	r3, [r4]
  3ced8c:	e1a00004 	mov	r0, r4
  3ced90:	e3a01000 	mov	r1, #0	; 0x0
  3ced94:	e1a0e00f 	mov	lr, pc
  3ced98:	e593f04c 	ldr	pc, [r3, #76]
  3ced9c:	e5d5300c 	ldrb	r3, [r5, #12]
  3ceda0:	e3530000 	cmp	r3, #0	; 0x0
  3ceda4:	08bd8070 	popeq	{r4, r5, r6, pc}
  3ceda8:	e1a00005 	mov	r0, r5
  3cedac:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cedb0:	eafffe92 	b	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
