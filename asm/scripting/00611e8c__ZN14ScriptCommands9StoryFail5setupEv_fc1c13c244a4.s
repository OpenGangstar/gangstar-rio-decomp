/* _ZN14ScriptCommands9StoryFail5setupEv
 * ScriptCommands::StoryFail::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17919
 * Address: 0x00611e8c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17919
 * Status: analysis listing
 */

00611e8c <_ZN14ScriptCommands9StoryFail5setupEv>:
  611e8c:	e92d4010 	push	{r4, lr}
  611e90:	e1a04000 	mov	r4, r0
  611e94:	ebf93c00 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611e98:	ebf93f6b 	bl	461c4c <_ZN12StoryManager17isMissionSkippingEv>
  611e9c:	e3500000 	cmp	r0, #0	; 0x0
  611ea0:	18bd8010 	popne	{r4, pc}
  611ea4:	ebf93bfc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611ea8:	e5941010 	ldr	r1, [r4, #16]
  611eac:	ebf94169 	bl	462458 <_ZN12StoryManager18setFailureStringIDEi>
  611eb0:	ebf93bf9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611eb4:	e5941010 	ldr	r1, [r4, #16]
  611eb8:	e5900004 	ldr	r0, [r0, #4]
  611ebc:	ebfeebf3 	bl	5cce90 <_ZN7Mission15setFailureCauseEi>
  611ec0:	ebf93bf5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611ec4:	e3a01007 	mov	r1, #7	; 0x7
  611ec8:	e5900004 	ldr	r0, [r0, #4]
  611ecc:	e8bd4010 	pop	{r4, lr}
  611ed0:	eafeebec 	b	5cce88 <_ZN7Mission8setStateENS_6eStateE>
