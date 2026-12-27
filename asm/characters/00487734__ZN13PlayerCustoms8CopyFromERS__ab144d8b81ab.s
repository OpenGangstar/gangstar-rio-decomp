/* _ZN13PlayerCustoms8CopyFromERS_
 * PlayerCustoms::CopyFrom(PlayerCustoms&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2035
 * Address: 0x00487734  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2035
 * Status: analysis listing
 */

00487734 <_ZN13PlayerCustoms8CopyFromERS_>:
  487734:	e92d4070 	push	{r4, r5, r6, lr}
  487738:	e1a05001 	mov	r5, r1
  48773c:	e3a03000 	mov	r3, #0	; 0x0
  487740:	e1a04000 	mov	r4, r0
  487744:	e5803018 	str	r3, [r0, #24]
  487748:	e5803010 	str	r3, [r0, #16]
  48774c:	e5803014 	str	r3, [r0, #20]
  487750:	e5911010 	ldr	r1, [r1, #16]
  487754:	eb00000f 	bl	487798 <_ZN13PlayerCustoms7UnEquipEP10CustomItem>
  487758:	e1a00004 	mov	r0, r4
  48775c:	e5951014 	ldr	r1, [r5, #20]
  487760:	eb00000c 	bl	487798 <_ZN13PlayerCustoms7UnEquipEP10CustomItem>
  487764:	e1a00004 	mov	r0, r4
  487768:	e5951018 	ldr	r1, [r5, #24]
  48776c:	eb000009 	bl	487798 <_ZN13PlayerCustoms7UnEquipEP10CustomItem>
  487770:	e1a00004 	mov	r0, r4
  487774:	e5951010 	ldr	r1, [r5, #16]
  487778:	eb00007b 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  48777c:	e1a00004 	mov	r0, r4
  487780:	e5951014 	ldr	r1, [r5, #20]
  487784:	eb000078 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  487788:	e1a00004 	mov	r0, r4
  48778c:	e5951018 	ldr	r1, [r5, #24]
  487790:	e8bd4070 	pop	{r4, r5, r6, lr}
  487794:	ea000074 	b	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
