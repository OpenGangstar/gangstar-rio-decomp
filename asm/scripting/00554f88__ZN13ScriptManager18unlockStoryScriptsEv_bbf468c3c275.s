/* _ZN13ScriptManager18unlockStoryScriptsEv
 * ScriptManager::unlockStoryScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27279
 * Address: 0x00554f88  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 27279
 * Status: analysis listing
 */

00554f88 <_ZN13ScriptManager18unlockStoryScriptsEv>:
  554f88:	e92d4070 	push	{r4, r5, r6, lr}
  554f8c:	e5904680 	ldr	r4, [r0, #1664]
  554f90:	e1a05000 	mov	r5, r0
  554f94:	e3540000 	cmp	r4, #0	; 0x0
  554f98:	1a00000c 	bne	554fd0 <_ZN13ScriptManager18unlockStoryScriptsEv+0x48>
  554f9c:	e590347c 	ldr	r3, [r0, #1148]
  554fa0:	e3530000 	cmp	r3, #0	; 0x0
  554fa4:	d8bd8070 	pople	{r4, r5, r6, pc}
  554fa8:	e5952480 	ldr	r2, [r5, #1152]
  554fac:	e5953458 	ldr	r3, [r5, #1112]
  554fb0:	e7922104 	ldr	r2, [r2, r4, lsl #2]
  554fb4:	e2844001 	add	r4, r4, #1	; 0x1
  554fb8:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  554fbc:	ebfcb9b2 	bl	48368c <_ZN6Script3runEv>
  554fc0:	e595347c 	ldr	r3, [r5, #1148]
  554fc4:	e1530004 	cmp	r3, r4
  554fc8:	cafffff6 	bgt	554fa8 <_ZN13ScriptManager18unlockStoryScriptsEv+0x20>
  554fcc:	e8bd8070 	pop	{r4, r5, r6, pc}
  554fd0:	e59f1010 	ldr	r1, [pc, #16]	; 554fe8 <_ZN13ScriptManager18unlockStoryScriptsEv+0x60>
  554fd4:	e3a02000 	mov	r2, #0	; 0x0
  554fd8:	e08f1001 	add	r1, pc, r1
  554fdc:	eb0005d4 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  554fe0:	e8bd4070 	pop	{r4, r5, r6, lr}
  554fe4:	eafcb9a8 	b	48368c <_ZN6Script3runEv>
  554fe8:	007f3a24 	.word	0x007f3a24
