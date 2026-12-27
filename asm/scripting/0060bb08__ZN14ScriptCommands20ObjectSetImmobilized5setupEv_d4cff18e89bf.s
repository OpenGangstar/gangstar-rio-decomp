/* _ZN14ScriptCommands20ObjectSetImmobilized5setupEv
 * ScriptCommands::ObjectSetImmobilized::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35044
 * Address: 0x0060bb08  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35044
 * Status: analysis listing
 */

0060bb08 <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv>:
  60bb08:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  60bb0c:	e5903004 	ldr	r3, [r0, #4]
  60bb10:	e1a04000 	mov	r4, r0
  60bb14:	e5930018 	ldr	r0, [r3, #24]
  60bb18:	e3500000 	cmp	r0, #0	; 0x0
  60bb1c:	0a00001a 	beq	60bb8c <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv+0x84>
  60bb20:	e590104c 	ldr	r1, [r0, #76]
  60bb24:	e3a06002 	mov	r6, #2	; 0x2
  60bb28:	e3a07000 	mov	r7, #0	; 0x0
  60bb2c:	e1c181d8 	ldrd	r8, [r1, #24]
  60bb30:	e0082006 	and	r2, r8, r6
  60bb34:	e0093007 	and	r3, r9, r7
  60bb38:	e192c003 	orrs	ip, r2, r3
  60bb3c:	0a000006 	beq	60bb5c <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv+0x54>
  60bb40:	e5d43010 	ldrb	r3, [r4, #16]
  60bb44:	e3530000 	cmp	r3, #0	; 0x0
  60bb48:	0a00000b 	beq	60bb7c <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv+0x74>
  60bb4c:	e30d170a 	movw	r1, #55050	; 0xd70a
  60bb50:	e3431c23 	movt	r1, #15395	; 0x3c23
  60bb54:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60bb58:	eafd8c98 	b	56edc0 <_ZN9Character7setMassEf>
  60bb5c:	e5d13020 	ldrb	r3, [r1, #32]
  60bb60:	e3530000 	cmp	r3, #0	; 0x0
  60bb64:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60bb68:	e5d43010 	ldrb	r3, [r4, #16]
  60bb6c:	e3530000 	cmp	r3, #0	; 0x0
  60bb70:	1a000003 	bne	60bb84 <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv+0x7c>
  60bb74:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60bb78:	ea0071e8 	b	628320 <_ZN7Vehicle8mobilizeEv>
  60bb7c:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60bb80:	eafd8c92 	b	56edd0 <_ZN9Character9resetMassEv>
  60bb84:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60bb88:	ea0071f6 	b	628368 <_ZN7Vehicle10immobilizeEv>
  60bb8c:	e1a00003 	mov	r0, r3
  60bb90:	e2841014 	add	r1, r4, #20	; 0x14
  60bb94:	ebf9dbb8 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60bb98:	eaffffe0 	b	60bb20 <_ZN14ScriptCommands20ObjectSetImmobilized5setupEv+0x18>
