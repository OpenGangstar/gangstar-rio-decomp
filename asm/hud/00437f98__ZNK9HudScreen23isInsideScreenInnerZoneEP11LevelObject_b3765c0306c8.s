/* _ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject
 * HudScreen::isInsideScreenInnerZone(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5518
 * Address: 0x00437f98  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5518
 * Status: analysis listing
 */

00437f98 <_ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject>:
  437f98:	e92d4010 	push	{r4, lr}
  437f9c:	e590c08c 	ldr	ip, [r0, #140]
  437fa0:	e5904080 	ldr	r4, [r0, #128]
  437fa4:	e24dd010 	sub	sp, sp, #16	; 0x10
  437fa8:	e590e084 	ldr	lr, [r0, #132]
  437fac:	e1a0200d 	mov	r2, sp
  437fb0:	e5903088 	ldr	r3, [r0, #136]
  437fb4:	e88d4010 	stm	sp, {r4, lr}
  437fb8:	e58d3008 	str	r3, [sp, #8]
  437fbc:	e58dc00c 	str	ip, [sp, #12]
  437fc0:	ebffffa6 	bl	437e60 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>
  437fc4:	e28dd010 	add	sp, sp, #16	; 0x10
  437fc8:	e8bd8010 	pop	{r4, pc}
