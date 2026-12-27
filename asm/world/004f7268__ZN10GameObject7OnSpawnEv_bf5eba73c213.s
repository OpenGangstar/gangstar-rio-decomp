/* _ZN10GameObject7OnSpawnEv
 * GameObject::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23403
 * Address: 0x004f7268  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 23403
 * Status: analysis listing
 */

004f7268 <_ZN10GameObject7OnSpawnEv>:
  4f7268:	e92d4010 	push	{r4, lr}
  4f726c:	e1a04000 	mov	r4, r0
  4f7270:	ebfb51cf 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4f7274:	e3500000 	cmp	r0, #0	; 0x0
  4f7278:	0a000002 	beq	4f7288 <_ZN10GameObject7OnSpawnEv+0x20>
  4f727c:	e5941024 	ldr	r1, [r4, #36]
  4f7280:	e3510000 	cmp	r1, #0	; 0x0
  4f7284:	0a000006 	beq	4f72a4 <_ZN10GameObject7OnSpawnEv+0x3c>
  4f7288:	e1a00004 	mov	r0, r4
  4f728c:	ebfb5083 	bl	3cb4a0 <_ZN11LevelObject7OnSpawnEv>
  4f7290:	e1a00004 	mov	r0, r4
  4f7294:	e5943000 	ldr	r3, [r4]
  4f7298:	e1a0e00f 	mov	lr, pc
  4f729c:	e593f0c8 	ldr	pc, [r3, #200]
  4f72a0:	e8bd8010 	pop	{r4, pc}
  4f72a4:	e594c000 	ldr	ip, [r4]
  4f72a8:	e1a00004 	mov	r0, r4
  4f72ac:	e1a02001 	mov	r2, r1
  4f72b0:	e3a03001 	mov	r3, #1	; 0x1
  4f72b4:	e1a0e00f 	mov	lr, pc
  4f72b8:	e59cf004 	ldr	pc, [ip, #4]
  4f72bc:	e1a00004 	mov	r0, r4
  4f72c0:	ebfb51e3 	bl	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
  4f72c4:	eaffffef 	b	4f7288 <_ZN10GameObject7OnSpawnEv+0x20>
