/* _ZN11CHudManager18EnterVehileVisibleEv
 * CHudManager::EnterVehileVisible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12265
 * Address: 0x00422cc4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 12265
 * Status: analysis listing
 */

00422cc4 <_ZN11CHudManager18EnterVehileVisibleEv>:
  422cc4:	e92d4010 	push	{r4, lr}
  422cc8:	e5903058 	ldr	r3, [r0, #88]
  422ccc:	e1a04000 	mov	r4, r0
  422cd0:	e1a00003 	mov	r0, r3
  422cd4:	e5933000 	ldr	r3, [r3]
  422cd8:	e1a0e00f 	mov	lr, pc
  422cdc:	e593f018 	ldr	pc, [r3, #24]
  422ce0:	e3500000 	cmp	r0, #0	; 0x0
  422ce4:	0a000001 	beq	422cf0 <_ZN11CHudManager18EnterVehileVisibleEv+0x2c>
  422ce8:	e3a00001 	mov	r0, #1	; 0x1
  422cec:	e8bd8010 	pop	{r4, pc}
  422cf0:	e5943040 	ldr	r3, [r4, #64]
  422cf4:	e1a00003 	mov	r0, r3
  422cf8:	e5933000 	ldr	r3, [r3]
  422cfc:	e1a0e00f 	mov	lr, pc
  422d00:	e593f018 	ldr	pc, [r3, #24]
  422d04:	e3500000 	cmp	r0, #0	; 0x0
  422d08:	1afffff6 	bne	422ce8 <_ZN11CHudManager18EnterVehileVisibleEv+0x24>
  422d0c:	e5943074 	ldr	r3, [r4, #116]
  422d10:	e1a00003 	mov	r0, r3
  422d14:	e5933000 	ldr	r3, [r3]
  422d18:	e1a0e00f 	mov	lr, pc
  422d1c:	e593f018 	ldr	pc, [r3, #24]
  422d20:	e3500000 	cmp	r0, #0	; 0x0
  422d24:	1affffef 	bne	422ce8 <_ZN11CHudManager18EnterVehileVisibleEv+0x24>
  422d28:	e594307c 	ldr	r3, [r4, #124]
  422d2c:	e1a00003 	mov	r0, r3
  422d30:	e5933000 	ldr	r3, [r3]
  422d34:	e1a0e00f 	mov	lr, pc
  422d38:	e593f018 	ldr	pc, [r3, #24]
  422d3c:	e8bd8010 	pop	{r4, pc}
