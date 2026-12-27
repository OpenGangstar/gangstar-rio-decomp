/* _ZN7MiniMap24deregisterForMapTrackingEP11LevelObject
 * MiniMap::deregisterForMapTracking(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35366
 * Address: 0x00434e68  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 35366
 * Status: analysis listing
 */

00434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>:
  434e68:	e92d4070 	push	{r4, r5, r6, lr}
  434e6c:	e1a04000 	mov	r4, r0
  434e70:	e1a00001 	mov	r0, r1
  434e74:	e1a05001 	mov	r5, r1
  434e78:	ebfe578b 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  434e7c:	e3700001 	cmn	r0, #1	; 0x1
  434e80:	08bd8070 	popeq	{r4, r5, r6, pc}
  434e84:	e1a02004 	mov	r2, r4
  434e88:	e5b2407c 	ldr	r4, [r2, #124]!
  434e8c:	ea000003 	b	434ea0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x38>
  434e90:	e5943014 	ldr	r3, [r4, #20]
  434e94:	e1550003 	cmp	r5, r3
  434e98:	0a000003 	beq	434eac <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x44>
  434e9c:	e5944000 	ldr	r4, [r4]
  434ea0:	e1520004 	cmp	r2, r4
  434ea4:	1afffff9 	bne	434e90 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x28>
  434ea8:	e8bd8070 	pop	{r4, r5, r6, pc}
  434eac:	e5945018 	ldr	r5, [r4, #24]
  434eb0:	e3550000 	cmp	r5, #0	; 0x0
  434eb4:	0a000003 	beq	434ec8 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x60>
  434eb8:	e1a00005 	mov	r0, r5
  434ebc:	eb06c935 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  434ec0:	e1a00005 	mov	r0, r5
  434ec4:	ebfd5de6 	bl	38c664 <_ZdlPv>
  434ec8:	e1a00004 	mov	r0, r4
  434ecc:	eb201959 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  434ed0:	e1a00004 	mov	r0, r4
  434ed4:	e3a01000 	mov	r1, #0	; 0x0
  434ed8:	e8bd4070 	pop	{r4, r5, r6, lr}
  434edc:	eafd5d27 	b	38c380 <_Z10CustomFreePvi>
