/* _ZN12GSDisclaimer6draw2dEPK12StateMachine
 * GSDisclaimer::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3479
 * Address: 0x003bfa5c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSDisclaimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3479
 * Status: analysis listing
 */

003bfa5c <_ZN12GSDisclaimer6draw2dEPK12StateMachine>:
  3bfa5c:	e92d4010 	push	{r4, lr}
  3bfa60:	e5d03008 	ldrb	r3, [r0, #8]
  3bfa64:	e1a04000 	mov	r4, r0
  3bfa68:	e3530000 	cmp	r3, #0	; 0x0
  3bfa6c:	08bd8010 	popeq	{r4, pc}
  3bfa70:	ebff2c20 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfa74:	eb01933d 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3bfa78:	ebff2c1e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bfa7c:	e3041004 	movw	r1, #16388	; 0x4004
  3bfa80:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3bfa84:	eb0194a2 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  3bfa88:	e3a03000 	mov	r3, #0	; 0x0
  3bfa8c:	e5c43008 	strb	r3, [r4, #8]
  3bfa90:	e8bd8010 	pop	{r4, pc}
