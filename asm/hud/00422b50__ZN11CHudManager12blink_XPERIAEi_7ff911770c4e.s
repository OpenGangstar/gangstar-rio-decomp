/* _ZN11CHudManager12blink_XPERIAEi
 * CHudManager::blink_XPERIA(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30193
 * Address: 0x00422b50  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 30193
 * Status: analysis listing
 */

00422b50 <_ZN11CHudManager12blink_XPERIAEi>:
  422b50:	e92d4010 	push	{r4, lr}
  422b54:	e1a04000 	mov	r4, r0
  422b58:	e351000b 	cmp	r1, #11	; 0xb
  422b5c:	908ff101 	addls	pc, pc, r1, lsl #2
  422b60:	ea000010 	b	422ba8 <_ZN11CHudManager12blink_XPERIAEi+0x58>
  422b64:	ea000010 	b	422bac <_ZN11CHudManager12blink_XPERIAEi+0x5c>
  422b68:	ea000014 	b	422bc0 <_ZN11CHudManager12blink_XPERIAEi+0x70>
  422b6c:	ea00001c 	b	422be4 <_ZN11CHudManager12blink_XPERIAEi+0x94>
  422b70:	ea000030 	b	422c38 <_ZN11CHudManager12blink_XPERIAEi+0xe8>
  422b74:	ea000034 	b	422c4c <_ZN11CHudManager12blink_XPERIAEi+0xfc>
  422b78:	ea000038 	b	422c60 <_ZN11CHudManager12blink_XPERIAEi+0x110>
  422b7c:	ea00003c 	b	422c74 <_ZN11CHudManager12blink_XPERIAEi+0x124>
  422b80:	ea000040 	b	422c88 <_ZN11CHudManager12blink_XPERIAEi+0x138>
  422b84:	ea000044 	b	422c9c <_ZN11CHudManager12blink_XPERIAEi+0x14c>
  422b88:	ea000006 	b	422ba8 <_ZN11CHudManager12blink_XPERIAEi+0x58>
  422b8c:	ea000047 	b	422cb0 <_ZN11CHudManager12blink_XPERIAEi+0x160>
  422b90:	eaffffff 	b	422b94 <_ZN11CHudManager12blink_XPERIAEi+0x44>
  422b94:	e3a01000 	mov	r1, #0	; 0x0
  422b98:	e59000a8 	ldr	r0, [r0, #168]
  422b9c:	e1a02001 	mov	r2, r1
  422ba0:	e8bd4010 	pop	{r4, lr}
  422ba4:	ea004023 	b	432c38 <_ZN10HudElement5blinkEbb>
  422ba8:	e8bd8010 	pop	{r4, pc}
  422bac:	e3a01000 	mov	r1, #0	; 0x0
  422bb0:	e5900038 	ldr	r0, [r0, #56]
  422bb4:	e1a02001 	mov	r2, r1
  422bb8:	e8bd4010 	pop	{r4, lr}
  422bbc:	ea00401d 	b	432c38 <_ZN10HudElement5blinkEbb>
  422bc0:	e3a01000 	mov	r1, #0	; 0x0
  422bc4:	e5900070 	ldr	r0, [r0, #112]
  422bc8:	e1a02001 	mov	r2, r1
  422bcc:	eb004019 	bl	432c38 <_ZN10HudElement5blinkEbb>
  422bd0:	e3a01000 	mov	r1, #0	; 0x0
  422bd4:	e594003c 	ldr	r0, [r4, #60]
  422bd8:	e1a02001 	mov	r2, r1
  422bdc:	e8bd4010 	pop	{r4, lr}
  422be0:	ea004014 	b	432c38 <_ZN10HudElement5blinkEbb>
  422be4:	e3a01000 	mov	r1, #0	; 0x0
  422be8:	e5900068 	ldr	r0, [r0, #104]
  422bec:	e1a02001 	mov	r2, r1
  422bf0:	eb004010 	bl	432c38 <_ZN10HudElement5blinkEbb>
  422bf4:	e3a01000 	mov	r1, #0	; 0x0
  422bf8:	e1a02001 	mov	r2, r1
  422bfc:	e5940048 	ldr	r0, [r4, #72]
  422c00:	eb00400c 	bl	432c38 <_ZN10HudElement5blinkEbb>
  422c04:	e3a01000 	mov	r1, #0	; 0x0
  422c08:	e1a02001 	mov	r2, r1
  422c0c:	e5940050 	ldr	r0, [r4, #80]
  422c10:	eb004008 	bl	432c38 <_ZN10HudElement5blinkEbb>
  422c14:	e3a01000 	mov	r1, #0	; 0x0
  422c18:	e1a02001 	mov	r2, r1
  422c1c:	e594004c 	ldr	r0, [r4, #76]
  422c20:	eb004004 	bl	432c38 <_ZN10HudElement5blinkEbb>
  422c24:	e3a01000 	mov	r1, #0	; 0x0
  422c28:	e5940054 	ldr	r0, [r4, #84]
  422c2c:	e1a02001 	mov	r2, r1
  422c30:	e8bd4010 	pop	{r4, lr}
  422c34:	ea003fff 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c38:	e3a01000 	mov	r1, #0	; 0x0
  422c3c:	e5900064 	ldr	r0, [r0, #100]
  422c40:	e1a02001 	mov	r2, r1
  422c44:	e8bd4010 	pop	{r4, lr}
  422c48:	ea003ffa 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c4c:	e3a01000 	mov	r1, #0	; 0x0
  422c50:	e5900058 	ldr	r0, [r0, #88]
  422c54:	e1a02001 	mov	r2, r1
  422c58:	e8bd4010 	pop	{r4, lr}
  422c5c:	ea003ff5 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c60:	e3a01000 	mov	r1, #0	; 0x0
  422c64:	e5900060 	ldr	r0, [r0, #96]
  422c68:	e1a02001 	mov	r2, r1
  422c6c:	e8bd4010 	pop	{r4, lr}
  422c70:	ea003ff0 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c74:	e3a01000 	mov	r1, #0	; 0x0
  422c78:	e59000f8 	ldr	r0, [r0, #248]
  422c7c:	e1a02001 	mov	r2, r1
  422c80:	e8bd4010 	pop	{r4, lr}
  422c84:	ea003feb 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c88:	e3a01000 	mov	r1, #0	; 0x0
  422c8c:	e5900084 	ldr	r0, [r0, #132]
  422c90:	e1a02001 	mov	r2, r1
  422c94:	e8bd4010 	pop	{r4, lr}
  422c98:	ea003fe6 	b	432c38 <_ZN10HudElement5blinkEbb>
  422c9c:	e3a01000 	mov	r1, #0	; 0x0
  422ca0:	e5900088 	ldr	r0, [r0, #136]
  422ca4:	e1a02001 	mov	r2, r1
  422ca8:	e8bd4010 	pop	{r4, lr}
  422cac:	ea003fe1 	b	432c38 <_ZN10HudElement5blinkEbb>
  422cb0:	e3a01000 	mov	r1, #0	; 0x0
  422cb4:	e590009c 	ldr	r0, [r0, #156]
  422cb8:	e1a02001 	mov	r2, r1
  422cbc:	e8bd4010 	pop	{r4, lr}
  422cc0:	ea003fdc 	b	432c38 <_ZN10HudElement5blinkEbb>
