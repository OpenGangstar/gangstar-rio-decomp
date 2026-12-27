/* _ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_
 * StoryManager::removeHitTarget(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25610
 * Address: 0x00461dbc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 25610
 * Status: analysis listing
 */

00461dbc <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>:
  461dbc:	e92d4010 	push	{r4, lr}
  461dc0:	e1a04001 	mov	r4, r1
  461dc4:	e8911002 	ldm	r1, {r1, ip}
  461dc8:	ea000002 	b	461dd8 <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_+0x1c>
  461dcc:	e4913004 	ldr	r3, [r1], #4
  461dd0:	e1530002 	cmp	r3, r2
  461dd4:	0a000002 	beq	461de4 <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_+0x28>
  461dd8:	e15c0001 	cmp	ip, r1
  461ddc:	1afffffa 	bne	461dcc <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_+0x10>
  461de0:	e8bd8010 	pop	{r4, pc}
  461de4:	e151000c 	cmp	r1, ip
  461de8:	e2410004 	sub	r0, r1, #4	; 0x4
  461dec:	0a000003 	beq	461e00 <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_+0x44>
  461df0:	e061200c 	rsb	r2, r1, ip
  461df4:	e3c22003 	bic	r2, r2, #3	; 0x3
  461df8:	ebfc3a0c 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  461dfc:	e594c004 	ldr	ip, [r4, #4]
  461e00:	e24cc004 	sub	ip, ip, #4	; 0x4
  461e04:	e584c004 	str	ip, [r4, #4]
  461e08:	e8bd8010 	pop	{r4, pc}
