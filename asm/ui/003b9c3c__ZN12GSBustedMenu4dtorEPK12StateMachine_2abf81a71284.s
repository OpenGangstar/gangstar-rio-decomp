/* _ZN12GSBustedMenu4dtorEPK12StateMachine
 * GSBustedMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3265
 * Address: 0x003b9c3c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3265
 * Status: analysis listing
 */

003b9c3c <_ZN12GSBustedMenu4dtorEPK12StateMachine>:
  3b9c3c:	e92d4070 	push	{r4, r5, r6, lr}
  3b9c40:	e59f4060 	ldr	r4, [pc, #96]	; 3b9ca8 <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x6c>
  3b9c44:	e59f3060 	ldr	r3, [pc, #96]	; 3b9cac <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x70>
  3b9c48:	e3a06000 	mov	r6, #0	; 0x0
  3b9c4c:	e08f4004 	add	r4, pc, r4
  3b9c50:	e59f5058 	ldr	r5, [pc, #88]	; 3b9cb0 <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x74>
  3b9c54:	e7943003 	ldr	r3, [r4, r3]
  3b9c58:	e5c36000 	strb	r6, [r3]
  3b9c5c:	ebff43a5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b9c60:	eb01a357 	bl	4229c4 <_ZN11CHudManager4showEv>
  3b9c64:	ebff5bed 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b9c68:	eb066dbf 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3b9c6c:	e7943005 	ldr	r3, [r4, r5]
  3b9c70:	e5d33000 	ldrb	r3, [r3]
  3b9c74:	e1530006 	cmp	r3, r6
  3b9c78:	0a000006 	beq	3b9c98 <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x5c>
  3b9c7c:	e59f3030 	ldr	r3, [pc, #48]	; 3b9cb4 <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x78>
  3b9c80:	e1a02006 	mov	r2, r6
  3b9c84:	e3001183 	movw	r1, #387	; 0x183
  3b9c88:	e7943003 	ldr	r3, [r4, r3]
  3b9c8c:	e5930000 	ldr	r0, [r3]
  3b9c90:	eb03eb42 	bl	4b49a0 <_ZN6Player7RespawnEib>
  3b9c94:	ebfff931 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3b9c98:	e7943005 	ldr	r3, [r4, r5]
  3b9c9c:	e3a02000 	mov	r2, #0	; 0x0
  3b9ca0:	e5c32000 	strb	r2, [r3]
  3b9ca4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3b9ca8:	00acb858 	.word	0x00acb858
  3b9cac:	00004b30 	.word	0x00004b30
  3b9cb0:	00004190 	.word	0x00004190
  3b9cb4:	00003748 	.word	0x00003748
