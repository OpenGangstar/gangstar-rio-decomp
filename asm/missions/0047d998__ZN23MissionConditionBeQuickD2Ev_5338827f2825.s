/* _ZN23MissionConditionBeQuickD2Ev
 * MissionConditionBeQuick::~MissionConditionBeQuick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13316
 * Address: 0x0047d998  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13316
 * Status: analysis listing
 */

0047d998 <_ZN23MissionConditionBeQuickD2Ev>:
  47d998:	e59f3058 	ldr	r3, [pc, #88]	; 47d9f8 <_ZN23MissionConditionBeQuickD2Ev+0x60>
  47d99c:	e59f2058 	ldr	r2, [pc, #88]	; 47d9fc <_ZN23MissionConditionBeQuickD2Ev+0x64>
  47d9a0:	e08f3003 	add	r3, pc, r3
  47d9a4:	e92d4010 	push	{r4, lr}
  47d9a8:	e7932002 	ldr	r2, [r3, r2]
  47d9ac:	e24dd008 	sub	sp, sp, #8	; 0x8
  47d9b0:	e1a04000 	mov	r4, r0
  47d9b4:	e2822008 	add	r2, r2, #8	; 0x8
  47d9b8:	e5802000 	str	r2, [r0]
  47d9bc:	ebfc4c12 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47d9c0:	e5903004 	ldr	r3, [r0, #4]
  47d9c4:	e3530000 	cmp	r3, #0	; 0x0
  47d9c8:	0a000007 	beq	47d9ec <_ZN23MissionConditionBeQuickD2Ev+0x54>
  47d9cc:	ebfc4c0e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47d9d0:	e3a0c000 	mov	ip, #0	; 0x0
  47d9d4:	e1a0100c 	mov	r1, ip
  47d9d8:	e1a0200c 	mov	r2, ip
  47d9dc:	e1a0300c 	mov	r3, ip
  47d9e0:	e5900004 	ldr	r0, [r0, #4]
  47d9e4:	e58dc000 	str	ip, [sp]
  47d9e8:	eb04fe78 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47d9ec:	e1a00004 	mov	r0, r4
  47d9f0:	e28dd008 	add	sp, sp, #8	; 0x8
  47d9f4:	e8bd8010 	pop	{r4, pc}
  47d9f8:	00a07b04 	.word	0x00a07b04
  47d9fc:	000024c4 	.word	0x000024c4
