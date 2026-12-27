/* _ZN14ScriptCommands6Dialog14soundCompletedERN3vox13EmitterHandleEi
 * ScriptCommands::Dialog::soundCompleted(vox::EmitterHandle&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34410
 * Address: 0x00606564  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34410
 * Status: analysis listing
 */

00606564 <_ZN14ScriptCommands6Dialog14soundCompletedERN3vox13EmitterHandleEi>:
  606564:	e92d4070 	push	{r4, r5, r6, lr}
  606568:	e1a04000 	mov	r4, r0
  60656c:	e1a00001 	mov	r0, r1
  606570:	e2841038 	add	r1, r4, #56	; 0x38
  606574:	e1a05002 	mov	r5, r2
  606578:	eb0c479a 	bl	9183e8 <_ZNK3vox6HandleeqERKS0_>
  60657c:	e3500000 	cmp	r0, #0	; 0x0
  606580:	15845060 	strne	r5, [r4, #96]
  606584:	13a03001 	movne	r3, #1	; 0x1
  606588:	15c43064 	strbne	r3, [r4, #100]
  60658c:	e8bd8070 	pop	{r4, r5, r6, pc}
