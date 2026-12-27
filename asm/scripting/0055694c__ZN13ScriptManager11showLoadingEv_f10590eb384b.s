/* _ZN13ScriptManager11showLoadingEv
 * ScriptManager::showLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6784
 * Address: 0x0055694c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 6784
 * Status: analysis listing
 */

0055694c <_ZN13ScriptManager11showLoadingEv>:
  55694c:	e59f3050 	ldr	r3, [pc, #80]	; 5569a4 <_ZN13ScriptManager11showLoadingEv+0x58>
  556950:	e92d4010 	push	{r4, lr}
  556954:	e79f3003 	ldr	r3, [pc, r3]
  556958:	e5d33000 	ldrb	r3, [r3]
  55695c:	e3530000 	cmp	r3, #0	; 0x0
  556960:	18bd8010 	popne	{r4, pc}
  556964:	ebf8e828 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556968:	e5903004 	ldr	r3, [r0, #4]
  55696c:	e3530000 	cmp	r3, #0	; 0x0
  556970:	0a000003 	beq	556984 <_ZN13ScriptManager11showLoadingEv+0x38>
  556974:	ebf8e824 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556978:	e3a01901 	mov	r1, #16384	; 0x4000
  55697c:	e5900004 	ldr	r0, [r0, #4]
  556980:	eb019c30 	bl	5bda48 <_ZN16InGameTextLayout19setLoadingCinematicEi>
  556984:	e59f201c 	ldr	r2, [pc, #28]	; 5569a8 <_ZN13ScriptManager11showLoadingEv+0x5c>
  556988:	e3a03001 	mov	r3, #1	; 0x1
  55698c:	e79f2002 	ldr	r2, [pc, r2]
  556990:	e5c23000 	strb	r3, [r2]
  556994:	e59f2010 	ldr	r2, [pc, #16]	; 5569ac <_ZN13ScriptManager11showLoadingEv+0x60>
  556998:	e79f2002 	ldr	r2, [pc, r2]
  55699c:	e5c23000 	strb	r3, [r2]
  5569a0:	e8bd8010 	pop	{r4, pc}
  5569a4:	009331ec 	.word	0x009331ec
  5569a8:	009312dc 	.word	0x009312dc
  5569ac:	00932d08 	.word	0x00932d08
