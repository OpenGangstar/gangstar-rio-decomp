/* _ZN12StoryManager11missionSkipEv
 * StoryManager::missionSkip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29558
 * Address: 0x00461ba8  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 29558
 * Status: analysis listing
 */

00461ba8 <_ZN12StoryManager11missionSkipEv>:
  461ba8:	e92d4070 	push	{r4, r5, r6, lr}
  461bac:	e1a04000 	mov	r4, r0
  461bb0:	ebfffcb9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  461bb4:	e5903004 	ldr	r3, [r0, #4]
  461bb8:	e5936014 	ldr	r6, [r3, #20]
  461bbc:	ebfffcb6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  461bc0:	e5900004 	ldr	r0, [r0, #4]
  461bc4:	eb05acc3 	bl	5cced8 <_ZN7Mission32SendTrackingInfoOfSkippedMissionEv>
  461bc8:	ebfcbc14 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  461bcc:	e3e02000 	mvn	r2, #0	; 0x0
  461bd0:	e3a01002 	mov	r1, #2	; 0x2
  461bd4:	e5905014 	ldr	r5, [r0, #20]
  461bd8:	e1a00005 	mov	r0, r5
  461bdc:	eb008643 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  461be0:	ebfcbc0e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  461be4:	e3a0107c 	mov	r1, #124	; 0x7c
  461be8:	eb03d582 	bl	5571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>
  461bec:	ebfffcaa 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  461bf0:	e1a01006 	mov	r1, r6
  461bf4:	e5900004 	ldr	r0, [r0, #4]
  461bf8:	eb05aa0e 	bl	5cc438 <_ZN7Mission6resumeEi>
  461bfc:	e3e01000 	mvn	r1, #0	; 0x0
  461c00:	e1a00005 	mov	r0, r5
  461c04:	eb008503 	bl	483018 <_ZN6Script10skipInGameEi>
  461c08:	e1a00004 	mov	r0, r4
  461c0c:	eb00001a 	bl	461c7c <_ZN12StoryManager19restoreInvulnerableEv>
  461c10:	e1a00004 	mov	r0, r4
  461c14:	eb000029 	bl	461cc0 <_ZN12StoryManager17restoreArrestableEv>
  461c18:	e1a00004 	mov	r0, r4
  461c1c:	eb000007 	bl	461c40 <_ZN12StoryManager18endMissionSkippingEv>
  461c20:	ebfca3b4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  461c24:	ebff0366 	bl	4229c4 <_ZN11CHudManager4showEv>
  461c28:	ebfca3b2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  461c2c:	e8bd4070 	pop	{r4, r5, r6, lr}
  461c30:	eaff0ace 	b	424770 <_ZN11CHudManager14activateScreenEv>
