/* _ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED1Ev
 * ScriptCommand<Data::ObjectSpawnFromList>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36283
 * Address: 0x00609b00  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36283
 * Status: analysis listing
 */

00609b00 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED1Ev>:
  609b00:	e59f302c 	ldr	r3, [pc, #44]	; 609b34 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED1Ev+0x34>
  609b04:	e59f202c 	ldr	r2, [pc, #44]	; 609b38 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED1Ev+0x38>
  609b08:	e08f3003 	add	r3, pc, r3
  609b0c:	e92d4010 	push	{r4, lr}
  609b10:	e7932002 	ldr	r2, [r3, r2]
  609b14:	e1a04000 	mov	r4, r0
  609b18:	e2823048 	add	r3, r2, #72	; 0x48
  609b1c:	e2822008 	add	r2, r2, #8	; 0x8
  609b20:	e5842000 	str	r2, [r4]
  609b24:	e5a03008 	str	r3, [r0, #8]!
  609b28:	ebff8ab5 	bl	5ec604 <_ZN4Data19ObjectSpawnFromListD2Ev>
  609b2c:	e1a00004 	mov	r0, r4
  609b30:	e8bd8010 	pop	{r4, pc}
  609b34:	0087b99c 	.word	0x0087b99c
  609b38:	00002adc 	.word	0x00002adc
