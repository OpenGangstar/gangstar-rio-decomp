/* _ZN11CHudManager11hide_XPERIAEv
 * CHudManager::hide_XPERIA()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13877
 * Address: 0x00422a10  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 13877
 * Status: analysis listing
 */

00422a10 <_ZN11CHudManager11hide_XPERIAEv>:
  422a10:	e92d4010 	push	{r4, lr}
  422a14:	e5903004 	ldr	r3, [r0, #4]
  422a18:	e1a04000 	mov	r4, r0
  422a1c:	e1a00003 	mov	r0, r3
  422a20:	e5933000 	ldr	r3, [r3]
  422a24:	e1a0e00f 	mov	lr, pc
  422a28:	e593f00c 	ldr	pc, [r3, #12]
  422a2c:	e3500000 	cmp	r0, #0	; 0x0
  422a30:	0a00000b 	beq	422a64 <_ZN11CHudManager11hide_XPERIAEv+0x54>
  422a34:	e5940004 	ldr	r0, [r4, #4]
  422a38:	eb000e12 	bl	426288 <_ZN11CWalkingHud11hide_XPERIAEv>
  422a3c:	e5d43115 	ldrb	r3, [r4, #277]
  422a40:	e3530000 	cmp	r3, #0	; 0x0
  422a44:	08bd8010 	popeq	{r4, pc}
  422a48:	ebfda02a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  422a4c:	eb000231 	bl	423318 <_ZN11CHudManager16isMinimapVisibleEv>
  422a50:	e3500000 	cmp	r0, #0	; 0x0
  422a54:	18bd8010 	popne	{r4, pc}
  422a58:	ebfda026 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  422a5c:	e8bd4010 	pop	{r4, lr}
  422a60:	eaffffd7 	b	4229c4 <_ZN11CHudManager4showEv>
  422a64:	e5943004 	ldr	r3, [r4, #4]
  422a68:	e1a00003 	mov	r0, r3
  422a6c:	e5933000 	ldr	r3, [r3]
  422a70:	e1a0e00f 	mov	lr, pc
  422a74:	e593f014 	ldr	pc, [r3, #20]
  422a78:	e3500000 	cmp	r0, #0	; 0x0
  422a7c:	0a000005 	beq	422a98 <_ZN11CHudManager11hide_XPERIAEv+0x88>
  422a80:	e5940004 	ldr	r0, [r4, #4]
  422a84:	ebff443f 	bl	3f3b88 <_ZN10CFlyingHud11hide_XPERIAEv>
  422a88:	e5d43115 	ldrb	r3, [r4, #277]
  422a8c:	e3530000 	cmp	r3, #0	; 0x0
  422a90:	08bd8010 	popeq	{r4, pc}
  422a94:	eaffffeb 	b	422a48 <_ZN11CHudManager11hide_XPERIAEv+0x38>
  422a98:	e5943004 	ldr	r3, [r4, #4]
  422a9c:	e1a00003 	mov	r0, r3
  422aa0:	e5933000 	ldr	r3, [r3]
  422aa4:	e1a0e00f 	mov	lr, pc
  422aa8:	e593f010 	ldr	pc, [r3, #16]
  422aac:	e3500000 	cmp	r0, #0	; 0x0
  422ab0:	0affffe1 	beq	422a3c <_ZN11CHudManager11hide_XPERIAEv+0x2c>
  422ab4:	e5940004 	ldr	r0, [r4, #4]
  422ab8:	ebff3f2a 	bl	3f2768 <_ZN11CDrivingHud11hide_XPERIAEv>
  422abc:	eaffffde 	b	422a3c <_ZN11CHudManager11hide_XPERIAEv+0x2c>
