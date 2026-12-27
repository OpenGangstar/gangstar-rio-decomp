/* _ZN7MiniMap27deregisterAllForMapTrackingEv
 * MiniMap::deregisterAllForMapTracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22643
 * Address: 0x00434d20  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 22643
 * Status: analysis listing
 */

00434d20 <_ZN7MiniMap27deregisterAllForMapTrackingEv>:
  434d20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  434d24:	e1a05000 	mov	r5, r0
  434d28:	e1a06000 	mov	r6, r0
  434d2c:	e5b5407c 	ldr	r4, [r5, #124]!
  434d30:	e1540005 	cmp	r4, r5
  434d34:	0a000012 	beq	434d84 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x64>
  434d38:	e5947018 	ldr	r7, [r4, #24]
  434d3c:	e2570000 	subs	r0, r7, #0	; 0x0
  434d40:	0a000002 	beq	434d50 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x30>
  434d44:	eb06c993 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  434d48:	e1a00007 	mov	r0, r7
  434d4c:	ebfd5e44 	bl	38c664 <_ZdlPv>
  434d50:	e5944000 	ldr	r4, [r4]
  434d54:	e1550004 	cmp	r5, r4
  434d58:	1afffff6 	bne	434d38 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x18>
  434d5c:	e596007c 	ldr	r0, [r6, #124]
  434d60:	e1550000 	cmp	r5, r0
  434d64:	0a000005 	beq	434d80 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x60>
  434d68:	e5904000 	ldr	r4, [r0]
  434d6c:	e3a01000 	mov	r1, #0	; 0x0
  434d70:	ebfd5d82 	bl	38c380 <_Z10CustomFreePvi>
  434d74:	e1550004 	cmp	r5, r4
  434d78:	e1a00004 	mov	r0, r4
  434d7c:	1afffff9 	bne	434d68 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x48>
  434d80:	e1a04005 	mov	r4, r5
  434d84:	e5864080 	str	r4, [r6, #128]
  434d88:	e586407c 	str	r4, [r6, #124]
  434d8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
