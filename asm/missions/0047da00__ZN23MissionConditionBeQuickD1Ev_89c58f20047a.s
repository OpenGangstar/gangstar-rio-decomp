/* _ZN23MissionConditionBeQuickD1Ev
 * MissionConditionBeQuick::~MissionConditionBeQuick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16499
 * Address: 0x0047da00  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16499
 * Status: analysis listing
 */

0047da00 <_ZN23MissionConditionBeQuickD1Ev>:
  47da00:	e59f3058 	ldr	r3, [pc, #88]	; 47da60 <_ZN23MissionConditionBeQuickD1Ev+0x60>
  47da04:	e59f2058 	ldr	r2, [pc, #88]	; 47da64 <_ZN23MissionConditionBeQuickD1Ev+0x64>
  47da08:	e08f3003 	add	r3, pc, r3
  47da0c:	e92d4010 	push	{r4, lr}
  47da10:	e7932002 	ldr	r2, [r3, r2]
  47da14:	e24dd008 	sub	sp, sp, #8	; 0x8
  47da18:	e1a04000 	mov	r4, r0
  47da1c:	e2822008 	add	r2, r2, #8	; 0x8
  47da20:	e5802000 	str	r2, [r0]
  47da24:	ebfc4bf8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47da28:	e5903004 	ldr	r3, [r0, #4]
  47da2c:	e3530000 	cmp	r3, #0	; 0x0
  47da30:	0a000007 	beq	47da54 <_ZN23MissionConditionBeQuickD1Ev+0x54>
  47da34:	ebfc4bf4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47da38:	e3a0c000 	mov	ip, #0	; 0x0
  47da3c:	e1a0100c 	mov	r1, ip
  47da40:	e1a0200c 	mov	r2, ip
  47da44:	e1a0300c 	mov	r3, ip
  47da48:	e5900004 	ldr	r0, [r0, #4]
  47da4c:	e58dc000 	str	ip, [sp]
  47da50:	eb04fe5e 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47da54:	e1a00004 	mov	r0, r4
  47da58:	e28dd008 	add	sp, sp, #8	; 0x8
  47da5c:	e8bd8010 	pop	{r4, pc}
  47da60:	00a07a9c 	.word	0x00a07a9c
  47da64:	000024c4 	.word	0x000024c4
