/* _ZN11Application4InitERN3glf16CreationSettingsE
 * Application::Init(glf::CreationSettings&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1739
 * Address: 0x0039a760  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 1739
 * Status: analysis listing
 */

0039a760 <_ZN11Application4InitERN3glf16CreationSettingsE>:
  39a760:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  39a764:	e1a04001 	mov	r4, r1
  39a768:	e1a06000 	mov	r6, r0
  39a76c:	eb06ae01 	bl	545f78 <_Z14Devices_Detectv>
  39a770:	eb06b201 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39a774:	e59f1138 	ldr	r1, [pc, #312]	; 39a8b4 <_ZN11Application4InitERN3glf16CreationSettingsE+0x154>
  39a778:	e59f5138 	ldr	r5, [pc, #312]	; 39a8b8 <_ZN11Application4InitERN3glf16CreationSettingsE+0x158>
  39a77c:	e08f1001 	add	r1, pc, r1
  39a780:	ebff58ac 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39a784:	e08f5005 	add	r5, pc, r5
  39a788:	e3500000 	cmp	r0, #0	; 0x0
  39a78c:	059f3128 	ldreq	r3, [pc, #296]	; 39a8bc <_ZN11Application4InitERN3glf16CreationSettingsE+0x15c>
  39a790:	03a02001 	moveq	r2, #1	; 0x1
  39a794:	07953003 	ldreq	r3, [r5, r3]
  39a798:	05c32000 	strbeq	r2, [r3]
  39a79c:	e59f311c 	ldr	r3, [pc, #284]	; 39a8c0 <_ZN11Application4InitERN3glf16CreationSettingsE+0x160>
  39a7a0:	e7953003 	ldr	r3, [r5, r3]
  39a7a4:	e5d33000 	ldrb	r3, [r3]
  39a7a8:	e3530000 	cmp	r3, #0	; 0x0
  39a7ac:	0a000035 	beq	39a888 <_ZN11Application4InitERN3glf16CreationSettingsE+0x128>
  39a7b0:	e59f310c 	ldr	r3, [pc, #268]	; 39a8c4 <_ZN11Application4InitERN3glf16CreationSettingsE+0x164>
  39a7b4:	e59f210c 	ldr	r2, [pc, #268]	; 39a8c8 <_ZN11Application4InitERN3glf16CreationSettingsE+0x168>
  39a7b8:	e7950003 	ldr	r0, [r5, r3]
  39a7bc:	e08f2002 	add	r2, pc, r2
  39a7c0:	e59f3104 	ldr	r3, [pc, #260]	; 39a8cc <_ZN11Application4InitERN3glf16CreationSettingsE+0x16c>
  39a7c4:	e5802000 	str	r2, [r0]
  39a7c8:	e7951003 	ldr	r1, [r5, r3]
  39a7cc:	e59f30fc 	ldr	r3, [pc, #252]	; 39a8d0 <_ZN11Application4InitERN3glf16CreationSettingsE+0x170>
  39a7d0:	e08f3003 	add	r3, pc, r3
  39a7d4:	e5813000 	str	r3, [r1]
  39a7d8:	e59f20f4 	ldr	r2, [pc, #244]	; 39a8d4 <_ZN11Application4InitERN3glf16CreationSettingsE+0x174>
  39a7dc:	e284e048 	add	lr, r4, #72	; 0x48
  39a7e0:	e3a07010 	mov	r7, #16	; 0x10
  39a7e4:	e3a03001 	mov	r3, #1	; 0x1
  39a7e8:	e08f2002 	add	r2, pc, r2
  39a7ec:	e3a0c000 	mov	ip, #0	; 0x0
  39a7f0:	e8920007 	ldm	r2, {r0, r1, r2}
  39a7f4:	e1a08732 	lsr	r8, r2, r7
  39a7f8:	e8ae0003 	stmia	lr!, {r0, r1}
  39a7fc:	e1a00006 	mov	r0, r6
  39a800:	e1ce20b0 	strh	r2, [lr]
  39a804:	e3a02003 	mov	r2, #3	; 0x3
  39a808:	e5c4c011 	strb	ip, [r4, #17]
  39a80c:	e5843040 	str	r3, [r4, #64]
  39a810:	e5c43010 	strb	r3, [r4, #16]
  39a814:	e5c4c014 	strb	ip, [r4, #20]
  39a818:	e5c4c013 	strb	ip, [r4, #19]
  39a81c:	e584303c 	str	r3, [r4, #60]
  39a820:	e5842044 	str	r2, [r4, #68]
  39a824:	e3a02008 	mov	r2, #8	; 0x8
  39a828:	e5c48052 	strb	r8, [r4, #82]
  39a82c:	e5842028 	str	r2, [r4, #40]
  39a830:	e3a02004 	mov	r2, #4	; 0x4
  39a834:	e5c4702d 	strb	r7, [r4, #45]
  39a838:	e5842018 	str	r2, [r4, #24]
  39a83c:	e5c4702c 	strb	r7, [r4, #44]
  39a840:	ebff6ac4 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  39a844:	e3a01005 	mov	r1, #5	; 0x5
  39a848:	eb15b592 	bl	907e98 <_ZN3glf12InputManager19EmulateGamepadWin32ENS_11GamepadTypeE>
  39a84c:	e59f2084 	ldr	r2, [pc, #132]	; 39a8d8 <_ZN11Application4InitERN3glf16CreationSettingsE+0x178>
  39a850:	e59f3084 	ldr	r3, [pc, #132]	; 39a8dc <_ZN11Application4InitERN3glf16CreationSettingsE+0x17c>
  39a854:	e1a00006 	mov	r0, r6
  39a858:	e1a01004 	mov	r1, r4
  39a85c:	e795c002 	ldr	ip, [r5, r2]
  39a860:	e08f3003 	add	r3, pc, r3
  39a864:	e59f2074 	ldr	r2, [pc, #116]	; 39a8e0 <_ZN11Application4InitERN3glf16CreationSettingsE+0x180>
  39a868:	e59cc000 	ldr	ip, [ip]
  39a86c:	e7952002 	ldr	r2, [r5, r2]
  39a870:	e584c008 	str	ip, [r4, #8]
  39a874:	e5922000 	ldr	r2, [r2]
  39a878:	e5843020 	str	r3, [r4, #32]
  39a87c:	e584200c 	str	r2, [r4, #12]
  39a880:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  39a884:	eaff692d 	b	374d40 <_ZN3glf3App4InitERNS_16CreationSettingsE>
  39a888:	e59f3034 	ldr	r3, [pc, #52]	; 39a8c4 <_ZN11Application4InitERN3glf16CreationSettingsE+0x164>
  39a88c:	e59f2050 	ldr	r2, [pc, #80]	; 39a8e4 <_ZN11Application4InitERN3glf16CreationSettingsE+0x184>
  39a890:	e7950003 	ldr	r0, [r5, r3]
  39a894:	e08f2002 	add	r2, pc, r2
  39a898:	e59f302c 	ldr	r3, [pc, #44]	; 39a8cc <_ZN11Application4InitERN3glf16CreationSettingsE+0x16c>
  39a89c:	e5802000 	str	r2, [r0]
  39a8a0:	e7951003 	ldr	r1, [r5, r3]
  39a8a4:	e59f303c 	ldr	r3, [pc, #60]	; 39a8e8 <_ZN11Application4InitERN3glf16CreationSettingsE+0x188>
  39a8a8:	e08f3003 	add	r3, pc, r3
  39a8ac:	e5813000 	str	r3, [r1]
  39a8b0:	eaffffc8 	b	39a7d8 <_ZN11Application4InitERN3glf16CreationSettingsE+0x78>
  39a8b4:	0098ff94 	.word	0x0098ff94
  39a8b8:	00aead20 	.word	0x00aead20
  39a8bc:	00001128 	.word	0x00001128
  39a8c0:	000009c0 	.word	0x000009c0
  39a8c4:	00000f9c 	.word	0x00000f9c
  39a8c8:	0098ff5c 	.word	0x0098ff5c
  39a8cc:	00003a20 	.word	0x00003a20
  39a8d0:	0098ff5c 	.word	0x0098ff5c
  39a8d4:	0098ff54 	.word	0x0098ff54
  39a8d8:	00000628 	.word	0x00000628
  39a8dc:	0098f954 	.word	0x0098f954
  39a8e0:	00001898 	.word	0x00001898
  39a8e4:	0098fe84 	.word	0x0098fe84
  39a8e8:	0098fe84 	.word	0x0098fe84
