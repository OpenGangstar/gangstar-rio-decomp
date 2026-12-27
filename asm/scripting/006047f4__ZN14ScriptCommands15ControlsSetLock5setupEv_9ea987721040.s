/* _ZN14ScriptCommands15ControlsSetLock5setupEv
 * ScriptCommands::ControlsSetLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19661
 * Address: 0x006047f4  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19661
 * Status: analysis listing
 */

006047f4 <_ZN14ScriptCommands15ControlsSetLock5setupEv>:
  6047f4:	e92d4010 	push	{r4, lr}
  6047f8:	e59f4088 	ldr	r4, [pc, #136]	; 604888 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x94>
  6047fc:	e59f2088 	ldr	r2, [pc, #136]	; 60488c <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x98>
  604800:	e08f4004 	add	r4, pc, r4
  604804:	e5903004 	ldr	r3, [r0, #4]
  604808:	e7942002 	ldr	r2, [r4, r2]
  60480c:	e5933018 	ldr	r3, [r3, #24]
  604810:	e5922000 	ldr	r2, [r2]
  604814:	e1520003 	cmp	r2, r3
  604818:	0a000001 	beq	604824 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x30>
  60481c:	e3530000 	cmp	r3, #0	; 0x0
  604820:	18bd8010 	popne	{r4, pc}
  604824:	e5d03010 	ldrb	r3, [r0, #16]
  604828:	e3530000 	cmp	r3, #0	; 0x0
  60482c:	1a00000a 	bne	60485c <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x68>
  604830:	e59f0058 	ldr	r0, [pc, #88]	; 604890 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x9c>
  604834:	e08f0000 	add	r0, pc, r0
  604838:	eb0c01b2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60483c:	e59f2050 	ldr	r2, [pc, #80]	; 604894 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0xa0>
  604840:	e3073af4 	movw	r3, #31476	; 0x7af4
  604844:	e3403001 	movt	r3, #1	; 0x1
  604848:	e7942002 	ldr	r2, [r4, r2]
  60484c:	e5922000 	ldr	r2, [r2]
  604850:	e7920003 	ldr	r0, [r2, r3]
  604854:	e8bd4010 	pop	{r4, lr}
  604858:	eaf8e7c0 	b	43e760 <_ZN15CControlManager6unlockEv>
  60485c:	e59f0034 	ldr	r0, [pc, #52]	; 604898 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0xa4>
  604860:	e08f0000 	add	r0, pc, r0
  604864:	eb0c01a7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  604868:	e59f2024 	ldr	r2, [pc, #36]	; 604894 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0xa0>
  60486c:	e3073af4 	movw	r3, #31476	; 0x7af4
  604870:	e3403001 	movt	r3, #1	; 0x1
  604874:	e7942002 	ldr	r2, [r4, r2]
  604878:	e5922000 	ldr	r2, [r2]
  60487c:	e7920003 	ldr	r0, [r2, r3]
  604880:	e8bd4010 	pop	{r4, lr}
  604884:	eaf8e7b2 	b	43e754 <_ZN15CControlManager4lockEv>
  604888:	00880ca4 	.word	0x00880ca4
  60488c:	00003748 	.word	0x00003748
  604890:	0074f684 	.word	0x0074f684
  604894:	000047e0 	.word	0x000047e0
  604898:	0074f640 	.word	0x0074f640
