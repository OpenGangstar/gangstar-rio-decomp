/* _ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject
 * HudScreen::isInsideScreenOuterZone(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22236
 * Address: 0x00437fcc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22236
 * Status: analysis listing
 */

00437fcc <_ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject>:
  437fcc:	e92d4010 	push	{r4, lr}
  437fd0:	e590c09c 	ldr	ip, [r0, #156]
  437fd4:	e5904090 	ldr	r4, [r0, #144]
  437fd8:	e24dd010 	sub	sp, sp, #16	; 0x10
  437fdc:	e590e094 	ldr	lr, [r0, #148]
  437fe0:	e1a0200d 	mov	r2, sp
  437fe4:	e5903098 	ldr	r3, [r0, #152]
  437fe8:	e88d4010 	stm	sp, {r4, lr}
  437fec:	e58d3008 	str	r3, [sp, #8]
  437ff0:	e58dc00c 	str	ip, [sp, #12]
  437ff4:	ebffff99 	bl	437e60 <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>
  437ff8:	e28dd010 	add	sp, sp, #16	; 0x10
  437ffc:	e8bd8010 	pop	{r4, pc}
