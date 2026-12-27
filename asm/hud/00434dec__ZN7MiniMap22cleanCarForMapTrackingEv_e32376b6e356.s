/* _ZN7MiniMap22cleanCarForMapTrackingEv
 * MiniMap::cleanCarForMapTracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5296
 * Address: 0x00434dec  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 5296
 * Status: analysis listing
 */

00434dec <_ZN7MiniMap22cleanCarForMapTrackingEv>:
  434dec:	e92d4070 	push	{r4, r5, r6, lr}
  434df0:	e5b0407c 	ldr	r4, [r0, #124]!
  434df4:	e1500004 	cmp	r0, r4
  434df8:	0a000008 	beq	434e20 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x34>
  434dfc:	e5943014 	ldr	r3, [r4, #20]
  434e00:	e3530000 	cmp	r3, #0	; 0x0
  434e04:	0a000002 	beq	434e14 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x28>
  434e08:	e5932024 	ldr	r2, [r3, #36]
  434e0c:	e3520000 	cmp	r2, #0	; 0x0
  434e10:	0a000003 	beq	434e24 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x38>
  434e14:	e5944000 	ldr	r4, [r4]
  434e18:	e1500004 	cmp	r0, r4
  434e1c:	1afffff6 	bne	434dfc <_ZN7MiniMap22cleanCarForMapTrackingEv+0x10>
  434e20:	e8bd8070 	pop	{r4, r5, r6, pc}
  434e24:	e593304c 	ldr	r3, [r3, #76]
  434e28:	e5d33020 	ldrb	r3, [r3, #32]
  434e2c:	e3530000 	cmp	r3, #0	; 0x0
  434e30:	0afffff7 	beq	434e14 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x28>
  434e34:	e5945018 	ldr	r5, [r4, #24]
  434e38:	e3550000 	cmp	r5, #0	; 0x0
  434e3c:	0a000003 	beq	434e50 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x64>
  434e40:	e1a00005 	mov	r0, r5
  434e44:	eb06c953 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  434e48:	e1a00005 	mov	r0, r5
  434e4c:	ebfd5e04 	bl	38c664 <_ZdlPv>
  434e50:	e1a00004 	mov	r0, r4
  434e54:	eb201977 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  434e58:	e1a00004 	mov	r0, r4
  434e5c:	e3a01000 	mov	r1, #0	; 0x0
  434e60:	e8bd4070 	pop	{r4, r5, r6, lr}
  434e64:	eafd5d45 	b	38c380 <_Z10CustomFreePvi>
