/* _ZNK12StoryManager8getLevelEi
 * StoryManager::getLevel(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19029
 * Address: 0x00462fac  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 19029
 * Status: analysis listing
 */

00462fac <_ZNK12StoryManager8getLevelEi>:
  462fac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  462fb0:	e5904028 	ldr	r4, [r0, #40]
  462fb4:	e590c024 	ldr	ip, [r0, #36]
  462fb8:	e06c4004 	rsb	r4, ip, r4
  462fbc:	e1a04144 	asr	r4, r4, #2
  462fc0:	e2540001 	subs	r0, r4, #1	; 0x1
  462fc4:	4a00000b 	bmi	462ff8 <_ZNK12StoryManager8getLevelEi+0x4c>
  462fc8:	e79c3100 	ldr	r3, [ip, r0, lsl #2]
  462fcc:	e1510003 	cmp	r1, r3
  462fd0:	b2443002 	sublt	r3, r4, #2	; 0x2
  462fd4:	b1a03103 	lsllt	r3, r3, #2
  462fd8:	ba000004 	blt	462ff0 <_ZNK12StoryManager8getLevelEi+0x44>
  462fdc:	ea000006 	b	462ffc <_ZNK12StoryManager8getLevelEi+0x50>
  462fe0:	e79c2003 	ldr	r2, [ip, r3]
  462fe4:	e2433004 	sub	r3, r3, #4	; 0x4
  462fe8:	e1520001 	cmp	r2, r1
  462fec:	da000002 	ble	462ffc <_ZNK12StoryManager8getLevelEi+0x50>
  462ff0:	e2500001 	subs	r0, r0, #1	; 0x1
  462ff4:	2afffff9 	bcs	462fe0 <_ZNK12StoryManager8getLevelEi+0x34>
  462ff8:	e1a00004 	mov	r0, r4
  462ffc:	e8bd0010 	pop	{r4}
  463000:	e12fff1e 	bx	lr
