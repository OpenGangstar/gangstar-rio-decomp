/* _ZN14ScriptCommands6Dialog16endSoundCallbackERN3vox13EmitterHandleEPvNS1_18EmitterExternStateE
 * ScriptCommands::Dialog::endSoundCallback(vox::EmitterHandle&, void*, vox::EmitterExternState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14901
 * Address: 0x00605cec  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14901
 * Status: analysis listing
 */

00605cec <_ZN14ScriptCommands6Dialog16endSoundCallbackERN3vox13EmitterHandleEPvNS1_18EmitterExternStateE>:
  605cec:	e3520004 	cmp	r2, #4	; 0x4
  605cf0:	e92d4010 	push	{r4, lr}
  605cf4:	e1a04000 	mov	r4, r0
  605cf8:	18bd8010 	popne	{r4, pc}
  605cfc:	ebf62bc7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605d00:	ebfd47ea 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  605d04:	e3500000 	cmp	r0, #0	; 0x0
  605d08:	08bd8010 	popeq	{r4, pc}
  605d0c:	ebf62bc3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605d10:	ebfd47e6 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  605d14:	eddf7a0b 	flds	s15, [pc, #44]
  605d18:	e1a01004 	mov	r1, r4
  605d1c:	e5902060 	ldr	r2, [r0, #96]
  605d20:	e1a03000 	mov	r3, r0
  605d24:	e2622000 	rsb	r2, r2, #0	; 0x0
  605d28:	ee072a10 	fmsr	s14, r2
  605d2c:	eeb87ac7 	fsitos	s14, s14
  605d30:	ee677a27 	fmuls	s15, s14, s15
  605d34:	eefd7ae7 	ftosizs	s15, s15
  605d38:	ee172a90 	fmrs	r2, s15
  605d3c:	edc37a18 	fsts	s15, [r3, #96]
  605d40:	e8bd4010 	pop	{r4, lr}
  605d44:	ea000206 	b	606564 <_ZN14ScriptCommands6Dialog14soundCompletedERN3vox13EmitterHandleEi>
  605d48:	3dcccccd 	.word	0x3dcccccd
