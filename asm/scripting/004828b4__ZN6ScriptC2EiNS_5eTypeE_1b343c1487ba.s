/* _ZN6ScriptC2EiNS_5eTypeE
 * Script::Script(int, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11075
 * Address: 0x004828b4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 11075
 * Status: analysis listing
 */

004828b4 <_ZN6ScriptC2EiNS_5eTypeE>:
  4828b4:	e3510000 	cmp	r1, #0	; 0x0
  4828b8:	e3e03000 	mvn	r3, #0	; 0x0
  4828bc:	e92d4070 	push	{r4, r5, r6, lr}
  4828c0:	e3a05000 	mov	r5, #0	; 0x0
  4828c4:	e5801000 	str	r1, [r0]
  4828c8:	e1a04000 	mov	r4, r0
  4828cc:	e5802010 	str	r2, [r0, #16]
  4828d0:	e5803024 	str	r3, [r0, #36]
  4828d4:	e5805004 	str	r5, [r0, #4]
  4828d8:	e5803008 	str	r3, [r0, #8]
  4828dc:	e580500c 	str	r5, [r0, #12]
  4828e0:	e5805014 	str	r5, [r0, #20]
  4828e4:	e5805018 	str	r5, [r0, #24]
  4828e8:	e580501c 	str	r5, [r0, #28]
  4828ec:	e5805020 	str	r5, [r0, #32]
  4828f0:	e5c05028 	strb	r5, [r0, #40]
  4828f4:	d5805000 	strle	r5, [r0]
  4828f8:	da00000a 	ble	482928 <_ZN6ScriptC2EiNS_5eTypeE+0x74>
  4828fc:	e1a00101 	lsl	r0, r1, #2
  482900:	e59f1028 	ldr	r1, [pc, #40]	; 482930 <_ZN6ScriptC2EiNS_5eTypeE+0x7c>
  482904:	e3a0204c 	mov	r2, #76	; 0x4c
  482908:	e3a03002 	mov	r3, #2	; 0x2
  48290c:	e08f1001 	add	r1, pc, r1
  482910:	ebfc2665 	bl	38c2ac <_Z11CustomAllocjPKcii>
  482914:	e5942000 	ldr	r2, [r4]
  482918:	e1a01005 	mov	r1, r5
  48291c:	e1a02102 	lsl	r2, r2, #2
  482920:	e5840014 	str	r0, [r4, #20]
  482924:	ebfbb891 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  482928:	e1a00004 	mov	r0, r4
  48292c:	e8bd8070 	pop	{r4, r5, r6, pc}
  482930:	008b63bc 	.word	0x008b63bc
