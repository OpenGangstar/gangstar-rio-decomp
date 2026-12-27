/* _ZN11CHudManager11show_XPERIAEv
 * CHudManager::show_XPERIA()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33065
 * Address: 0x00422ac0  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 33065
 * Status: analysis listing
 */

00422ac0 <_ZN11CHudManager11show_XPERIAEv>:
  422ac0:	e92d4010 	push	{r4, lr}
  422ac4:	e5903004 	ldr	r3, [r0, #4]
  422ac8:	e1a04000 	mov	r4, r0
  422acc:	e1a00003 	mov	r0, r3
  422ad0:	e5933000 	ldr	r3, [r3]
  422ad4:	e1a0e00f 	mov	lr, pc
  422ad8:	e593f008 	ldr	pc, [r3, #8]
  422adc:	e3500000 	cmp	r0, #0	; 0x0
  422ae0:	18bd8010 	popne	{r4, pc}
  422ae4:	e5943004 	ldr	r3, [r4, #4]
  422ae8:	e1a00003 	mov	r0, r3
  422aec:	e5933000 	ldr	r3, [r3]
  422af0:	e1a0e00f 	mov	lr, pc
  422af4:	e593f00c 	ldr	pc, [r3, #12]
  422af8:	e3500000 	cmp	r0, #0	; 0x0
  422afc:	1a00000d 	bne	422b38 <_ZN11CHudManager11show_XPERIAEv+0x78>
  422b00:	e5943004 	ldr	r3, [r4, #4]
  422b04:	e1a00003 	mov	r0, r3
  422b08:	e5933000 	ldr	r3, [r3]
  422b0c:	e1a0e00f 	mov	lr, pc
  422b10:	e593f014 	ldr	pc, [r3, #20]
  422b14:	e3500000 	cmp	r0, #0	; 0x0
  422b18:	1a000006 	bne	422b38 <_ZN11CHudManager11show_XPERIAEv+0x78>
  422b1c:	e5943004 	ldr	r3, [r4, #4]
  422b20:	e1a00003 	mov	r0, r3
  422b24:	e5933000 	ldr	r3, [r3]
  422b28:	e1a0e00f 	mov	lr, pc
  422b2c:	e593f010 	ldr	pc, [r3, #16]
  422b30:	e3500000 	cmp	r0, #0	; 0x0
  422b34:	08bd8010 	popeq	{r4, pc}
  422b38:	e5943004 	ldr	r3, [r4, #4]
  422b3c:	e1a00003 	mov	r0, r3
  422b40:	e5933000 	ldr	r3, [r3]
  422b44:	e1a0e00f 	mov	lr, pc
  422b48:	e593f000 	ldr	pc, [r3]
  422b4c:	e8bd8010 	pop	{r4, pc}
