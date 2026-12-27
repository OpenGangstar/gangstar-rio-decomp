/* _ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE
 * DP_Targeting::draw(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1600
 * Address: 0x00526f38  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Targeting
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1600
 * Status: analysis listing
 */

00526f38 <_ZN12DP_Targeting4drawEPN6glitch5video12IVideoDriverE>:
  526f38:	e92d4010 	push	{r4, lr}
  526f3c:	e5d03014 	ldrb	r3, [r0, #20]
  526f40:	e1a04001 	mov	r4, r1
  526f44:	e3530000 	cmp	r3, #0	; 0x0
  526f48:	08bd8010 	popeq	{r4, pc}
  526f4c:	ebf98ee9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  526f50:	e1a01004 	mov	r1, r4
  526f54:	e59000bc 	ldr	r0, [r0, #188]
  526f58:	e8bd4010 	pop	{r4, lr}
  526f5c:	eafc4a29 	b	439808 <_ZN9HudScreen5debugEPN6glitch5video12IVideoDriverE>
