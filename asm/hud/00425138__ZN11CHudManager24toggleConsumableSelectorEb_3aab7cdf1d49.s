/* _ZN11CHudManager24toggleConsumableSelectorEb
 * CHudManager::toggleConsumableSelector(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30832
 * Address: 0x00425138  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 30832
 * Status: analysis listing
 */

00425138 <_ZN11CHudManager24toggleConsumableSelectorEb>:
  425138:	e3510000 	cmp	r1, #0	; 0x0
  42513c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  425140:	e1a04000 	mov	r4, r0
  425144:	0a00000a 	beq	425174 <_ZN11CHudManager24toggleConsumableSelectorEb+0x3c>
  425148:	ebfff73d 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  42514c:	e3500000 	cmp	r0, #0	; 0x0
  425150:	1a000014 	bne	4251a8 <_ZN11CHudManager24toggleConsumableSelectorEb+0x70>
  425154:	e5943004 	ldr	r3, [r4, #4]
  425158:	e3a05000 	mov	r5, #0	; 0x0
  42515c:	e3a04501 	mov	r4, #4194304	; 0x400000
  425160:	e1c360d8 	ldrd	r6, [r3, #8]
  425164:	e1860004 	orr	r0, r6, r4
  425168:	e1871005 	orr	r1, r7, r5
  42516c:	e1c300f8 	strd	r0, [r3, #8]
  425170:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425174:	e59030fc 	ldr	r3, [r0, #252]
  425178:	e3e05000 	mvn	r5, #0	; 0x0
  42517c:	e1a00003 	mov	r0, r3
  425180:	e5933000 	ldr	r3, [r3]
  425184:	e1a0e00f 	mov	lr, pc
  425188:	e593f010 	ldr	pc, [r3, #16]
  42518c:	e5943004 	ldr	r3, [r4, #4]
  425190:	e3e04501 	mvn	r4, #4194304	; 0x400000
  425194:	e1c360d8 	ldrd	r6, [r3, #8]
  425198:	e0060004 	and	r0, r6, r4
  42519c:	e0071005 	and	r1, r7, r5
  4251a0:	e1c300f8 	strd	r0, [r3, #8]
  4251a4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4251a8:	e59430fc 	ldr	r3, [r4, #252]
  4251ac:	e1a00003 	mov	r0, r3
  4251b0:	e5933000 	ldr	r3, [r3]
  4251b4:	e1a0e00f 	mov	lr, pc
  4251b8:	e593f014 	ldr	pc, [r3, #20]
  4251bc:	eaffffe4 	b	425154 <_ZN11CHudManager24toggleConsumableSelectorEb+0x1c>
