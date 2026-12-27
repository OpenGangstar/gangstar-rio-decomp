/* _ZN14ScriptCommands6CamSet4skipEv
 * ScriptCommands::CamSet::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11260
 * Address: 0x00604658  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11260
 * Status: analysis listing
 */

00604658 <_ZN14ScriptCommands6CamSet4skipEv>:
  604658:	e92d4010 	push	{r4, lr}
  60465c:	e5903004 	ldr	r3, [r0, #4]
  604660:	e24dd008 	sub	sp, sp, #8	; 0x8
  604664:	e5934018 	ldr	r4, [r3, #24]
  604668:	e3540000 	cmp	r4, #0	; 0x0
  60466c:	12444048 	subne	r4, r4, #72	; 0x48
  604670:	ebfbf3cb 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  604674:	e5804028 	str	r4, [r0, #40]
  604678:	ebfbf3c9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  60467c:	e3a0c000 	mov	ip, #0	; 0x0
  604680:	e1a0200c 	mov	r2, ip
  604684:	e3a01003 	mov	r1, #3	; 0x3
  604688:	e3a03000 	mov	r3, #0	; 0x0
  60468c:	e58dc000 	str	ip, [sp]
  604690:	ebfbf70a 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604694:	e28dd008 	add	sp, sp, #8	; 0x8
  604698:	e8bd8010 	pop	{r4, pc}
