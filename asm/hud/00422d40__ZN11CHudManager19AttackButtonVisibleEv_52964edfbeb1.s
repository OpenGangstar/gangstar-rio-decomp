/* _ZN11CHudManager19AttackButtonVisibleEv
 * CHudManager::AttackButtonVisible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13633
 * Address: 0x00422d40  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 13633
 * Status: analysis listing
 */

00422d40 <_ZN11CHudManager19AttackButtonVisibleEv>:
  422d40:	e92d4010 	push	{r4, lr}
  422d44:	e5903064 	ldr	r3, [r0, #100]
  422d48:	e1a04000 	mov	r4, r0
  422d4c:	e1a00003 	mov	r0, r3
  422d50:	e5933000 	ldr	r3, [r3]
  422d54:	e1a0e00f 	mov	lr, pc
  422d58:	e593f018 	ldr	pc, [r3, #24]
  422d5c:	e3500000 	cmp	r0, #0	; 0x0
  422d60:	0a000001 	beq	422d6c <_ZN11CHudManager19AttackButtonVisibleEv+0x2c>
  422d64:	e3a00001 	mov	r0, #1	; 0x1
  422d68:	e8bd8010 	pop	{r4, pc}
  422d6c:	e5943044 	ldr	r3, [r4, #68]
  422d70:	e1a00003 	mov	r0, r3
  422d74:	e5933000 	ldr	r3, [r3]
  422d78:	e1a0e00f 	mov	lr, pc
  422d7c:	e593f018 	ldr	pc, [r3, #24]
  422d80:	e3500000 	cmp	r0, #0	; 0x0
  422d84:	1afffff6 	bne	422d64 <_ZN11CHudManager19AttackButtonVisibleEv+0x24>
  422d88:	e5943078 	ldr	r3, [r4, #120]
  422d8c:	e1a00003 	mov	r0, r3
  422d90:	e5933000 	ldr	r3, [r3]
  422d94:	e1a0e00f 	mov	lr, pc
  422d98:	e593f018 	ldr	pc, [r3, #24]
  422d9c:	e3500000 	cmp	r0, #0	; 0x0
  422da0:	1affffef 	bne	422d64 <_ZN11CHudManager19AttackButtonVisibleEv+0x24>
  422da4:	e5943080 	ldr	r3, [r4, #128]
  422da8:	e1a00003 	mov	r0, r3
  422dac:	e5933000 	ldr	r3, [r3]
  422db0:	e1a0e00f 	mov	lr, pc
  422db4:	e593f018 	ldr	pc, [r3, #24]
  422db8:	e3500000 	cmp	r0, #0	; 0x0
  422dbc:	1affffe8 	bne	422d64 <_ZN11CHudManager19AttackButtonVisibleEv+0x24>
  422dc0:	e59430b8 	ldr	r3, [r4, #184]
  422dc4:	e1a00003 	mov	r0, r3
  422dc8:	e5933000 	ldr	r3, [r3]
  422dcc:	e1a0e00f 	mov	lr, pc
  422dd0:	e593f018 	ldr	pc, [r3, #24]
  422dd4:	e8bd8010 	pop	{r4, pc}
