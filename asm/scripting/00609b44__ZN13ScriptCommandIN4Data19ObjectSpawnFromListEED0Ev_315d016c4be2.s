/* _ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED0Ev
 * ScriptCommand<Data::ObjectSpawnFromList>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25315
 * Address: 0x00609b44  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25315
 * Status: analysis listing
 */

00609b44 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED0Ev>:
  609b44:	e59f3034 	ldr	r3, [pc, #52]	; 609b80 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED0Ev+0x3c>
  609b48:	e59f2034 	ldr	r2, [pc, #52]	; 609b84 <_ZN13ScriptCommandIN4Data19ObjectSpawnFromListEED0Ev+0x40>
  609b4c:	e08f3003 	add	r3, pc, r3
  609b50:	e92d4010 	push	{r4, lr}
  609b54:	e7932002 	ldr	r2, [r3, r2]
  609b58:	e1a04000 	mov	r4, r0
  609b5c:	e2823048 	add	r3, r2, #72	; 0x48
  609b60:	e2822008 	add	r2, r2, #8	; 0x8
  609b64:	e5842000 	str	r2, [r4]
  609b68:	e5a03008 	str	r3, [r0, #8]!
  609b6c:	ebff8aa4 	bl	5ec604 <_ZN4Data19ObjectSpawnFromListD2Ev>
  609b70:	e1a00004 	mov	r0, r4
  609b74:	ebf60aba 	bl	38c664 <_ZdlPv>
  609b78:	e1a00004 	mov	r0, r4
  609b7c:	e8bd8010 	pop	{r4, pc}
  609b80:	0087b958 	.word	0x0087b958
  609b84:	00002adc 	.word	0x00002adc
