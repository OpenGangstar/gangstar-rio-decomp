/* _ZN11Application18SetGameOrientationEi
 * Application::SetGameOrientation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8212
 * Address: 0x0039df48  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 8212
 * Status: analysis listing
 */

0039df48 <_ZN11Application18SetGameOrientationEi>:
  39df48:	e92d4070 	push	{r4, r5, r6, lr}
  39df4c:	e1a05001 	mov	r5, r1
  39df50:	e1a06000 	mov	r6, r0
  39df54:	eb0006d3 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  39df58:	e59f4190 	ldr	r4, [pc, #400]	; 39e0f0 <_ZN11Application18SetGameOrientationEi+0x1a8>
  39df5c:	e08f4004 	add	r4, pc, r4
  39df60:	e3500001 	cmp	r0, #1	; 0x1
  39df64:	18bd8070 	popne	{r4, r5, r6, pc}
  39df68:	ebffcbdb 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39df6c:	eb015fdb 	bl	3f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>
  39df70:	e3500000 	cmp	r0, #0	; 0x0
  39df74:	1a000014 	bne	39dfcc <_ZN11Application18SetGameOrientationEi+0x84>
  39df78:	e1a00006 	mov	r0, r6
  39df7c:	e1a01005 	mov	r1, r5
  39df80:	ebff5d09 	bl	3753ac <_ZNK3glf3App22IsOrientationSupportedENS_11OrientationE>
  39df84:	e3500000 	cmp	r0, #0	; 0x0
  39df88:	0a000044 	beq	39e0a0 <_ZN11Application18SetGameOrientationEi+0x158>
  39df8c:	eb06a5c4 	bl	5476a4 <_Z29isAndroidOrientationAvailablev>
  39df90:	e3500000 	cmp	r0, #0	; 0x0
  39df94:	1a000027 	bne	39e038 <_ZN11Application18SetGameOrientationEi+0xf0>
  39df98:	e2455001 	sub	r5, r5, #1	; 0x1
  39df9c:	e3550007 	cmp	r5, #7	; 0x7
  39dfa0:	908ff105 	addls	pc, pc, r5, lsl #2
  39dfa4:	ea000007 	b	39dfc8 <_ZN11Application18SetGameOrientationEi+0x80>
  39dfa8:	ea00001e 	b	39e028 <_ZN11Application18SetGameOrientationEi+0xe0>
  39dfac:	ea000019 	b	39e018 <_ZN11Application18SetGameOrientationEi+0xd0>
  39dfb0:	ea000004 	b	39dfc8 <_ZN11Application18SetGameOrientationEi+0x80>
  39dfb4:	ea000013 	b	39e008 <_ZN11Application18SetGameOrientationEi+0xc0>
  39dfb8:	ea000002 	b	39dfc8 <_ZN11Application18SetGameOrientationEi+0x80>
  39dfbc:	ea000001 	b	39dfc8 <_ZN11Application18SetGameOrientationEi+0x80>
  39dfc0:	ea000000 	b	39dfc8 <_ZN11Application18SetGameOrientationEi+0x80>
  39dfc4:	ea000007 	b	39dfe8 <_ZN11Application18SetGameOrientationEi+0xa0>
  39dfc8:	e8bd8070 	pop	{r4, r5, r6, pc}
  39dfcc:	eb006d7a 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  39dfd0:	e3500000 	cmp	r0, #0	; 0x0
  39dfd4:	0affffe7 	beq	39df78 <_ZN11Application18SetGameOrientationEi+0x30>
  39dfd8:	eb00068a 	bl	39fa08 <_ZN11Application13RunningOnIPadEv>
  39dfdc:	e3500000 	cmp	r0, #0	; 0x0
  39dfe0:	08bd8070 	popeq	{r4, r5, r6, pc}
  39dfe4:	eaffffe3 	b	39df78 <_ZN11Application18SetGameOrientationEi+0x30>
  39dfe8:	e3a00001 	mov	r0, #1	; 0x1
  39dfec:	eb00583d 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39dff0:	e3a01008 	mov	r1, #8	; 0x8
  39dff4:	e59f30f8 	ldr	r3, [pc, #248]	; 39e0f4 <_ZN11Application18SetGameOrientationEi+0x1ac>
  39dff8:	e7943003 	ldr	r3, [r4, r3]
  39dffc:	e5930000 	ldr	r0, [r3]
  39e000:	e8bd4070 	pop	{r4, r5, r6, lr}
  39e004:	eaff5cde 	b	375384 <_ZN3glf3App14SetOrientationENS_11OrientationE>
  39e008:	e3a00003 	mov	r0, #3	; 0x3
  39e00c:	eb005835 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39e010:	e3a01004 	mov	r1, #4	; 0x4
  39e014:	eafffff6 	b	39dff4 <_ZN11Application18SetGameOrientationEi+0xac>
  39e018:	e3a00002 	mov	r0, #2	; 0x2
  39e01c:	eb005831 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39e020:	e3a01002 	mov	r1, #2	; 0x2
  39e024:	eafffff2 	b	39dff4 <_ZN11Application18SetGameOrientationEi+0xac>
  39e028:	e3a00000 	mov	r0, #0	; 0x0
  39e02c:	eb00582d 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39e030:	e3a01001 	mov	r1, #1	; 0x1
  39e034:	eaffffee 	b	39dff4 <_ZN11Application18SetGameOrientationEi+0xac>
  39e038:	e1a00006 	mov	r0, r6
  39e03c:	e1a01005 	mov	r1, r5
  39e040:	ebff5cd9 	bl	3753ac <_ZNK3glf3App22IsOrientationSupportedENS_11OrientationE>
  39e044:	e3500000 	cmp	r0, #0	; 0x0
  39e048:	08bd8070 	popeq	{r4, r5, r6, pc}
  39e04c:	e59f00a4 	ldr	r0, [pc, #164]	; 39e0f8 <_ZN11Application18SetGameOrientationEi+0x1b0>
  39e050:	e08f0000 	add	r0, pc, r0
  39e054:	eb159bab 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  39e058:	e3550001 	cmp	r5, #1	; 0x1
  39e05c:	0a000015 	beq	39e0b8 <_ZN11Application18SetGameOrientationEi+0x170>
  39e060:	e3550002 	cmp	r5, #2	; 0x2
  39e064:	18bd8070 	popne	{r4, r5, r6, pc}
  39e068:	e3a00000 	mov	r0, #0	; 0x0
  39e06c:	eb00581d 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39e070:	e3a00001 	mov	r0, #1	; 0x1
  39e074:	eb06a559 	bl	5475e0 <_Z21SetAndroidOrientationb>
  39e078:	e59f3074 	ldr	r3, [pc, #116]	; 39e0f4 <_ZN11Application18SetGameOrientationEi+0x1ac>
  39e07c:	e1a01005 	mov	r1, r5
  39e080:	e7943003 	ldr	r3, [r4, r3]
  39e084:	e5930000 	ldr	r0, [r3]
  39e088:	ebff5cbd 	bl	375384 <_ZN3glf3App14SetOrientationENS_11OrientationE>
  39e08c:	e3073b49 	movw	r3, #31561	; 0x7b49
  39e090:	e3403001 	movt	r3, #1	; 0x1
  39e094:	e3a02001 	mov	r2, #1	; 0x1
  39e098:	e7c62003 	strb	r2, [r6, r3]
  39e09c:	e8bd8070 	pop	{r4, r5, r6, pc}
  39e0a0:	e59f0054 	ldr	r0, [pc, #84]	; 39e0fc <_ZN11Application18SetGameOrientationEi+0x1b4>
  39e0a4:	e3a01001 	mov	r1, #1	; 0x1
  39e0a8:	e1a05001 	mov	r5, r1
  39e0ac:	e08f0000 	add	r0, pc, r0
  39e0b0:	eb159b94 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  39e0b4:	eaffffb4 	b	39df8c <_ZN11Application18SetGameOrientationEi+0x44>
  39e0b8:	e3a00000 	mov	r0, #0	; 0x0
  39e0bc:	eb005809 	bl	3b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  39e0c0:	e3a00000 	mov	r0, #0	; 0x0
  39e0c4:	eb06a545 	bl	5475e0 <_Z21SetAndroidOrientationb>
  39e0c8:	e59f3024 	ldr	r3, [pc, #36]	; 39e0f4 <_ZN11Application18SetGameOrientationEi+0x1ac>
  39e0cc:	e1a01005 	mov	r1, r5
  39e0d0:	e7943003 	ldr	r3, [r4, r3]
  39e0d4:	e5930000 	ldr	r0, [r3]
  39e0d8:	ebff5ca9 	bl	375384 <_ZN3glf3App14SetOrientationENS_11OrientationE>
  39e0dc:	e3073b49 	movw	r3, #31561	; 0x7b49
  39e0e0:	e3403001 	movt	r3, #1	; 0x1
  39e0e4:	e3a02000 	mov	r2, #0	; 0x0
  39e0e8:	e7c62003 	strb	r2, [r6, r3]
  39e0ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  39e0f0:	00ae7548 	.word	0x00ae7548
  39e0f4:	000047e0 	.word	0x000047e0
  39e0f8:	0098c7d4 	.word	0x0098c7d4
  39e0fc:	0098c75c 	.word	0x0098c75c
