/* _ZN14ScriptCommands15SystemCloseShop6createEP6Script
 * ScriptCommands::SystemCloseShop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32517
 * Address: 0x00612764  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32517
 * Status: analysis listing
 */

00612764 <_ZN14ScriptCommands15SystemCloseShop6createEP6Script>:
  612764:	e59f102c 	ldr	r1, [pc, #44]	; 612798 <_ZN14ScriptCommands15SystemCloseShop6createEP6Script+0x34>
  612768:	e3012c4e 	movw	r2, #7246	; 0x1c4e
  61276c:	e92d4070 	push	{r4, r5, r6, lr}
  612770:	e3a03001 	mov	r3, #1	; 0x1
  612774:	e1a04000 	mov	r4, r0
  612778:	e08f1001 	add	r1, pc, r1
  61277c:	e3a00010 	mov	r0, #16	; 0x10
  612780:	ebf5e6c9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612784:	e1a01004 	mov	r1, r4
  612788:	e1a05000 	mov	r5, r0
  61278c:	eb000014 	bl	6127e4 <_ZN14ScriptCommands15SystemCloseShopC1EP6Script>
  612790:	e1a00005 	mov	r0, r5
  612794:	e8bd8070 	pop	{r4, r5, r6, pc}
  612798:	00740c6c 	.word	0x00740c6c
