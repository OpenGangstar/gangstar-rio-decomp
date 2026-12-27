/* _ZN18SideMissionManager18isMissionAvailableEv
 * SideMissionManager::isMissionAvailable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15626
 * Address: 0x0047d02c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 15626
 * Status: analysis listing
 */

0047d02c <_ZN18SideMissionManager18isMissionAvailableEv>:
  47d02c:	e92d4010 	push	{r4, lr}
  47d030:	eb000010 	bl	47d078 <_ZN18SideMissionManager15isInSideMissionEv>
  47d034:	e3500000 	cmp	r0, #0	; 0x0
  47d038:	0a000001 	beq	47d044 <_ZN18SideMissionManager18isMissionAvailableEv+0x18>
  47d03c:	e3a00000 	mov	r0, #0	; 0x0
  47d040:	e8bd8010 	pop	{r4, pc}
  47d044:	ebff8f94 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  47d048:	e5900004 	ldr	r0, [r0, #4]
  47d04c:	eb053f91 	bl	5cce98 <_ZNK7Mission8getStateEv>
  47d050:	e3500005 	cmp	r0, #5	; 0x5
  47d054:	0afffff8 	beq	47d03c <_ZN18SideMissionManager18isMissionAvailableEv+0x10>
  47d058:	e59f3014 	ldr	r3, [pc, #20]	; 47d074 <_ZN18SideMissionManager18isMissionAvailableEv+0x48>
  47d05c:	e79f3003 	ldr	r3, [pc, r3]
  47d060:	e5930000 	ldr	r0, [r3]
  47d064:	e3500000 	cmp	r0, #0	; 0x0
  47d068:	c3a00000 	movgt	r0, #0	; 0x0
  47d06c:	d3a00001 	movle	r0, #1	; 0x1
  47d070:	e8bd8010 	pop	{r4, pc}
  47d074:	00a09c14 	.word	0x00a09c14
