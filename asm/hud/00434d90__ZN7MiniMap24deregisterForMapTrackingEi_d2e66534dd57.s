/* _ZN7MiniMap24deregisterForMapTrackingEi
 * MiniMap::deregisterForMapTracking(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10068
 * Address: 0x00434d90  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 10068
 * Status: analysis listing
 */

00434d90 <_ZN7MiniMap24deregisterForMapTrackingEi>:
  434d90:	e3710001 	cmn	r1, #1	; 0x1
  434d94:	e92d4070 	push	{r4, r5, r6, lr}
  434d98:	15b0407c 	ldrne	r4, [r0, #124]!
  434d9c:	1a000005 	bne	434db8 <_ZN7MiniMap24deregisterForMapTrackingEi+0x28>
  434da0:	e8bd8070 	pop	{r4, r5, r6, pc}
  434da4:	e5945018 	ldr	r5, [r4, #24]
  434da8:	e5953010 	ldr	r3, [r5, #16]
  434dac:	e1510003 	cmp	r1, r3
  434db0:	0a000003 	beq	434dc4 <_ZN7MiniMap24deregisterForMapTrackingEi+0x34>
  434db4:	e5944000 	ldr	r4, [r4]
  434db8:	e1500004 	cmp	r0, r4
  434dbc:	1afffff8 	bne	434da4 <_ZN7MiniMap24deregisterForMapTrackingEi+0x14>
  434dc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  434dc4:	e1a00005 	mov	r0, r5
  434dc8:	eb06c972 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  434dcc:	e1a00005 	mov	r0, r5
  434dd0:	ebfd5e23 	bl	38c664 <_ZdlPv>
  434dd4:	e1a00004 	mov	r0, r4
  434dd8:	eb201996 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  434ddc:	e1a00004 	mov	r0, r4
  434de0:	e3a01000 	mov	r1, #0	; 0x0
  434de4:	e8bd4070 	pop	{r4, r5, r6, lr}
  434de8:	eafd5d64 	b	38c380 <_Z10CustomFreePvi>
