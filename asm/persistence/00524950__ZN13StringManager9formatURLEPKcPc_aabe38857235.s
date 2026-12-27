/* _ZN13StringManager9formatURLEPKcPc
 * StringManager::formatURL(char const*, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8385
 * Address: 0x00524950  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8385
 * Status: analysis listing
 */

00524950 <_ZN13StringManager9formatURLEPKcPc>:
  524950:	e92d4070 	push	{r4, r5, r6, lr}
  524954:	e1a04001 	mov	r4, r1
  524958:	e59f103c 	ldr	r1, [pc, #60]	; 52499c <_ZN13StringManager9formatURLEPKcPc+0x4c>
  52495c:	e3a02017 	mov	r2, #23	; 0x17
  524960:	e1a05000 	mov	r5, r0
  524964:	e1a00004 	mov	r0, r4
  524968:	e08f1001 	add	r1, pc, r1
  52496c:	ebf93190 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  524970:	e1a01005 	mov	r1, r5
  524974:	e1a00004 	mov	r0, r4
  524978:	ebf932d4 	bl	3714d0 <_ZN3glf11GlobalsBaseD1Ev-0x78>
  52497c:	e1a00004 	mov	r0, r4
  524980:	ebf92ef7 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  524984:	e59f1014 	ldr	r1, [pc, #20]	; 5249a0 <_ZN13StringManager9formatURLEPKcPc+0x50>
  524988:	e3a02008 	mov	r2, #8	; 0x8
  52498c:	e08f1001 	add	r1, pc, r1
  524990:	e0840000 	add	r0, r4, r0
  524994:	ebf93186 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  524998:	e8bd8070 	pop	{r4, r5, r6, pc}
  52499c:	00820c74 	.word	0x00820c74
  5249a0:	00820c04 	.word	0x00820c04
