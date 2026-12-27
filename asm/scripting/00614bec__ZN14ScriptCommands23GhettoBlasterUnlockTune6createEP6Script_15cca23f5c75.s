/* _ZN14ScriptCommands23GhettoBlasterUnlockTune6createEP6Script
 * ScriptCommands::GhettoBlasterUnlockTune::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12514
 * Address: 0x00614bec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12514
 * Status: analysis listing
 */

00614bec <_ZN14ScriptCommands23GhettoBlasterUnlockTune6createEP6Script>:
  614bec:	e59f102c 	ldr	r1, [pc, #44]	; 614c20 <_ZN14ScriptCommands23GhettoBlasterUnlockTune6createEP6Script+0x34>
  614bf0:	e3012f4b 	movw	r2, #8011	; 0x1f4b
  614bf4:	e92d4070 	push	{r4, r5, r6, lr}
  614bf8:	e3a03001 	mov	r3, #1	; 0x1
  614bfc:	e1a04000 	mov	r4, r0
  614c00:	e08f1001 	add	r1, pc, r1
  614c04:	e3a00014 	mov	r0, #20	; 0x14
  614c08:	ebf5dda7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614c0c:	e1a01004 	mov	r1, r4
  614c10:	e1a05000 	mov	r5, r0
  614c14:	eb00001b 	bl	614c88 <_ZN14ScriptCommands23GhettoBlasterUnlockTuneC1EP6Script>
  614c18:	e1a00005 	mov	r0, r5
  614c1c:	e8bd8070 	pop	{r4, r5, r6, pc}
  614c20:	0073e7e4 	.word	0x0073e7e4
