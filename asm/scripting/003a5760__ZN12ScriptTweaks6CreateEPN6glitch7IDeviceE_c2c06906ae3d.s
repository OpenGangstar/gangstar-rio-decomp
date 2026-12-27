/* _ZN12ScriptTweaks6CreateEPN6glitch7IDeviceE
 * ScriptTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28167
 * Address: 0x003a5760  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28167
 * Status: analysis listing
 */

003a5760 <_ZN12ScriptTweaks6CreateEPN6glitch7IDeviceE>:
  3a5760:	e59f102c 	ldr	r1, [pc, #44]	; 3a5794 <_ZN12ScriptTweaks6CreateEPN6glitch7IDeviceE+0x34>
  3a5764:	e30025e4 	movw	r2, #1508	; 0x5e4
  3a5768:	e92d4070 	push	{r4, r5, r6, lr}
  3a576c:	e3a03001 	mov	r3, #1	; 0x1
  3a5770:	e1a04000 	mov	r4, r0
  3a5774:	e08f1001 	add	r1, pc, r1
  3a5778:	e3a00060 	mov	r0, #96	; 0x60
  3a577c:	ebff9aca 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a5780:	e1a01004 	mov	r1, r4
  3a5784:	e1a05000 	mov	r5, r0
  3a5788:	eb000002 	bl	3a5798 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE>
  3a578c:	e1a00005 	mov	r0, r5
  3a5790:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a5794:	009858dc 	.word	0x009858dc
