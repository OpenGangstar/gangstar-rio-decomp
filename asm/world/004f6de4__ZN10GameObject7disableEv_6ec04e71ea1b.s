/* _ZN10GameObject7disableEv
 * GameObject::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5391
 * Address: 0x004f6de4  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 5391
 * Status: analysis listing
 */

004f6de4 <_ZN10GameObject7disableEv>:
  4f6de4:	e92d4010 	push	{r4, lr}
  4f6de8:	e1a04000 	mov	r4, r0
  4f6dec:	ebfb5500 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4f6df0:	e3500000 	cmp	r0, #0	; 0x0
  4f6df4:	08bd8010 	popeq	{r4, pc}
  4f6df8:	e59430b4 	ldr	r3, [r4, #180]
  4f6dfc:	e3130801 	tst	r3, #65536	; 0x10000
  4f6e00:	1a00001a 	bne	4f6e70 <_ZN10GameObject7disableEv+0x8c>
  4f6e04:	e1a00004 	mov	r0, r4
  4f6e08:	e5943000 	ldr	r3, [r4]
  4f6e0c:	e1a0e00f 	mov	lr, pc
  4f6e10:	e593f0c4 	ldr	pc, [r3, #196]
  4f6e14:	e3a01000 	mov	r1, #0	; 0x0
  4f6e18:	e5943000 	ldr	r3, [r4]
  4f6e1c:	e1a00004 	mov	r0, r4
  4f6e20:	e1a0e00f 	mov	lr, pc
  4f6e24:	e593f13c 	ldr	pc, [r3, #316]
  4f6e28:	e1a00004 	mov	r0, r4
  4f6e2c:	ebfb54bc 	bl	3cc124 <_ZN11LevelObject7disableEv>
  4f6e30:	e5943000 	ldr	r3, [r4]
  4f6e34:	e1a00004 	mov	r0, r4
  4f6e38:	e1a0e00f 	mov	lr, pc
  4f6e3c:	e593f0cc 	ldr	pc, [r3, #204]
  4f6e40:	e5d430ee 	ldrb	r3, [r4, #238]
  4f6e44:	e3530000 	cmp	r3, #0	; 0x0
  4f6e48:	08bd8010 	popeq	{r4, pc}
  4f6e4c:	e59400b0 	ldr	r0, [r4, #176]
  4f6e50:	e3500000 	cmp	r0, #0	; 0x0
  4f6e54:	08bd8010 	popeq	{r4, pc}
  4f6e58:	e1d030b4 	ldrh	r3, [r0, #4]
  4f6e5c:	e3130901 	tst	r3, #16384	; 0x4000
  4f6e60:	08bd8010 	popeq	{r4, pc}
  4f6e64:	e3a01000 	mov	r1, #0	; 0x0
  4f6e68:	e8bd4010 	pop	{r4, lr}
  4f6e6c:	ea11cd78 	b	96a454 <_ZN6b2Body9SetActiveEb>
  4f6e70:	e3a01000 	mov	r1, #0	; 0x0
  4f6e74:	e3a02001 	mov	r2, #1	; 0x1
  4f6e78:	e5943000 	ldr	r3, [r4]
  4f6e7c:	e1a00004 	mov	r0, r4
  4f6e80:	e1a0e00f 	mov	lr, pc
  4f6e84:	e593f144 	ldr	pc, [r3, #324]
  4f6e88:	ebfa6764 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f6e8c:	eb017876 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f6e90:	eaffffdb 	b	4f6e04 <_ZN10GameObject7disableEv+0x20>
