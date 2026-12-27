/* _Z14ClearMapTexMatv
 * ClearMapTexMat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33959
 * Address: 0x0046c090  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ClearMapTexMat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33959
 * Status: analysis listing
 */

0046c090 <_Z14ClearMapTexMatv>:
  46c090:	e59f302c 	ldr	r3, [pc, #44]	; 46c0c4 <_Z14ClearMapTexMatv+0x34>
  46c094:	e92d4010 	push	{r4, lr}
  46c098:	e79f4003 	ldr	r4, [pc, r3]
  46c09c:	e1a00004 	mov	r0, r4
  46c0a0:	e5941008 	ldr	r1, [r4, #8]
  46c0a4:	eb009dc4 	bl	4937bc <_ZNSt8_Rb_treeISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESt4pairIKS8_N5boost13intrusive_ptrINS2_5video9CMaterialEEEESt10_Select1stISG_ESt4lessIS8_ESaISG_EE8_M_eraseEPSt13_Rb_tree_nodeISG_E>
  46c0a8:	e2842004 	add	r2, r4, #4	; 0x4
  46c0ac:	e3a03000 	mov	r3, #0	; 0x0
  46c0b0:	e5842010 	str	r2, [r4, #16]
  46c0b4:	e5843014 	str	r3, [r4, #20]
  46c0b8:	e584200c 	str	r2, [r4, #12]
  46c0bc:	e5843008 	str	r3, [r4, #8]
  46c0c0:	e8bd8010 	pop	{r4, pc}
  46c0c4:	00a1b9e8 	.word	0x00a1b9e8
