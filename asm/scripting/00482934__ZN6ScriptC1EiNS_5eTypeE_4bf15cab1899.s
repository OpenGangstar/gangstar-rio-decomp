/* _ZN6ScriptC1EiNS_5eTypeE
 * Script::Script(int, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33954
 * Address: 0x00482934  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 33954
 * Status: analysis listing
 */

00482934 <_ZN6ScriptC1EiNS_5eTypeE>:
  482934:	e3510000 	cmp	r1, #0	; 0x0
  482938:	e3e03000 	mvn	r3, #0	; 0x0
  48293c:	e92d4070 	push	{r4, r5, r6, lr}
  482940:	e3a05000 	mov	r5, #0	; 0x0
  482944:	e5801000 	str	r1, [r0]
  482948:	e1a04000 	mov	r4, r0
  48294c:	e5802010 	str	r2, [r0, #16]
  482950:	e5803024 	str	r3, [r0, #36]
  482954:	e5805004 	str	r5, [r0, #4]
  482958:	e5803008 	str	r3, [r0, #8]
  48295c:	e580500c 	str	r5, [r0, #12]
  482960:	e5805014 	str	r5, [r0, #20]
  482964:	e5805018 	str	r5, [r0, #24]
  482968:	e580501c 	str	r5, [r0, #28]
  48296c:	e5805020 	str	r5, [r0, #32]
  482970:	e5c05028 	strb	r5, [r0, #40]
  482974:	d5805000 	strle	r5, [r0]
  482978:	da00000a 	ble	4829a8 <_ZN6ScriptC1EiNS_5eTypeE+0x74>
  48297c:	e1a00101 	lsl	r0, r1, #2
  482980:	e59f1028 	ldr	r1, [pc, #40]	; 4829b0 <_ZN6ScriptC1EiNS_5eTypeE+0x7c>
  482984:	e3a0204c 	mov	r2, #76	; 0x4c
  482988:	e3a03002 	mov	r3, #2	; 0x2
  48298c:	e08f1001 	add	r1, pc, r1
  482990:	ebfc2645 	bl	38c2ac <_Z11CustomAllocjPKcii>
  482994:	e5942000 	ldr	r2, [r4]
  482998:	e1a01005 	mov	r1, r5
  48299c:	e1a02102 	lsl	r2, r2, #2
  4829a0:	e5840014 	str	r0, [r4, #20]
  4829a4:	ebfbb871 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4829a8:	e1a00004 	mov	r0, r4
  4829ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  4829b0:	008b633c 	.word	0x008b633c
