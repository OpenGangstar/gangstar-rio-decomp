/* _ZN14ScriptCommands16IngameTextSetVar5setupEv
 * ScriptCommands::IngameTextSetVar::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6780
 * Address: 0x0060684c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6780
 * Status: analysis listing
 */

0060684c <_ZN14ScriptCommands16IngameTextSetVar5setupEv>:
  60684c:	e92d4070 	push	{r4, r5, r6, lr}
  606850:	e5901010 	ldr	r1, [r0, #16]
  606854:	e1a04000 	mov	r4, r0
  606858:	e3710001 	cmn	r1, #1	; 0x1
  60685c:	0a00000c 	beq	606894 <_ZN14ScriptCommands16IngameTextSetVar5setupEv+0x48>
  606860:	e59f2038 	ldr	r2, [pc, #56]	; 6068a0 <_ZN14ScriptCommands16IngameTextSetVar5setupEv+0x54>
  606864:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  606868:	e3403001 	movt	r3, #1	; 0x1
  60686c:	e79f2002 	ldr	r2, [pc, r2]
  606870:	e5922000 	ldr	r2, [r2]
  606874:	e7920003 	ldr	r0, [r2, r3]
  606878:	ebfc7732 	bl	524548 <_ZNK13StringManager9getStringEi>
  60687c:	e1a05000 	mov	r5, r0
  606880:	ebf628e6 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606884:	e5941014 	ldr	r1, [r4, #20]
  606888:	e1a02005 	mov	r2, r5
  60688c:	e8bd4070 	pop	{r4, r5, r6, lr}
  606890:	eafd5209 	b	55b0bc <_ZN13ScriptManager17setVariableStringEiPKc>
  606894:	ebf628e1 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606898:	e8bd4070 	pop	{r4, r5, r6, lr}
  60689c:	eafd5209 	b	55b0c8 <_ZN13ScriptManager19resetVariableStringEv>
  6068a0:	00883418 	.word	0x00883418
