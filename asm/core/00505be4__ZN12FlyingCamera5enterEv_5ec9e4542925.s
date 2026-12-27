/* _ZN12FlyingCamera5enterEv
 * FlyingCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10981
 * Address: 0x00505be4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10981
 * Status: analysis listing
 */

00505be4 <_ZN12FlyingCamera5enterEv>:
  505be4:	e92d4010 	push	{r4, lr}
  505be8:	e5d03020 	ldrb	r3, [r0, #32]
  505bec:	e1a04000 	mov	r4, r0
  505bf0:	e3530000 	cmp	r3, #0	; 0x0
  505bf4:	18bd8010 	popne	{r4, pc}
  505bf8:	e5900004 	ldr	r0, [r0, #4]
  505bfc:	eb04930e 	bl	62a83c <_ZN7Vehicle13onCameraEnterEv>
  505c00:	e3a03001 	mov	r3, #1	; 0x1
  505c04:	e5c43020 	strb	r3, [r4, #32]
  505c08:	e8bd8010 	pop	{r4, pc}
