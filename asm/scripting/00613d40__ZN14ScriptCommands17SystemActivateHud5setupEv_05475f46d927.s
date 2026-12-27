/* _ZN14ScriptCommands17SystemActivateHud5setupEv
 * ScriptCommands::SystemActivateHud::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24282
 * Address: 0x00613d40  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24282
 * Status: analysis listing
 */

00613d40 <_ZN14ScriptCommands17SystemActivateHud5setupEv>:
  613d40:	e92d4070 	push	{r4, r5, r6, lr}
  613d44:	e5d03010 	ldrb	r3, [r0, #16]
  613d48:	e1a04000 	mov	r4, r0
  613d4c:	e3530000 	cmp	r3, #0	; 0x0
  613d50:	1a000006 	bne	613d70 <_ZN14ScriptCommands17SystemActivateHud5setupEv+0x30>
  613d54:	ebf5db67 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613d58:	ebf83c1e 	bl	422dd8 <_ZN11CHudManager4hideEv>
  613d5c:	ebf5db65 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613d60:	ebf84286 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  613d64:	ebf5db63 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613d68:	e8bd4070 	pop	{r4, r5, r6, lr}
  613d6c:	eaf83c3b 	b	422e60 <_ZN11CHudManager4lockEv>
  613d70:	ebf5f325 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  613d74:	e5905008 	ldr	r5, [r0, #8]
  613d78:	e3550000 	cmp	r5, #0	; 0x0
  613d7c:	0a000003 	beq	613d90 <_ZN14ScriptCommands17SystemActivateHud5setupEv+0x50>
  613d80:	e5d43010 	ldrb	r3, [r4, #16]
  613d84:	e3530000 	cmp	r3, #0	; 0x0
  613d88:	18bd8070 	popne	{r4, r5, r6, pc}
  613d8c:	eafffff0 	b	613d54 <_ZN14ScriptCommands17SystemActivateHud5setupEv+0x14>
  613d90:	ebf5f31d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  613d94:	e5d030dd 	ldrb	r3, [r0, #221]
  613d98:	e3530000 	cmp	r3, #0	; 0x0
  613d9c:	0afffff7 	beq	613d80 <_ZN14ScriptCommands17SystemActivateHud5setupEv+0x40>
  613da0:	ebf5db54 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613da4:	ebf83b06 	bl	4229c4 <_ZN11CHudManager4showEv>
  613da8:	ebf5db52 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613dac:	ebf8426f 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  613db0:	ebf5db50 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  613db4:	ebf83c2c 	bl	422e6c <_ZN11CHudManager6unlockEv>
  613db8:	ebf5f313 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  613dbc:	e5c050dd 	strb	r5, [r0, #221]
  613dc0:	e8bd8070 	pop	{r4, r5, r6, pc}
