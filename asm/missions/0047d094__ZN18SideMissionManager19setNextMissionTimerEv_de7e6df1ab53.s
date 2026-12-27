/* _ZN18SideMissionManager19setNextMissionTimerEv
 * SideMissionManager::setNextMissionTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7526
 * Address: 0x0047d094  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 7526
 * Status: analysis listing
 */

0047d094 <_ZN18SideMissionManager19setNextMissionTimerEv>:
  47d094:	e92d4010 	push	{r4, lr}
  47d098:	ebfbd112 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  47d09c:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  47d0a0:	e3413062 	movt	r3, #4194	; 0x1062
  47d0a4:	e0c31093 	smull	r1, r3, r3, r0
  47d0a8:	e1a02fc0 	asr	r2, r0, #31
  47d0ac:	e0623343 	rsb	r3, r2, r3, asr #6
  47d0b0:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  47d0b4:	e0600392 	mls	r0, r2, r3, r0
  47d0b8:	e59f300c 	ldr	r3, [pc, #12]	; 47d0cc <_ZN18SideMissionManager19setNextMissionTimerEv+0x38>
  47d0bc:	e79f2003 	ldr	r2, [pc, r3]
  47d0c0:	e2800e7d 	add	r0, r0, #2000	; 0x7d0
  47d0c4:	e5820000 	str	r0, [r2]
  47d0c8:	e8bd8010 	pop	{r4, pc}
  47d0cc:	00a09bb4 	.word	0x00a09bb4
