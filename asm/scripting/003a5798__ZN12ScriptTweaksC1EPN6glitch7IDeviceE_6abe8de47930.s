/* _ZN12ScriptTweaksC1EPN6glitch7IDeviceE
 * ScriptTweaks::ScriptTweaks(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2142
 * Address: 0x003a5798  Size: 0x354
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2142
 * Status: analysis listing
 */

003a5798 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE>:
  3a5798:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3a579c:	e59f52d0 	ldr	r5, [pc, #720]	; 3a5a74 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2dc>
  3a57a0:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  3a57a4:	e1a04000 	mov	r4, r0
  3a57a8:	e1a07001 	mov	r7, r1
  3a57ac:	eb15a480 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a57b0:	e59fc2c0 	ldr	ip, [pc, #704]	; 3a5a78 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2e0>
  3a57b4:	e08f5005 	add	r5, pc, r5
  3a57b8:	e59f62bc 	ldr	r6, [pc, #700]	; 3a5a7c <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2e4>
  3a57bc:	e3a03000 	mov	r3, #0	; 0x0
  3a57c0:	e3a02007 	mov	r2, #7	; 0x7
  3a57c4:	e5c4305d 	strb	r3, [r4, #93]
  3a57c8:	e795c00c 	ldr	ip, [r5, ip]
  3a57cc:	e08f6006 	add	r6, pc, r6
  3a57d0:	e5843058 	str	r3, [r4, #88]
  3a57d4:	e1a01006 	mov	r1, r6
  3a57d8:	e28cc008 	add	ip, ip, #8	; 0x8
  3a57dc:	e5c4305c 	strb	r3, [r4, #92]
  3a57e0:	e584c000 	str	ip, [r4]
  3a57e4:	e2840040 	add	r0, r4, #64	; 0x40
  3a57e8:	e5847054 	str	r7, [r4, #84]
  3a57ec:	eb232965 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a57f0:	e1a01006 	mov	r1, r6
  3a57f4:	e1a00004 	mov	r0, r4
  3a57f8:	e59f6280 	ldr	r6, [pc, #640]	; 3a5a80 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2e8>
  3a57fc:	ebff9907 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a5800:	e59f327c 	ldr	r3, [pc, #636]	; 3a5a84 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2ec>
  3a5804:	e59f127c 	ldr	r1, [pc, #636]	; 3a5a88 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2f0>
  3a5808:	e1a00004 	mov	r0, r4
  3a580c:	e08f6006 	add	r6, pc, r6
  3a5810:	e7952003 	ldr	r2, [r5, r3]
  3a5814:	e08f1001 	add	r1, pc, r1
  3a5818:	ebff985d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a581c:	e59f1268 	ldr	r1, [pc, #616]	; 3a5a8c <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2f4>
  3a5820:	e1a00004 	mov	r0, r4
  3a5824:	e284205c 	add	r2, r4, #92	; 0x5c
  3a5828:	e08f1001 	add	r1, pc, r1
  3a582c:	ebff9858 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5830:	e59f3258 	ldr	r3, [pc, #600]	; 3a5a90 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2f8>
  3a5834:	e59f1258 	ldr	r1, [pc, #600]	; 3a5a94 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2fc>
  3a5838:	e1a00004 	mov	r0, r4
  3a583c:	e7952003 	ldr	r2, [r5, r3]
  3a5840:	e08f1001 	add	r1, pc, r1
  3a5844:	ebff9852 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5848:	e59f3248 	ldr	r3, [pc, #584]	; 3a5a98 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x300>
  3a584c:	e59f1248 	ldr	r1, [pc, #584]	; 3a5a9c <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x304>
  3a5850:	e1a00004 	mov	r0, r4
  3a5854:	e7952003 	ldr	r2, [r5, r3]
  3a5858:	e08f1001 	add	r1, pc, r1
  3a585c:	ebff984c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5860:	e1a00004 	mov	r0, r4
  3a5864:	e1a01006 	mov	r1, r6
  3a5868:	ebff98ec 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a586c:	e1a01006 	mov	r1, r6
  3a5870:	e2842058 	add	r2, r4, #88	; 0x58
  3a5874:	e1a00004 	mov	r0, r4
  3a5878:	ebff97ac 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a587c:	ebfface7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3a5880:	eb06d608 	bl	55b0a8 <_ZNK13ScriptManager16getScriptNameNumEv>
  3a5884:	e3500000 	cmp	r0, #0	; 0x0
  3a5888:	0a000076 	beq	3a5a68 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x2d0>
  3a588c:	e28d7004 	add	r7, sp, #4	; 0x4
  3a5890:	e59f6208 	ldr	r6, [pc, #520]	; 3a5aa0 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x308>
  3a5894:	e1a00007 	mov	r0, r7
  3a5898:	eb01d2df 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a589c:	e28d00c0 	add	r0, sp, #192	; 0xc0
  3a58a0:	e287100c 	add	r1, r7, #12	; 0xc
  3a58a4:	e08f6006 	add	r6, pc, r6
  3a58a8:	eb23161a 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a58ac:	e59f11f0 	ldr	r1, [pc, #496]	; 3a5aa4 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x30c>
  3a58b0:	e59f31f0 	ldr	r3, [pc, #496]	; 3a5aa8 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x310>
  3a58b4:	e1a00004 	mov	r0, r4
  3a58b8:	e59d20c0 	ldr	r2, [sp, #192]
  3a58bc:	e08f1001 	add	r1, pc, r1
  3a58c0:	e08f3003 	add	r3, pc, r3
  3a58c4:	ebff9898 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a58c8:	e59d00c0 	ldr	r0, [sp, #192]
  3a58cc:	e28d10c4 	add	r1, sp, #196	; 0xc4
  3a58d0:	e240000c 	sub	r0, r0, #12	; 0xc
  3a58d4:	eb2321a7 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a58d8:	e59f31cc 	ldr	r3, [pc, #460]	; 3a5aac <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x314>
  3a58dc:	e59f11cc 	ldr	r1, [pc, #460]	; 3a5ab0 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x318>
  3a58e0:	e1a00004 	mov	r0, r4
  3a58e4:	e7955003 	ldr	r5, [r5, r3]
  3a58e8:	e08f1001 	add	r1, pc, r1
  3a58ec:	e1a02005 	mov	r2, r5
  3a58f0:	ebff97f4 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a58f4:	e59f11b8 	ldr	r1, [pc, #440]	; 3a5ab4 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x31c>
  3a58f8:	e1a00004 	mov	r0, r4
  3a58fc:	e1a02005 	mov	r2, r5
  3a5900:	e08f1001 	add	r1, pc, r1
  3a5904:	ebff97ef 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5908:	e59f11a8 	ldr	r1, [pc, #424]	; 3a5ab8 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x320>
  3a590c:	e1a00004 	mov	r0, r4
  3a5910:	e1a02005 	mov	r2, r5
  3a5914:	e08f1001 	add	r1, pc, r1
  3a5918:	ebff97ea 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a591c:	e1a02005 	mov	r2, r5
  3a5920:	e1a01006 	mov	r1, r6
  3a5924:	e1a00004 	mov	r0, r4
  3a5928:	ebff97e6 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a592c:	e1a00007 	mov	r0, r7
  3a5930:	eb230fca 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a5934:	e594303c 	ldr	r3, [r4, #60]
  3a5938:	e1a01006 	mov	r1, r6
  3a593c:	e1a00004 	mov	r0, r4
  3a5940:	e593301c 	ldr	r3, [r3, #28]
  3a5944:	e584303c 	str	r3, [r4, #60]
  3a5948:	ebff98b4 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a594c:	e59f1168 	ldr	r1, [pc, #360]	; 3a5abc <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x324>
  3a5950:	e1a00004 	mov	r0, r4
  3a5954:	e284205d 	add	r2, r4, #93	; 0x5d
  3a5958:	e08f1001 	add	r1, pc, r1
  3a595c:	ebff980c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5960:	e59f1158 	ldr	r1, [pc, #344]	; 3a5ac0 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x328>
  3a5964:	e1a00004 	mov	r0, r4
  3a5968:	e1a02005 	mov	r2, r5
  3a596c:	e08f1001 	add	r1, pc, r1
  3a5970:	ebff97d4 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5974:	e59f1148 	ldr	r1, [pc, #328]	; 3a5ac4 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x32c>
  3a5978:	e1a00004 	mov	r0, r4
  3a597c:	e1a02005 	mov	r2, r5
  3a5980:	e08f1001 	add	r1, pc, r1
  3a5984:	ebff97cf 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5988:	e59f1138 	ldr	r1, [pc, #312]	; 3a5ac8 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x330>
  3a598c:	e1a00004 	mov	r0, r4
  3a5990:	e1a02005 	mov	r2, r5
  3a5994:	e08f1001 	add	r1, pc, r1
  3a5998:	ebff97ca 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a599c:	e59f1128 	ldr	r1, [pc, #296]	; 3a5acc <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x334>
  3a59a0:	e1a00004 	mov	r0, r4
  3a59a4:	e1a02005 	mov	r2, r5
  3a59a8:	e08f1001 	add	r1, pc, r1
  3a59ac:	ebff97c5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a59b0:	e59f1118 	ldr	r1, [pc, #280]	; 3a5ad0 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x338>
  3a59b4:	e1a00004 	mov	r0, r4
  3a59b8:	e1a02005 	mov	r2, r5
  3a59bc:	e08f1001 	add	r1, pc, r1
  3a59c0:	ebff97c0 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a59c4:	e59f1108 	ldr	r1, [pc, #264]	; 3a5ad4 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x33c>
  3a59c8:	e1a02005 	mov	r2, r5
  3a59cc:	e1a00004 	mov	r0, r4
  3a59d0:	e08f1001 	add	r1, pc, r1
  3a59d4:	ebff97bb 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a59d8:	e594303c 	ldr	r3, [r4, #60]
  3a59dc:	e59f10f4 	ldr	r1, [pc, #244]	; 3a5ad8 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x340>
  3a59e0:	e1a00004 	mov	r0, r4
  3a59e4:	e593301c 	ldr	r3, [r3, #28]
  3a59e8:	e08f1001 	add	r1, pc, r1
  3a59ec:	e584303c 	str	r3, [r4, #60]
  3a59f0:	ebff988a 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a59f4:	e59f10e0 	ldr	r1, [pc, #224]	; 3a5adc <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x344>
  3a59f8:	e1a00004 	mov	r0, r4
  3a59fc:	e1a02005 	mov	r2, r5
  3a5a00:	e08f1001 	add	r1, pc, r1
  3a5a04:	ebff97af 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5a08:	e59f10d0 	ldr	r1, [pc, #208]	; 3a5ae0 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x348>
  3a5a0c:	e1a00004 	mov	r0, r4
  3a5a10:	e1a02005 	mov	r2, r5
  3a5a14:	e08f1001 	add	r1, pc, r1
  3a5a18:	ebff97aa 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5a1c:	e594303c 	ldr	r3, [r4, #60]
  3a5a20:	e59f10bc 	ldr	r1, [pc, #188]	; 3a5ae4 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x34c>
  3a5a24:	e1a00004 	mov	r0, r4
  3a5a28:	e1a02005 	mov	r2, r5
  3a5a2c:	e593301c 	ldr	r3, [r3, #28]
  3a5a30:	e08f1001 	add	r1, pc, r1
  3a5a34:	e584303c 	str	r3, [r4, #60]
  3a5a38:	ebff97a2 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5a3c:	e59f10a4 	ldr	r1, [pc, #164]	; 3a5ae8 <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0x350>
  3a5a40:	e1a00004 	mov	r0, r4
  3a5a44:	e1a02005 	mov	r2, r5
  3a5a48:	e08f1001 	add	r1, pc, r1
  3a5a4c:	ebff979d 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5a50:	e594303c 	ldr	r3, [r4, #60]
  3a5a54:	e1a00004 	mov	r0, r4
  3a5a58:	e593301c 	ldr	r3, [r3, #28]
  3a5a5c:	e584303c 	str	r3, [r4, #60]
  3a5a60:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  3a5a64:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3a5a68:	ebffac6c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3a5a6c:	eb06ba02 	bl	55427c <_ZN13ScriptManager15loadScriptNamesEv>
  3a5a70:	eaffff85 	b	3a588c <_ZN12ScriptTweaksC1EPN6glitch7IDeviceE+0xf4>
  3a5a74:	00adfcf0 	.word	0x00adfcf0
  3a5a78:	00002038 	.word	0x00002038
  3a5a7c:	009a651c 	.word	0x009a651c
  3a5a80:	00992200 	.word	0x00992200
  3a5a84:	00003b7c 	.word	0x00003b7c
  3a5a88:	00986de8 	.word	0x00986de8
  3a5a8c:	009af6c8 	.word	0x009af6c8
  3a5a90:	00002fb8 	.word	0x00002fb8
  3a5a94:	00986dd4 	.word	0x00986dd4
  3a5a98:	00001944 	.word	0x00001944
  3a5a9c:	00986dd0 	.word	0x00986dd0
  3a5aa0:	00986dd0 	.word	0x00986dd0
  3a5aa4:	00992150 	.word	0x00992150
  3a5aa8:	00986d78 	.word	0x00986d78
  3a5aac:	00003e14 	.word	0x00003e14
  3a5ab0:	009a7b58 	.word	0x009a7b58
  3a5ab4:	00986d64 	.word	0x00986d64
  3a5ab8:	00986d58 	.word	0x00986d58
  3a5abc:	00986d24 	.word	0x00986d24
  3a5ac0:	00986d1c 	.word	0x00986d1c
  3a5ac4:	00986d1c 	.word	0x00986d1c
  3a5ac8:	00986d1c 	.word	0x00986d1c
  3a5acc:	00986d1c 	.word	0x00986d1c
  3a5ad0:	00986d1c 	.word	0x00986d1c
  3a5ad4:	00986d1c 	.word	0x00986d1c
  3a5ad8:	00986d18 	.word	0x00986d18
  3a5adc:	00986d08 	.word	0x00986d08
  3a5ae0:	00986cfc 	.word	0x00986cfc
  3a5ae4:	00986cf0 	.word	0x00986cf0
  3a5ae8:	00986ce0 	.word	0x00986ce0
