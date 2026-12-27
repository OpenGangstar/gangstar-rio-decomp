/* _ZNK9Character11getPropertyEi
 * Character::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30006
 * Address: 0x00566768  Size: 0x2434
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30006
 * Status: analysis listing
 */

00566768 <_ZNK9Character11getPropertyEi>:
  566768:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  56676c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  566770:	e59f4b08 	ldr	r4, [pc, #2824]	; 567280 <_ZNK9Character11getPropertyEi+0xb18>
  566774:	e24ddf6d 	sub	sp, sp, #436	; 0x1b4
  566778:	e1a05000 	mov	r5, r0
  56677c:	e08f4004 	add	r4, pc, r4
  566780:	e35100a0 	cmp	r1, #160	; 0xa0
  566784:	908ff101 	addls	pc, pc, r1, lsl #2
  566788:	ea0000cc 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56678c:	ea0004af 	b	567a50 <_ZNK9Character11getPropertyEi+0x12e8>
  566790:	ea0004a7 	b	567a34 <_ZNK9Character11getPropertyEi+0x12cc>
  566794:	ea0000c9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566798:	ea0004a3 	b	567a2c <_ZNK9Character11getPropertyEi+0x12c4>
  56679c:	ea0000c7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5667a0:	ea00049f 	b	567a24 <_ZNK9Character11getPropertyEi+0x12bc>
  5667a4:	ea00049a 	b	567a14 <_ZNK9Character11getPropertyEi+0x12ac>
  5667a8:	ea000497 	b	567a0c <_ZNK9Character11getPropertyEi+0x12a4>
  5667ac:	ea0000c3 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5667b0:	ea000480 	b	5679b8 <_ZNK9Character11getPropertyEi+0x1250>
  5667b4:	ea000470 	b	56797c <_ZNK9Character11getPropertyEi+0x1214>
  5667b8:	ea0004d5 	b	567b14 <_ZNK9Character11getPropertyEi+0x13ac>
  5667bc:	ea0004c1 	b	567ac8 <_ZNK9Character11getPropertyEi+0x1360>
  5667c0:	ea0004ab 	b	567a74 <_ZNK9Character11getPropertyEi+0x130c>
  5667c4:	ea0004a3 	b	567a58 <_ZNK9Character11getPropertyEi+0x12f0>
  5667c8:	ea0004de 	b	567b48 <_ZNK9Character11getPropertyEi+0x13e0>
  5667cc:	ea000464 	b	567964 <_ZNK9Character11getPropertyEi+0x11fc>
  5667d0:	ea000444 	b	5678e8 <_ZNK9Character11getPropertyEi+0x1180>
  5667d4:	ea000420 	b	56785c <_ZNK9Character11getPropertyEi+0x10f4>
  5667d8:	ea0003cc 	b	567710 <_ZNK9Character11getPropertyEi+0xfa8>
  5667dc:	ea0000b7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5667e0:	ea0003af 	b	5676a4 <_ZNK9Character11getPropertyEi+0xf3c>
  5667e4:	ea0000b5 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5667e8:	ea0003f2 	b	5677b8 <_ZNK9Character11getPropertyEi+0x1050>
  5667ec:	ea000387 	b	567610 <_ZNK9Character11getPropertyEi+0xea8>
  5667f0:	ea0003cb 	b	567724 <_ZNK9Character11getPropertyEi+0xfbc>
  5667f4:	ea0000b1 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5667f8:	ea00032e 	b	5674b8 <_ZNK9Character11getPropertyEi+0xd50>
  5667fc:	ea000319 	b	567468 <_ZNK9Character11getPropertyEi+0xd00>
  566800:	ea0000ae 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566804:	ea000304 	b	56741c <_ZNK9Character11getPropertyEi+0xcb4>
  566808:	ea000364 	b	5675a0 <_ZNK9Character11getPropertyEi+0xe38>
  56680c:	ea0000ab 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566810:	ea00034b 	b	567544 <_ZNK9Character11getPropertyEi+0xddc>
  566814:	ea0000a9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566818:	ea0002b6 	b	5672f8 <_ZNK9Character11getPropertyEi+0xb90>
  56681c:	ea0002a8 	b	5672c4 <_ZNK9Character11getPropertyEi+0xb5c>
  566820:	ea00029d 	b	56729c <_ZNK9Character11getPropertyEi+0xb34>
  566824:	ea000282 	b	567234 <_ZNK9Character11getPropertyEi+0xacc>
  566828:	ea000274 	b	567200 <_ZNK9Character11getPropertyEi+0xa98>
  56682c:	ea0000a3 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566830:	ea000267 	b	5671d4 <_ZNK9Character11getPropertyEi+0xa6c>
  566834:	ea000264 	b	5671cc <_ZNK9Character11getPropertyEi+0xa64>
  566838:	ea00025f 	b	5671bc <_ZNK9Character11getPropertyEi+0xa54>
  56683c:	ea000260 	b	5671c4 <_ZNK9Character11getPropertyEi+0xa5c>
  566840:	ea000244 	b	567158 <_ZNK9Character11getPropertyEi+0x9f0>
  566844:	ea000247 	b	567168 <_ZNK9Character11getPropertyEi+0xa00>
  566848:	ea000244 	b	567160 <_ZNK9Character11getPropertyEi+0x9f8>
  56684c:	ea000247 	b	567170 <_ZNK9Character11getPropertyEi+0xa08>
  566850:	ea000232 	b	567120 <_ZNK9Character11getPropertyEi+0x9b8>
  566854:	ea000228 	b	5670fc <_ZNK9Character11getPropertyEi+0x994>
  566858:	ea000225 	b	5670f4 <_ZNK9Character11getPropertyEi+0x98c>
  56685c:	ea000221 	b	5670e8 <_ZNK9Character11getPropertyEi+0x980>
  566860:	ea00021d 	b	5670dc <_ZNK9Character11getPropertyEi+0x974>
  566864:	ea000219 	b	5670d0 <_ZNK9Character11getPropertyEi+0x968>
  566868:	ea000216 	b	5670c8 <_ZNK9Character11getPropertyEi+0x960>
  56686c:	ea000211 	b	5670b8 <_ZNK9Character11getPropertyEi+0x950>
  566870:	ea00020e 	b	5670b0 <_ZNK9Character11getPropertyEi+0x948>
  566874:	ea000091 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566878:	ea000209 	b	5670a4 <_ZNK9Character11getPropertyEi+0x93c>
  56687c:	ea000206 	b	56709c <_ZNK9Character11getPropertyEi+0x934>
  566880:	ea000201 	b	56708c <_ZNK9Character11getPropertyEi+0x924>
  566884:	ea0001f7 	b	567068 <_ZNK9Character11getPropertyEi+0x900>
  566888:	ea0001ec 	b	567040 <_ZNK9Character11getPropertyEi+0x8d8>
  56688c:	ea0001d3 	b	566fe0 <_ZNK9Character11getPropertyEi+0x878>
  566890:	ea0001ce 	b	566fd0 <_ZNK9Character11getPropertyEi+0x868>
  566894:	ea0001b6 	b	566f74 <_ZNK9Character11getPropertyEi+0x80c>
  566898:	ea0001ae 	b	566f58 <_ZNK9Character11getPropertyEi+0x7f0>
  56689c:	ea000192 	b	566eec <_ZNK9Character11getPropertyEi+0x784>
  5668a0:	ea000175 	b	566e7c <_ZNK9Character11getPropertyEi+0x714>
  5668a4:	ea000162 	b	566e34 <_ZNK9Character11getPropertyEi+0x6cc>
  5668a8:	ea000159 	b	566e14 <_ZNK9Character11getPropertyEi+0x6ac>
  5668ac:	ea000143 	b	566dc0 <_ZNK9Character11getPropertyEi+0x658>
  5668b0:	ea000140 	b	566db8 <_ZNK9Character11getPropertyEi+0x650>
  5668b4:	ea000081 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5668b8:	ea00013b 	b	566dac <_ZNK9Character11getPropertyEi+0x644>
  5668bc:	ea00054f 	b	567e00 <_ZNK9Character11getPropertyEi+0x1698>
  5668c0:	ea00054a 	b	567df0 <_ZNK9Character11getPropertyEi+0x1688>
  5668c4:	ea000554 	b	567e1c <_ZNK9Character11getPropertyEi+0x16b4>
  5668c8:	ea000537 	b	567dac <_ZNK9Character11getPropertyEi+0x1644>
  5668cc:	ea00052a 	b	567d7c <_ZNK9Character11getPropertyEi+0x1614>
  5668d0:	ea000524 	b	567d68 <_ZNK9Character11getPropertyEi+0x1600>
  5668d4:	ea00051b 	b	567d48 <_ZNK9Character11getPropertyEi+0x15e0>
  5668d8:	ea00050d 	b	567d14 <_ZNK9Character11getPropertyEi+0x15ac>
  5668dc:	ea000502 	b	567cec <_ZNK9Character11getPropertyEi+0x1584>
  5668e0:	ea0004f7 	b	567cc4 <_ZNK9Character11getPropertyEi+0x155c>
  5668e4:	ea0004f1 	b	567cb0 <_ZNK9Character11getPropertyEi+0x1548>
  5668e8:	ea0004eb 	b	567c9c <_ZNK9Character11getPropertyEi+0x1534>
  5668ec:	ea0004e5 	b	567c88 <_ZNK9Character11getPropertyEi+0x1520>
  5668f0:	ea0004df 	b	567c74 <_ZNK9Character11getPropertyEi+0x150c>
  5668f4:	ea0004d1 	b	567c40 <_ZNK9Character11getPropertyEi+0x14d8>
  5668f8:	ea000070 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5668fc:	ea0004c5 	b	567c18 <_ZNK9Character11getPropertyEi+0x14b0>
  566900:	ea000582 	b	567f10 <_ZNK9Character11getPropertyEi+0x17a8>
  566904:	ea00057d 	b	567f00 <_ZNK9Character11getPropertyEi+0x1798>
  566908:	ea00059b 	b	567f7c <_ZNK9Character11getPropertyEi+0x1814>
  56690c:	ea000565 	b	567ea8 <_ZNK9Character11getPropertyEi+0x1740>
  566910:	ea000559 	b	567e7c <_ZNK9Character11getPropertyEi+0x1714>
  566914:	ea000556 	b	567e74 <_ZNK9Character11getPropertyEi+0x170c>
  566918:	ea000550 	b	567e60 <_ZNK9Character11getPropertyEi+0x16f8>
  56691c:	ea000546 	b	567e3c <_ZNK9Character11getPropertyEi+0x16d4>
  566920:	ea000568 	b	567ec8 <_ZNK9Character11getPropertyEi+0x1760>
  566924:	ea000565 	b	567ec0 <_ZNK9Character11getPropertyEi+0x1758>
  566928:	ea000562 	b	567eb8 <_ZNK9Character11getPropertyEi+0x1750>
  56692c:	ea00055f 	b	567eb0 <_ZNK9Character11getPropertyEi+0x1748>
  566930:	ea00056e 	b	567ef0 <_ZNK9Character11getPropertyEi+0x1788>
  566934:	ea000568 	b	567edc <_ZNK9Character11getPropertyEi+0x1774>
  566938:	ea00049b 	b	567bac <_ZNK9Character11getPropertyEi+0x1444>
  56693c:	ea000498 	b	567ba4 <_ZNK9Character11getPropertyEi+0x143c>
  566940:	ea0006af 	b	568404 <_ZNK9Character11getPropertyEi+0x1c9c>
  566944:	ea0006ac 	b	5683fc <_ZNK9Character11getPropertyEi+0x1c94>
  566948:	ea000619 	b	5681b4 <_ZNK9Character11getPropertyEi+0x1a4c>
  56694c:	ea000616 	b	5681ac <_ZNK9Character11getPropertyEi+0x1a44>
  566950:	ea000693 	b	5683a4 <_ZNK9Character11getPropertyEi+0x1c3c>
  566954:	ea00067c 	b	56834c <_ZNK9Character11getPropertyEi+0x1be4>
  566958:	ea0005a9 	b	568004 <_ZNK9Character11getPropertyEi+0x189c>
  56695c:	ea000592 	b	567fac <_ZNK9Character11getPropertyEi+0x1844>
  566960:	ea0005da 	b	5680d0 <_ZNK9Character11getPropertyEi+0x1968>
  566964:	ea0005d7 	b	5680c8 <_ZNK9Character11getPropertyEi+0x1960>
  566968:	ea000054 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56696c:	ea0005d0 	b	5680b4 <_ZNK9Character11getPropertyEi+0x194c>
  566970:	ea0005ca 	b	5680a0 <_ZNK9Character11getPropertyEi+0x1938>
  566974:	ea000667 	b	568318 <_ZNK9Character11getPropertyEi+0x1bb0>
  566978:	ea0005f9 	b	568164 <_ZNK9Character11getPropertyEi+0x19fc>
  56697c:	ea0004a3 	b	567c10 <_ZNK9Character11getPropertyEi+0x14a8>
  566980:	ea000491 	b	567bcc <_ZNK9Character11getPropertyEi+0x1464>
  566984:	ea000655 	b	5682e0 <_ZNK9Character11getPropertyEi+0x1b78>
  566988:	ea000639 	b	568274 <_ZNK9Character11getPropertyEi+0x1b0c>
  56698c:	ea00001f 	b	566a10 <_ZNK9Character11getPropertyEi+0x2a8>
  566990:	ea000603 	b	5681a4 <_ZNK9Character11getPropertyEi+0x1a3c>
  566994:	ea00061f 	b	568218 <_ZNK9Character11getPropertyEi+0x1ab0>
  566998:	ea00061a 	b	568208 <_ZNK9Character11getPropertyEi+0x1aa0>
  56699c:	ea00057d 	b	567f98 <_ZNK9Character11getPropertyEi+0x1830>
  5669a0:	ea000577 	b	567f84 <_ZNK9Character11getPropertyEi+0x181c>
  5669a4:	ea000612 	b	5681f4 <_ZNK9Character11getPropertyEi+0x1a8c>
  5669a8:	ea00060c 	b	5681e0 <_ZNK9Character11getPropertyEi+0x1a78>
  5669ac:	ea0005b6 	b	56808c <_ZNK9Character11getPropertyEi+0x1924>
  5669b0:	ea0005b0 	b	568078 <_ZNK9Character11getPropertyEi+0x1910>
  5669b4:	ea000603 	b	5681c8 <_ZNK9Character11getPropertyEi+0x1a60>
  5669b8:	ea0005ff 	b	5681bc <_ZNK9Character11getPropertyEi+0x1a54>
  5669bc:	ea000604 	b	5681d4 <_ZNK9Character11getPropertyEi+0x1a6c>
  5669c0:	ea0000f6 	b	566da0 <_ZNK9Character11getPropertyEi+0x638>
  5669c4:	ea0000a1 	b	566c50 <_ZNK9Character11getPropertyEi+0x4e8>
  5669c8:	ea00009d 	b	566c44 <_ZNK9Character11getPropertyEi+0x4dc>
  5669cc:	ea000083 	b	566be0 <_ZNK9Character11getPropertyEi+0x478>
  5669d0:	ea00007f 	b	566bd4 <_ZNK9Character11getPropertyEi+0x46c>
  5669d4:	ea00007b 	b	566bc8 <_ZNK9Character11getPropertyEi+0x460>
  5669d8:	ea000077 	b	566bbc <_ZNK9Character11getPropertyEi+0x454>
  5669dc:	ea000071 	b	566ba8 <_ZNK9Character11getPropertyEi+0x440>
  5669e0:	ea00006b 	b	566b94 <_ZNK9Character11getPropertyEi+0x42c>
  5669e4:	ea0000d1 	b	566d30 <_ZNK9Character11getPropertyEi+0x5c8>
  5669e8:	ea0000b5 	b	566cc4 <_ZNK9Character11getPropertyEi+0x55c>
  5669ec:	ea0000b1 	b	566cb8 <_ZNK9Character11getPropertyEi+0x550>
  5669f0:	ea0000a3 	b	566c84 <_ZNK9Character11getPropertyEi+0x51c>
  5669f4:	ea000031 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5669f8:	ea0000d2 	b	566d48 <_ZNK9Character11getPropertyEi+0x5e0>
  5669fc:	ea0000ce 	b	566d3c <_ZNK9Character11getPropertyEi+0x5d4>
  566a00:	ea000056 	b	566b60 <_ZNK9Character11getPropertyEi+0x3f8>
  566a04:	ea000048 	b	566b2c <_ZNK9Character11getPropertyEi+0x3c4>
  566a08:	ea00003d 	b	566b04 <_ZNK9Character11getPropertyEi+0x39c>
  566a0c:	ea00002f 	b	566ad0 <_ZNK9Character11getPropertyEi+0x368>
  566a10:	ebf94ae9 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  566a14:	e3500000 	cmp	r0, #0	; 0x0
  566a18:	0a00067d 	beq	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566a1c:	e1a00005 	mov	r0, r5
  566a20:	eb005225 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  566a24:	e3500000 	cmp	r0, #0	; 0x0
  566a28:	1a000679 	bne	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566a2c:	e59539c0 	ldr	r3, [r5, #2496]
  566a30:	e3530000 	cmp	r3, #0	; 0x0
  566a34:	1a000676 	bne	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566a38:	e5d53901 	ldrb	r3, [r5, #2305]
  566a3c:	e3530000 	cmp	r3, #0	; 0x0
  566a40:	1a000673 	bne	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566a44:	e1a00005 	mov	r0, r5
  566a48:	eb000b8d 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  566a4c:	e3500000 	cmp	r0, #0	; 0x0
  566a50:	1a00066f 	bne	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566a54:	e30038b8 	movw	r3, #2232	; 0x8b8
  566a58:	e3a00001 	mov	r0, #1	; 0x1
  566a5c:	e3a01000 	mov	r1, #0	; 0x0
  566a60:	e18560d3 	ldrd	r6, [r5, r3]
  566a64:	e0062000 	and	r2, r6, r0
  566a68:	e0073001 	and	r3, r7, r1
  566a6c:	e3520001 	cmp	r2, #1	; 0x1
  566a70:	0a000665 	beq	56840c <_ZNK9Character11getPropertyEi+0x1ca4>
  566a74:	e5953000 	ldr	r3, [r5]
  566a78:	e1a00005 	mov	r0, r5
  566a7c:	e1a0e00f 	mov	lr, pc
  566a80:	e593f164 	ldr	pc, [r3, #356]
  566a84:	e3500000 	cmp	r0, #0	; 0x0
  566a88:	03a03001 	moveq	r3, #1	; 0x1
  566a8c:	0a00000b 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566a90:	e5953000 	ldr	r3, [r5]
  566a94:	e1a00005 	mov	r0, r5
  566a98:	e1a0e00f 	mov	lr, pc
  566a9c:	e593f164 	ldr	pc, [r3, #356]
  566aa0:	ebfb8c9d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  566aa4:	e3500001 	cmp	r0, #1	; 0x1
  566aa8:	1a000659 	bne	568414 <_ZNK9Character11getPropertyEi+0x1cac>
  566aac:	e285006c 	add	r0, r5, #108	; 0x6c
  566ab0:	e3a0108e 	mov	r1, #142	; 0x8e
  566ab4:	ebfd9a31 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  566ab8:	e2203001 	eor	r3, r0, #1	; 0x1
  566abc:	e6ef3073 	uxtb	r3, r3
  566ac0:	e1a00003 	mov	r0, r3
  566ac4:	e28ddf6d 	add	sp, sp, #436	; 0x1b4
  566ac8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  566acc:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  566ad0:	e30028b8 	movw	r2, #2232	; 0x8b8
  566ad4:	e3a04202 	mov	r4, #536870912	; 0x20000000
  566ad8:	e3a05000 	mov	r5, #0	; 0x0
  566adc:	e3a03000 	mov	r3, #0	; 0x0
  566ae0:	e18060d2 	ldrd	r6, [r0, r2]
  566ae4:	e0060004 	and	r0, r6, r4
  566ae8:	e0071005 	and	r1, r7, r5
  566aec:	e3500202 	cmp	r0, #536870912	; 0x20000000
  566af0:	1afffff2 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566af4:	e1510003 	cmp	r1, r3
  566af8:	13a03000 	movne	r3, #0	; 0x0
  566afc:	03a03001 	moveq	r3, #1	; 0x1
  566b00:	eaffffee 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b04:	e30038b8 	movw	r3, #2232	; 0x8b8
  566b08:	e3a01000 	mov	r1, #0	; 0x0
  566b0c:	e18060d3 	ldrd	r6, [r0, r3]
  566b10:	e3a00401 	mov	r0, #16777216	; 0x1000000
  566b14:	e0062000 	and	r2, r6, r0
  566b18:	e0073001 	and	r3, r7, r1
  566b1c:	e3520401 	cmp	r2, #16777216	; 0x1000000
  566b20:	0a000649 	beq	56844c <_ZNK9Character11getPropertyEi+0x1ce4>
  566b24:	e3a03000 	mov	r3, #0	; 0x0
  566b28:	eaffffe4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b2c:	e30028b8 	movw	r2, #2232	; 0x8b8
  566b30:	e3a04602 	mov	r4, #2097152	; 0x200000
  566b34:	e3a05000 	mov	r5, #0	; 0x0
  566b38:	e3a03000 	mov	r3, #0	; 0x0
  566b3c:	e18060d2 	ldrd	r6, [r0, r2]
  566b40:	e0060004 	and	r0, r6, r4
  566b44:	e0071005 	and	r1, r7, r5
  566b48:	e3500602 	cmp	r0, #2097152	; 0x200000
  566b4c:	1affffdb 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b50:	e1510003 	cmp	r1, r3
  566b54:	13a03000 	movne	r3, #0	; 0x0
  566b58:	03a03001 	moveq	r3, #1	; 0x1
  566b5c:	eaffffd7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b60:	e30028b8 	movw	r2, #2232	; 0x8b8
  566b64:	e3a04501 	mov	r4, #4194304	; 0x400000
  566b68:	e3a05000 	mov	r5, #0	; 0x0
  566b6c:	e3a03000 	mov	r3, #0	; 0x0
  566b70:	e18060d2 	ldrd	r6, [r0, r2]
  566b74:	e0060004 	and	r0, r6, r4
  566b78:	e0071005 	and	r1, r7, r5
  566b7c:	e3500501 	cmp	r0, #4194304	; 0x400000
  566b80:	1affffce 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b84:	e1510003 	cmp	r1, r3
  566b88:	13a03000 	movne	r3, #0	; 0x0
  566b8c:	03a03001 	moveq	r3, #1	; 0x1
  566b90:	eaffffca 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566b94:	e59036b4 	ldr	r3, [r0, #1716]
  566b98:	e3530002 	cmp	r3, #2	; 0x2
  566b9c:	13a03000 	movne	r3, #0	; 0x0
  566ba0:	03a03001 	moveq	r3, #1	; 0x1
  566ba4:	eaffffc5 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566ba8:	e59036b4 	ldr	r3, [r0, #1716]
  566bac:	e3530001 	cmp	r3, #1	; 0x1
  566bb0:	13a03000 	movne	r3, #0	; 0x0
  566bb4:	03a03001 	moveq	r3, #1	; 0x1
  566bb8:	eaffffc0 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566bbc:	e5903670 	ldr	r3, [r0, #1648]
  566bc0:	e7e032d3 	ubfx	r3, r3, #5, #1
  566bc4:	eaffffbd 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566bc8:	e5903670 	ldr	r3, [r0, #1648]
  566bcc:	e7e03253 	ubfx	r3, r3, #4, #1
  566bd0:	eaffffba 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566bd4:	e5903670 	ldr	r3, [r0, #1648]
  566bd8:	e7e034d3 	ubfx	r3, r3, #9, #1
  566bdc:	eaffffb7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566be0:	eb001047 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566be4:	e3500000 	cmp	r0, #0	; 0x0
  566be8:	1a00000a 	bne	566c18 <_ZNK9Character11getPropertyEi+0x4b0>
  566bec:	e5953884 	ldr	r3, [r5, #2180]
  566bf0:	e3530000 	cmp	r3, #0	; 0x0
  566bf4:	0a000007 	beq	566c18 <_ZNK9Character11getPropertyEi+0x4b0>
  566bf8:	e30028b8 	movw	r2, #2232	; 0x8b8
  566bfc:	e3a06c01 	mov	r6, #256	; 0x100
  566c00:	e3a07000 	mov	r7, #0	; 0x0
  566c04:	e18580d2 	ldrd	r8, [r5, r2]
  566c08:	e0080006 	and	r0, r8, r6
  566c0c:	e0091007 	and	r1, r9, r7
  566c10:	e3500c01 	cmp	r0, #256	; 0x100
  566c14:	0a0007b5 	beq	568af0 <_ZNK9Character11getPropertyEi+0x2388>
  566c18:	e5953670 	ldr	r3, [r5, #1648]
  566c1c:	e2033e21 	and	r3, r3, #528	; 0x210
  566c20:	e3530e21 	cmp	r3, #528	; 0x210
  566c24:	13a03000 	movne	r3, #0	; 0x0
  566c28:	1affffa4 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566c2c:	e5953000 	ldr	r3, [r5]
  566c30:	e1a00005 	mov	r0, r5
  566c34:	e1a0e00f 	mov	lr, pc
  566c38:	e593f180 	ldr	pc, [r3, #384]
  566c3c:	e1a03000 	mov	r3, r0
  566c40:	eaffff9e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566c44:	eb000adf 	bl	5697c8 <_ZNK9Character14wantToMeleeHitEv>
  566c48:	e1a03000 	mov	r3, r0
  566c4c:	eaffff9b 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566c50:	e30028b8 	movw	r2, #2232	; 0x8b8
  566c54:	e3a04000 	mov	r4, #0	; 0x0
  566c58:	e3a03000 	mov	r3, #0	; 0x0
  566c5c:	e3a05004 	mov	r5, #4	; 0x4
  566c60:	e18060d2 	ldrd	r6, [r0, r2]
  566c64:	e0060004 	and	r0, r6, r4
  566c68:	e0071005 	and	r1, r7, r5
  566c6c:	e1500003 	cmp	r0, r3
  566c70:	1affff92 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566c74:	e3510004 	cmp	r1, #4	; 0x4
  566c78:	13a03000 	movne	r3, #0	; 0x0
  566c7c:	03a03001 	moveq	r3, #1	; 0x1
  566c80:	eaffff8e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566c84:	e30028b8 	movw	r2, #2232	; 0x8b8
  566c88:	e3a04601 	mov	r4, #1048576	; 0x100000
  566c8c:	e3a05000 	mov	r5, #0	; 0x0
  566c90:	e3a03000 	mov	r3, #0	; 0x0
  566c94:	e18060d2 	ldrd	r6, [r0, r2]
  566c98:	e0060004 	and	r0, r6, r4
  566c9c:	e0071005 	and	r1, r7, r5
  566ca0:	e3500601 	cmp	r0, #1048576	; 0x100000
  566ca4:	1affff85 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566ca8:	e1510003 	cmp	r1, r3
  566cac:	13a03000 	movne	r3, #0	; 0x0
  566cb0:	03a03001 	moveq	r3, #1	; 0x1
  566cb4:	eaffff81 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566cb8:	e5903670 	ldr	r3, [r0, #1648]
  566cbc:	e7e03353 	ubfx	r3, r3, #6, #1
  566cc0:	eaffff7e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566cc4:	e59f35b8 	ldr	r3, [pc, #1464]	; 567284 <_ZNK9Character11getPropertyEi+0xb1c>
  566cc8:	e5902050 	ldr	r2, [r0, #80]
  566ccc:	e7943003 	ldr	r3, [r4, r3]
  566cd0:	e1a01302 	lsl	r1, r2, #6
  566cd4:	e5933010 	ldr	r3, [r3, #16]
  566cd8:	e0412182 	sub	r2, r1, r2, lsl #3
  566cdc:	e0833002 	add	r3, r3, r2
  566ce0:	e5932028 	ldr	r2, [r3, #40]
  566ce4:	e5933024 	ldr	r3, [r3, #36]
  566ce8:	e1530002 	cmp	r3, r2
  566cec:	0a000706 	beq	56890c <_ZNK9Character11getPropertyEi+0x21a4>
  566cf0:	e5933000 	ldr	r3, [r3]
  566cf4:	e3530000 	cmp	r3, #0	; 0x0
  566cf8:	ba000703 	blt	56890c <_ZNK9Character11getPropertyEi+0x21a4>
  566cfc:	e5903960 	ldr	r3, [r0, #2400]
  566d00:	e3530000 	cmp	r3, #0	; 0x0
  566d04:	0a000007 	beq	566d28 <_ZNK9Character11getPropertyEi+0x5c0>
  566d08:	e593204c 	ldr	r2, [r3, #76]
  566d0c:	e3a06002 	mov	r6, #2	; 0x2
  566d10:	e3a07000 	mov	r7, #0	; 0x0
  566d14:	e1c281d8 	ldrd	r8, [r2, #24]
  566d18:	e0080006 	and	r0, r8, r6
  566d1c:	e0091007 	and	r1, r9, r7
  566d20:	e1902001 	orrs	r2, r0, r1
  566d24:	1a000666 	bne	5686c4 <_ZNK9Character11getPropertyEi+0x1f5c>
  566d28:	e3a03001 	mov	r3, #1	; 0x1
  566d2c:	eaffff63 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566d30:	e5903670 	ldr	r3, [r0, #1648]
  566d34:	e7e033d3 	ubfx	r3, r3, #7, #1
  566d38:	eaffff60 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566d3c:	eb000ad0 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  566d40:	e1a03000 	mov	r3, r0
  566d44:	eaffff5d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566d48:	eb000fed 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566d4c:	e3500000 	cmp	r0, #0	; 0x0
  566d50:	1a000007 	bne	566d74 <_ZNK9Character11getPropertyEi+0x60c>
  566d54:	e30038b8 	movw	r3, #2232	; 0x8b8
  566d58:	e3a00502 	mov	r0, #8388608	; 0x800000
  566d5c:	e3a01000 	mov	r1, #0	; 0x0
  566d60:	e18560d3 	ldrd	r6, [r5, r3]
  566d64:	e0062000 	and	r2, r6, r0
  566d68:	e0073001 	and	r3, r7, r1
  566d6c:	e3520502 	cmp	r2, #8388608	; 0x800000
  566d70:	0a000709 	beq	56899c <_ZNK9Character11getPropertyEi+0x2234>
  566d74:	e1a00005 	mov	r0, r5
  566d78:	eb000fe1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566d7c:	e3500000 	cmp	r0, #0	; 0x0
  566d80:	0a00069e 	beq	568800 <_ZNK9Character11getPropertyEi+0x2098>
  566d84:	e5d53901 	ldrb	r3, [r5, #2305]
  566d88:	e3530000 	cmp	r3, #0	; 0x0
  566d8c:	0a00069b 	beq	568800 <_ZNK9Character11getPropertyEi+0x2098>
  566d90:	e5953914 	ldr	r3, [r5, #2324]
  566d94:	e2533000 	subs	r3, r3, #0	; 0x0
  566d98:	13a03001 	movne	r3, #1	; 0x1
  566d9c:	eaffff47 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566da0:	e5903670 	ldr	r3, [r0, #1648]
  566da4:	e7e031d3 	ubfx	r3, r3, #3, #1
  566da8:	eaffff44 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566dac:	eb00b3ea 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  566db0:	e1a03000 	mov	r3, r0
  566db4:	eaffff41 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566db8:	e5d038e0 	ldrb	r3, [r0, #2272]
  566dbc:	eaffff3f 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566dc0:	e5d0366c 	ldrb	r3, [r0, #1644]
  566dc4:	e3530000 	cmp	r3, #0	; 0x0
  566dc8:	0affff3c 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566dcc:	e59f24b4 	ldr	r2, [pc, #1204]	; 567288 <_ZNK9Character11getPropertyEi+0xb20>
  566dd0:	e3073abc 	movw	r3, #31420	; 0x7abc
  566dd4:	e3403001 	movt	r3, #1	; 0x1
  566dd8:	e7942002 	ldr	r2, [r4, r2]
  566ddc:	e5922000 	ldr	r2, [r2]
  566de0:	e7923003 	ldr	r3, [r2, r3]
  566de4:	e593301c 	ldr	r3, [r3, #28]
  566de8:	e1a00003 	mov	r0, r3
  566dec:	e5933000 	ldr	r3, [r3]
  566df0:	e1a0e00f 	mov	lr, pc
  566df4:	e593f010 	ldr	pc, [r3, #16]
  566df8:	e59539f0 	ldr	r3, [r5, #2544]
  566dfc:	e2833c27 	add	r3, r3, #9984	; 0x2700
  566e00:	e2833010 	add	r3, r3, #16	; 0x10
  566e04:	e1500003 	cmp	r0, r3
  566e08:	33a03000 	movcc	r3, #0	; 0x0
  566e0c:	23a03001 	movcs	r3, #1	; 0x1
  566e10:	eaffff2a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566e14:	eb000fba 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566e18:	e3500000 	cmp	r0, #0	; 0x0
  566e1c:	13a03001 	movne	r3, #1	; 0x1
  566e20:	1affff26 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566e24:	e1a00005 	mov	r0, r5
  566e28:	eb00ad49 	bl	592354 <_ZNK9Character14hasCombatTokenEv>
  566e2c:	e1a03000 	mov	r3, r0
  566e30:	eaffff22 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566e34:	eb000fb2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566e38:	e3500000 	cmp	r0, #0	; 0x0
  566e3c:	1a000673 	bne	568810 <_ZNK9Character11getPropertyEi+0x20a8>
  566e40:	e5953884 	ldr	r3, [r5, #2180]
  566e44:	e3530000 	cmp	r3, #0	; 0x0
  566e48:	0a000007 	beq	566e6c <_ZNK9Character11getPropertyEi+0x704>
  566e4c:	e30038b8 	movw	r3, #2232	; 0x8b8
  566e50:	e3a00c01 	mov	r0, #256	; 0x100
  566e54:	e3a01000 	mov	r1, #0	; 0x0
  566e58:	e18560d3 	ldrd	r6, [r5, r3]
  566e5c:	e0062000 	and	r2, r6, r0
  566e60:	e0073001 	and	r3, r7, r1
  566e64:	e3520c01 	cmp	r2, #256	; 0x100
  566e68:	0a000666 	beq	568808 <_ZNK9Character11getPropertyEi+0x20a0>
  566e6c:	e1a00005 	mov	r0, r5
  566e70:	eb00ad37 	bl	592354 <_ZNK9Character14hasCombatTokenEv>
  566e74:	e1a03000 	mov	r3, r0
  566e78:	eaffff10 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566e7c:	e28d6084 	add	r6, sp, #132	; 0x84
  566e80:	e1a01000 	mov	r1, r0
  566e84:	e5953000 	ldr	r3, [r5]
  566e88:	e1a00006 	mov	r0, r6
  566e8c:	e1a0e00f 	mov	lr, pc
  566e90:	e593f06c 	ldr	pc, [r3, #108]
  566e94:	e5953960 	ldr	r3, [r5, #2400]
  566e98:	e28d4078 	add	r4, sp, #120	; 0x78
  566e9c:	e1a00003 	mov	r0, r3
  566ea0:	e5933000 	ldr	r3, [r3]
  566ea4:	e1a0e00f 	mov	lr, pc
  566ea8:	e593f140 	ldr	pc, [r3, #320]
  566eac:	e1a03000 	mov	r3, r0
  566eb0:	e1a01000 	mov	r1, r0
  566eb4:	e1a00004 	mov	r0, r4
  566eb8:	e5933000 	ldr	r3, [r3]
  566ebc:	e1a0e00f 	mov	lr, pc
  566ec0:	e593f06c 	ldr	pc, [r3, #108]
  566ec4:	e1a00006 	mov	r0, r6
  566ec8:	e1a01004 	mov	r1, r4
  566ecc:	ebfa37bf 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  566ed0:	eddf7ae7 	flds	s15, [pc, #924]
  566ed4:	ee070a10 	fmsr	s14, r0
  566ed8:	eeb47ae7 	fcmpes	s14, s15
  566edc:	eef1fa10 	fmstat
  566ee0:	83a03000 	movhi	r3, #0	; 0x0
  566ee4:	93a03001 	movls	r3, #1	; 0x1
  566ee8:	eafffef4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566eec:	e28d609c 	add	r6, sp, #156	; 0x9c
  566ef0:	e1a01000 	mov	r1, r0
  566ef4:	e5953000 	ldr	r3, [r5]
  566ef8:	e1a00006 	mov	r0, r6
  566efc:	e1a0e00f 	mov	lr, pc
  566f00:	e593f06c 	ldr	pc, [r3, #108]
  566f04:	e5953960 	ldr	r3, [r5, #2400]
  566f08:	e28d4090 	add	r4, sp, #144	; 0x90
  566f0c:	e1a01003 	mov	r1, r3
  566f10:	e1a00004 	mov	r0, r4
  566f14:	e5933000 	ldr	r3, [r3]
  566f18:	e1a0e00f 	mov	lr, pc
  566f1c:	e593f06c 	ldr	pc, [r3, #108]
  566f20:	e1a01004 	mov	r1, r4
  566f24:	e1a00006 	mov	r0, r6
  566f28:	ebfa37a8 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  566f2c:	ee080a10 	fmsr	s16, r0
  566f30:	e1a00005 	mov	r0, r5
  566f34:	eb000f72 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  566f38:	e3500000 	cmp	r0, #0	; 0x0
  566f3c:	1a000674 	bne	568914 <_ZNK9Character11getPropertyEi+0x21ac>
  566f40:	eddf7acc 	flds	s15, [pc, #816]
  566f44:	eef47ac8 	fcmpes	s15, s16
  566f48:	eef1fa10 	fmstat
  566f4c:	b3a03000 	movlt	r3, #0	; 0x0
  566f50:	a3a03001 	movge	r3, #1	; 0x1
  566f54:	eafffed9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566f58:	e5901960 	ldr	r1, [r0, #2400]
  566f5c:	e3510000 	cmp	r1, #0	; 0x0
  566f60:	01a03001 	moveq	r3, r1
  566f64:	0afffed5 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566f68:	eb000973 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  566f6c:	e1a03000 	mov	r3, r0
  566f70:	eafffed2 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566f74:	e28d60b4 	add	r6, sp, #180	; 0xb4
  566f78:	e1a01000 	mov	r1, r0
  566f7c:	e5953000 	ldr	r3, [r5]
  566f80:	e1a00006 	mov	r0, r6
  566f84:	e1a0e00f 	mov	lr, pc
  566f88:	e593f06c 	ldr	pc, [r3, #108]
  566f8c:	e5953960 	ldr	r3, [r5, #2400]
  566f90:	e28d40a8 	add	r4, sp, #168	; 0xa8
  566f94:	e1a01003 	mov	r1, r3
  566f98:	e1a00004 	mov	r0, r4
  566f9c:	e5933000 	ldr	r3, [r3]
  566fa0:	e1a0e00f 	mov	lr, pc
  566fa4:	e593f06c 	ldr	pc, [r3, #108]
  566fa8:	e1a00006 	mov	r0, r6
  566fac:	e1a01004 	mov	r1, r4
  566fb0:	ebfa3786 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  566fb4:	eddf7ab0 	flds	s15, [pc, #704]
  566fb8:	ee060a90 	fmsr	s13, r0
  566fbc:	eef46ae7 	fcmpes	s13, s15
  566fc0:	eef1fa10 	fmstat
  566fc4:	83a03000 	movhi	r3, #0	; 0x0
  566fc8:	93a03001 	movls	r3, #1	; 0x1
  566fcc:	eafffebb 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566fd0:	e3a01000 	mov	r1, #0	; 0x0
  566fd4:	eb000958 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  566fd8:	e1a03000 	mov	r3, r0
  566fdc:	eafffeb7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  566fe0:	e5903960 	ldr	r3, [r0, #2400]
  566fe4:	e3530000 	cmp	r3, #0	; 0x0
  566fe8:	0a0002b4 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  566fec:	e593204c 	ldr	r2, [r3, #76]
  566ff0:	e3a04002 	mov	r4, #2	; 0x2
  566ff4:	e3a05000 	mov	r5, #0	; 0x0
  566ff8:	e1c261d8 	ldrd	r6, [r2, #24]
  566ffc:	e0060004 	and	r0, r6, r4
  567000:	e0071005 	and	r1, r7, r5
  567004:	e1902001 	orrs	r2, r0, r1
  567008:	0a00065f 	beq	56898c <_ZNK9Character11getPropertyEi+0x2224>
  56700c:	e5932884 	ldr	r2, [r3, #2180]
  567010:	e3520000 	cmp	r2, #0	; 0x0
  567014:	0a000007 	beq	567038 <_ZNK9Character11getPropertyEi+0x8d0>
  567018:	e30028b8 	movw	r2, #2232	; 0x8b8
  56701c:	e3a04c01 	mov	r4, #256	; 0x100
  567020:	e3a05000 	mov	r5, #0	; 0x0
  567024:	e18360d2 	ldrd	r6, [r3, r2]
  567028:	e0060004 	and	r0, r6, r4
  56702c:	e0071005 	and	r1, r7, r5
  567030:	e3500c01 	cmp	r0, #256	; 0x100
  567034:	0a0005b2 	beq	568704 <_ZNK9Character11getPropertyEi+0x1f9c>
  567038:	e3a03001 	mov	r3, #1	; 0x1
  56703c:	eafffe9f 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567040:	e5903884 	ldr	r3, [r0, #2180]
  567044:	e3530000 	cmp	r3, #0	; 0x0
  567048:	0a00029c 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  56704c:	e1a00003 	mov	r0, r3
  567050:	e3a0103f 	mov	r1, #63	; 0x3f
  567054:	e5933000 	ldr	r3, [r3]
  567058:	e1a0e00f 	mov	lr, pc
  56705c:	e593f024 	ldr	pc, [r3, #36]
  567060:	e1a03000 	mov	r3, r0
  567064:	eafffe95 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567068:	e59f321c 	ldr	r3, [pc, #540]	; 56728c <_ZNK9Character11getPropertyEi+0xb24>
  56706c:	e7943003 	ldr	r3, [r4, r3]
  567070:	e5d33000 	ldrb	r3, [r3]
  567074:	e3530000 	cmp	r3, #0	; 0x0
  567078:	13a03000 	movne	r3, #0	; 0x0
  56707c:	1afffe8f 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567080:	eb00ac7c 	bl	592278 <_ZNK9Character20isCombatTimerExpiredEv>
  567084:	e1a03000 	mov	r3, r0
  567088:	eafffe8c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56708c:	e59039c0 	ldr	r3, [r0, #2496]
  567090:	e2533000 	subs	r3, r3, #0	; 0x0
  567094:	13a03001 	movne	r3, #1	; 0x1
  567098:	eafffe88 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56709c:	e5d036ea 	ldrb	r3, [r0, #1770]
  5670a0:	eafffe86 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670a4:	eb005084 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  5670a8:	e1a03000 	mov	r3, r0
  5670ac:	eafffe83 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670b0:	e5d03625 	ldrb	r3, [r0, #1573]
  5670b4:	eafffe81 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670b8:	e5903638 	ldr	r3, [r0, #1592]
  5670bc:	e2533000 	subs	r3, r3, #0	; 0x0
  5670c0:	13a03001 	movne	r3, #1	; 0x1
  5670c4:	eafffe7d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670c8:	e5d03623 	ldrb	r3, [r0, #1571]
  5670cc:	eafffe7b 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670d0:	e59038b8 	ldr	r3, [r0, #2232]
  5670d4:	e2033001 	and	r3, r3, #1	; 0x1
  5670d8:	eafffe78 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670dc:	eb0009e8 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  5670e0:	e1a03000 	mov	r3, r0
  5670e4:	eafffe75 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670e8:	eb0009bf 	bl	5697ec <_ZNK9Character14isAtWaterLevelEv>
  5670ec:	e1a03000 	mov	r3, r0
  5670f0:	eafffe72 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670f4:	e5d03a64 	ldrb	r3, [r0, #2660]
  5670f8:	eafffe70 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5670fc:	e5900960 	ldr	r0, [r0, #2400]
  567100:	e3500000 	cmp	r0, #0	; 0x0
  567104:	0a0005b3 	beq	5687d8 <_ZNK9Character11getPropertyEi+0x2070>
  567108:	eb01ce2b 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  56710c:	e3500000 	cmp	r0, #0	; 0x0
  567110:	0a0005b0 	beq	5687d8 <_ZNK9Character11getPropertyEi+0x2070>
  567114:	e5953960 	ldr	r3, [r5, #2400]
  567118:	e5d3377d 	ldrb	r3, [r3, #1917]
  56711c:	eafffe67 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567120:	e5903960 	ldr	r3, [r0, #2400]
  567124:	e3530000 	cmp	r3, #0	; 0x0
  567128:	0a000008 	beq	567150 <_ZNK9Character11getPropertyEi+0x9e8>
  56712c:	e593204c 	ldr	r2, [r3, #76]
  567130:	e3a04002 	mov	r4, #2	; 0x2
  567134:	e3a05000 	mov	r5, #0	; 0x0
  567138:	e1c261d8 	ldrd	r6, [r2, #24]
  56713c:	e0060004 	and	r0, r6, r4
  567140:	e0071005 	and	r1, r7, r5
  567144:	e1902001 	orrs	r2, r0, r1
  567148:	15d3377c 	ldrbne	r3, [r3, #1916]
  56714c:	1afffe5b 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567150:	e3a03000 	mov	r3, #0	; 0x0
  567154:	eafffe59 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567158:	e5d0377d 	ldrb	r3, [r0, #1917]
  56715c:	eafffe57 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567160:	e5d0377f 	ldrb	r3, [r0, #1919]
  567164:	eafffe55 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567168:	e5d0377e 	ldrb	r3, [r0, #1918]
  56716c:	eafffe53 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567170:	e5900960 	ldr	r0, [r0, #2400]
  567174:	e3500000 	cmp	r0, #0	; 0x0
  567178:	0a00000d 	beq	5671b4 <_ZNK9Character11getPropertyEi+0xa4c>
  56717c:	eb01ce0e 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  567180:	e3500000 	cmp	r0, #0	; 0x0
  567184:	13a03001 	movne	r3, #1	; 0x1
  567188:	1afffe4c 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56718c:	e5951960 	ldr	r1, [r5, #2400]
  567190:	e3a04002 	mov	r4, #2	; 0x2
  567194:	e3a05000 	mov	r5, #0	; 0x0
  567198:	e591304c 	ldr	r3, [r1, #76]
  56719c:	e1c361d8 	ldrd	r6, [r3, #24]
  5671a0:	e0073005 	and	r3, r7, r5
  5671a4:	e0062004 	and	r2, r6, r4
  5671a8:	e1920003 	orrs	r0, r2, r3
  5671ac:	15d1377e 	ldrbne	r3, [r1, #1918]
  5671b0:	1afffe42 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671b4:	e3a03000 	mov	r3, #0	; 0x0
  5671b8:	eafffe40 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671bc:	e5d038df 	ldrb	r3, [r0, #2271]
  5671c0:	eafffe3e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671c4:	e5d0377c 	ldrb	r3, [r0, #1916]
  5671c8:	eafffe3c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671cc:	e5d038de 	ldrb	r3, [r0, #2270]
  5671d0:	eafffe3a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671d4:	e5d0361f 	ldrb	r3, [r0, #1567]
  5671d8:	e3530000 	cmp	r3, #0	; 0x0
  5671dc:	13a03001 	movne	r3, #1	; 0x1
  5671e0:	1afffe36 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5671e4:	e5902670 	ldr	r2, [r0, #1648]
  5671e8:	e3003102 	movw	r3, #258	; 0x102
  5671ec:	e3403000 	movt	r3, #0	; 0x0
  5671f0:	e0023003 	and	r3, r2, r3
  5671f4:	e2533000 	subs	r3, r3, #0	; 0x0
  5671f8:	13a03001 	movne	r3, #1	; 0x1
  5671fc:	eafffe2f 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567200:	e30028b8 	movw	r2, #2232	; 0x8b8
  567204:	e3a04101 	mov	r4, #1073741824	; 0x40000000
  567208:	e3a05000 	mov	r5, #0	; 0x0
  56720c:	e3a03000 	mov	r3, #0	; 0x0
  567210:	e18060d2 	ldrd	r6, [r0, r2]
  567214:	e0060004 	and	r0, r6, r4
  567218:	e0071005 	and	r1, r7, r5
  56721c:	e3500101 	cmp	r0, #1073741824	; 0x40000000
  567220:	1afffe26 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567224:	e1510003 	cmp	r1, r3
  567228:	13a03000 	movne	r3, #0	; 0x0
  56722c:	03a03001 	moveq	r3, #1	; 0x1
  567230:	eafffe22 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567234:	e5903884 	ldr	r3, [r0, #2180]
  567238:	e3530000 	cmp	r3, #0	; 0x0
  56723c:	0afffe1f 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567240:	e30028b8 	movw	r2, #2232	; 0x8b8
  567244:	e3a04c01 	mov	r4, #256	; 0x100
  567248:	e3a05000 	mov	r5, #0	; 0x0
  56724c:	e3a03000 	mov	r3, #0	; 0x0
  567250:	e18060d2 	ldrd	r6, [r0, r2]
  567254:	e0060004 	and	r0, r6, r4
  567258:	e0071005 	and	r1, r7, r5
  56725c:	e3500c01 	cmp	r0, #256	; 0x100
  567260:	1afffe16 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567264:	e1510003 	cmp	r1, r3
  567268:	13a03000 	movne	r3, #0	; 0x0
  56726c:	03a03001 	moveq	r3, #1	; 0x1
  567270:	eafffe12 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567274:	49742400 	.word	0x49742400
  567278:	47afc800 	.word	0x47afc800
  56727c:	48afc800 	.word	0x48afc800
  567280:	0091ed28 	.word	0x0091ed28
  567284:	00003600 	.word	0x00003600
  567288:	000047e0 	.word	0x000047e0
  56728c:	00002630 	.word	0x00002630
  567290:	4f1502f9 	.word	0x4f1502f9
  567294:	4b095440 	.word	0x4b095440
  567298:	4a095440 	.word	0x4a095440
  56729c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5672a0:	e3a01000 	mov	r1, #0	; 0x0
  5672a4:	e18060d3 	ldrd	r6, [r0, r3]
  5672a8:	e3a00c01 	mov	r0, #256	; 0x100
  5672ac:	e0062000 	and	r2, r6, r0
  5672b0:	e0073001 	and	r3, r7, r1
  5672b4:	e3520c01 	cmp	r2, #256	; 0x100
  5672b8:	0a0004cc 	beq	5685f0 <_ZNK9Character11getPropertyEi+0x1e88>
  5672bc:	e3a03000 	mov	r3, #0	; 0x0
  5672c0:	eafffdfe 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5672c4:	e5900960 	ldr	r0, [r0, #2400]
  5672c8:	e3500000 	cmp	r0, #0	; 0x0
  5672cc:	0a000007 	beq	5672f0 <_ZNK9Character11getPropertyEi+0xb88>
  5672d0:	e590304c 	ldr	r3, [r0, #76]
  5672d4:	e3a04002 	mov	r4, #2	; 0x2
  5672d8:	e3a05000 	mov	r5, #0	; 0x0
  5672dc:	e1c361d8 	ldrd	r6, [r3, #24]
  5672e0:	e0062004 	and	r2, r6, r4
  5672e4:	e0073005 	and	r3, r7, r5
  5672e8:	e1921003 	orrs	r1, r2, r3
  5672ec:	1a0004e9 	bne	568698 <_ZNK9Character11getPropertyEi+0x1f30>
  5672f0:	e3a03000 	mov	r3, #0	; 0x0
  5672f4:	eafffdf1 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5672f8:	e5904960 	ldr	r4, [r0, #2400]
  5672fc:	e3540000 	cmp	r4, #0	; 0x0
  567300:	0a0001ee 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  567304:	e594304c 	ldr	r3, [r4, #76]
  567308:	e3a00002 	mov	r0, #2	; 0x2
  56730c:	e3a01000 	mov	r1, #0	; 0x0
  567310:	e1c361d8 	ldrd	r6, [r3, #24]
  567314:	e0062000 	and	r2, r6, r0
  567318:	e0073001 	and	r3, r7, r1
  56731c:	e1920003 	orrs	r0, r2, r3
  567320:	0a0001e6 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  567324:	e5943884 	ldr	r3, [r4, #2180]
  567328:	e3530000 	cmp	r3, #0	; 0x0
  56732c:	0a000007 	beq	567350 <_ZNK9Character11getPropertyEi+0xbe8>
  567330:	e30038b8 	movw	r3, #2232	; 0x8b8
  567334:	e3a00c01 	mov	r0, #256	; 0x100
  567338:	e3a01000 	mov	r1, #0	; 0x0
  56733c:	e18460d3 	ldrd	r6, [r4, r3]
  567340:	e0062000 	and	r2, r6, r0
  567344:	e0073001 	and	r3, r7, r1
  567348:	e3520c01 	cmp	r2, #256	; 0x100
  56734c:	0a0005d7 	beq	568ab0 <_ZNK9Character11getPropertyEi+0x2348>
  567350:	e28d70d8 	add	r7, sp, #216	; 0xd8
  567354:	e1a01005 	mov	r1, r5
  567358:	e1a00007 	mov	r0, r7
  56735c:	e28d60cc 	add	r6, sp, #204	; 0xcc
  567360:	e5953000 	ldr	r3, [r5]
  567364:	e1a0e00f 	mov	lr, pc
  567368:	e593f06c 	ldr	pc, [r3, #108]
  56736c:	e5943000 	ldr	r3, [r4]
  567370:	e1a00006 	mov	r0, r6
  567374:	e1a01004 	mov	r1, r4
  567378:	e1a0e00f 	mov	lr, pc
  56737c:	e593f06c 	ldr	pc, [r3, #108]
  567380:	e1a01007 	mov	r1, r7
  567384:	e1a02006 	mov	r2, r6
  567388:	e28d0024 	add	r0, sp, #36	; 0x24
  56738c:	ebfa3537 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  567390:	e5943000 	ldr	r3, [r4]
  567394:	e28d00c0 	add	r0, sp, #192	; 0xc0
  567398:	e1a01004 	mov	r1, r4
  56739c:	e1a0e00f 	mov	lr, pc
  5673a0:	e593f0a4 	ldr	pc, [r3, #164]
  5673a4:	ed9d7a0a 	flds	s14, [sp, #40]
  5673a8:	eddd7a31 	flds	s15, [sp, #196]
  5673ac:	ee677a27 	fmuls	s15, s14, s15
  5673b0:	eddd6a09 	flds	s13, [sp, #36]
  5673b4:	ed9d7a30 	flds	s14, [sp, #192]
  5673b8:	ee467a87 	fmacs	s15, s13, s14
  5673bc:	ed9d7a32 	flds	s14, [sp, #200]
  5673c0:	eddd6a0b 	flds	s13, [sp, #44]
  5673c4:	ee467a87 	fmacs	s15, s13, s14
  5673c8:	eef57ac0 	fcmpezs	s15
  5673cc:	eef1fa10 	fmstat
  5673d0:	53a03001 	movpl	r3, #1	; 0x1
  5673d4:	5afffdb9 	bpl	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5673d8:	e5943000 	ldr	r3, [r4]
  5673dc:	e1a00004 	mov	r0, r4
  5673e0:	e1a0e00f 	mov	lr, pc
  5673e4:	e593f0a0 	ldr	pc, [r3, #160]
  5673e8:	e5953000 	ldr	r3, [r5]
  5673ec:	ee080a10 	fmsr	s16, r0
  5673f0:	e1a00005 	mov	r0, r5
  5673f4:	e1a0e00f 	mov	lr, pc
  5673f8:	e593f0a0 	ldr	pc, [r3, #160]
  5673fc:	eef17a04 	fconsts	s15, #20
  567400:	ee070a10 	fmsr	s14, r0
  567404:	ee388a47 	fsubs	s16, s16, s14
  567408:	eeb48ae7 	fcmpes	s16, s15
  56740c:	eef1fa10 	fmstat
  567410:	c3a03000 	movgt	r3, #0	; 0x0
  567414:	d3a03001 	movle	r3, #1	; 0x1
  567418:	eafffda8 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56741c:	e5903704 	ldr	r3, [r0, #1796]
  567420:	e590083c 	ldr	r0, [r0, #2108]
  567424:	e3530000 	cmp	r3, #0	; 0x0
  567428:	ba0004f2 	blt	5687f8 <_ZNK9Character11getPropertyEi+0x2090>
  56742c:	e59027d4 	ldr	r2, [r0, #2004]
  567430:	e1530002 	cmp	r3, r2
  567434:	aa0004ef 	bge	5687f8 <_ZNK9Character11getPropertyEi+0x2090>
  567438:	e59027e8 	ldr	r2, [r0, #2024]
  56743c:	e3a0102c 	mov	r1, #44	; 0x2c
  567440:	e0232391 	mla	r3, r1, r3, r2
  567444:	e5931014 	ldr	r1, [r3, #20]
  567448:	eb02e266 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  56744c:	e2504000 	subs	r4, r0, #0	; 0x0
  567450:	0a000002 	beq	567460 <_ZNK9Character11getPropertyEi+0xcf8>
  567454:	e5d43622 	ldrb	r3, [r4, #1570]
  567458:	e3530000 	cmp	r3, #0	; 0x0
  56745c:	1a0003f4 	bne	568434 <_ZNK9Character11getPropertyEi+0x1ccc>
  567460:	e3a03001 	mov	r3, #1	; 0x1
  567464:	eafffd95 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567468:	e5902850 	ldr	r2, [r0, #2128]
  56746c:	e30038b8 	movw	r3, #2232	; 0x8b8
  567470:	e3a04601 	mov	r4, #1048576	; 0x100000
  567474:	e3a05000 	mov	r5, #0	; 0x0
  567478:	e18200d3 	ldrd	r0, [r2, r3]
  56747c:	e0002004 	and	r2, r0, r4
  567480:	e0013005 	and	r3, r1, r5
  567484:	e3520601 	cmp	r2, #1048576	; 0x100000
  567488:	0a00053b 	beq	56897c <_ZNK9Character11getPropertyEi+0x2214>
  56748c:	e3a06501 	mov	r6, #4194304	; 0x400000
  567490:	e3a07000 	mov	r7, #0	; 0x0
  567494:	e0004006 	and	r4, r0, r6
  567498:	e3a03000 	mov	r3, #0	; 0x0
  56749c:	e3540501 	cmp	r4, #4194304	; 0x400000
  5674a0:	e0015007 	and	r5, r1, r7
  5674a4:	1afffd85 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5674a8:	e1550003 	cmp	r5, r3
  5674ac:	13a03000 	movne	r3, #0	; 0x0
  5674b0:	03a03001 	moveq	r3, #1	; 0x1
  5674b4:	eafffd81 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5674b8:	e5903850 	ldr	r3, [r0, #2128]
  5674bc:	e3530000 	cmp	r3, #0	; 0x0
  5674c0:	0a00017e 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5674c4:	e5903960 	ldr	r3, [r0, #2400]
  5674c8:	e3530000 	cmp	r3, #0	; 0x0
  5674cc:	0a00017b 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5674d0:	e28d600c 	add	r6, sp, #12	; 0xc
  5674d4:	e1a01003 	mov	r1, r3
  5674d8:	e1a00006 	mov	r0, r6
  5674dc:	e5933000 	ldr	r3, [r3]
  5674e0:	e1a0e00f 	mov	lr, pc
  5674e4:	e593f06c 	ldr	pc, [r3, #108]
  5674e8:	e5953850 	ldr	r3, [r5, #2128]
  5674ec:	e1a0000d 	mov	r0, sp
  5674f0:	e1a0400d 	mov	r4, sp
  5674f4:	e1a01003 	mov	r1, r3
  5674f8:	e5933000 	ldr	r3, [r3]
  5674fc:	e1a0e00f 	mov	lr, pc
  567500:	e593f06c 	ldr	pc, [r3, #108]
  567504:	e1a00006 	mov	r0, r6
  567508:	e1a0100d 	mov	r1, sp
  56750c:	ebfa362f 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  567510:	e5953850 	ldr	r3, [r5, #2128]
  567514:	ed1f7aa3 	flds	s14, [pc, #-652]
  567518:	ed5f7aa3 	flds	s15, [pc, #-652]
  56751c:	e593304c 	ldr	r3, [r3, #76]
  567520:	e5d33020 	ldrb	r3, [r3, #32]
  567524:	e3530000 	cmp	r3, #0	; 0x0
  567528:	1ef07a47 	fcpysne	s15, s14
  56752c:	ee070a10 	fmsr	s14, r0
  567530:	eef47ac7 	fcmpes	s15, s14
  567534:	eef1fa10 	fmstat
  567538:	b3a03000 	movlt	r3, #0	; 0x0
  56753c:	a3a03001 	movge	r3, #1	; 0x1
  567540:	eafffd5e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567544:	e28d60f0 	add	r6, sp, #240	; 0xf0
  567548:	e1a01000 	mov	r1, r0
  56754c:	e5953000 	ldr	r3, [r5]
  567550:	e1a00006 	mov	r0, r6
  567554:	e1a0e00f 	mov	lr, pc
  567558:	e593f06c 	ldr	pc, [r3, #108]
  56755c:	e5953960 	ldr	r3, [r5, #2400]
  567560:	e28d40e4 	add	r4, sp, #228	; 0xe4
  567564:	e1a01003 	mov	r1, r3
  567568:	e1a00004 	mov	r0, r4
  56756c:	e5933000 	ldr	r3, [r3]
  567570:	e1a0e00f 	mov	lr, pc
  567574:	e593f06c 	ldr	pc, [r3, #108]
  567578:	e1a00006 	mov	r0, r6
  56757c:	e1a01004 	mov	r1, r4
  567580:	ebfa3612 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  567584:	ed5f7abd 	flds	s15, [pc, #-756]
  567588:	ee060a90 	fmsr	s13, r0
  56758c:	eef46ae7 	fcmpes	s13, s15
  567590:	eef1fa10 	fmstat
  567594:	83a03000 	movhi	r3, #0	; 0x0
  567598:	93a03001 	movls	r3, #1	; 0x1
  56759c:	eafffd47 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5675a0:	e5903708 	ldr	r3, [r0, #1800]
  5675a4:	e590083c 	ldr	r0, [r0, #2108]
  5675a8:	e3530000 	cmp	r3, #0	; 0x0
  5675ac:	ba00048b 	blt	5687e0 <_ZNK9Character11getPropertyEi+0x2078>
  5675b0:	e59027d0 	ldr	r2, [r0, #2000]
  5675b4:	e1530002 	cmp	r3, r2
  5675b8:	aa000488 	bge	5687e0 <_ZNK9Character11getPropertyEi+0x2078>
  5675bc:	e0833103 	add	r3, r3, r3, lsl #2
  5675c0:	e59027dc 	ldr	r2, [r0, #2012]
  5675c4:	e0823103 	add	r3, r2, r3, lsl #2
  5675c8:	e593300c 	ldr	r3, [r3, #12]
  5675cc:	e3530000 	cmp	r3, #0	; 0x0
  5675d0:	ba000482 	blt	5687e0 <_ZNK9Character11getPropertyEi+0x2078>
  5675d4:	e59027d4 	ldr	r2, [r0, #2004]
  5675d8:	e1530002 	cmp	r3, r2
  5675dc:	aa00047f 	bge	5687e0 <_ZNK9Character11getPropertyEi+0x2078>
  5675e0:	e59027e8 	ldr	r2, [r0, #2024]
  5675e4:	e3a0102c 	mov	r1, #44	; 0x2c
  5675e8:	e0232391 	mla	r3, r1, r3, r2
  5675ec:	e5931014 	ldr	r1, [r3, #20]
  5675f0:	eb02e1fc 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  5675f4:	e2504000 	subs	r4, r0, #0	; 0x0
  5675f8:	0a000002 	beq	567608 <_ZNK9Character11getPropertyEi+0xea0>
  5675fc:	e5d43622 	ldrb	r3, [r4, #1570]
  567600:	e3530000 	cmp	r3, #0	; 0x0
  567604:	1a000384 	bne	56841c <_ZNK9Character11getPropertyEi+0x1cb4>
  567608:	e3a03001 	mov	r3, #1	; 0x1
  56760c:	eafffd2b 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567610:	e5903850 	ldr	r3, [r0, #2128]
  567614:	e3530000 	cmp	r3, #0	; 0x0
  567618:	0a000128 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  56761c:	e28d6054 	add	r6, sp, #84	; 0x54
  567620:	e1a01000 	mov	r1, r0
  567624:	e5953000 	ldr	r3, [r5]
  567628:	e1a00006 	mov	r0, r6
  56762c:	e1a0e00f 	mov	lr, pc
  567630:	e593f06c 	ldr	pc, [r3, #108]
  567634:	e5953850 	ldr	r3, [r5, #2128]
  567638:	e28d4048 	add	r4, sp, #72	; 0x48
  56763c:	e1a01003 	mov	r1, r3
  567640:	e1a00004 	mov	r0, r4
  567644:	e5933000 	ldr	r3, [r3]
  567648:	e1a0e00f 	mov	lr, pc
  56764c:	e593f06c 	ldr	pc, [r3, #108]
  567650:	e1a00006 	mov	r0, r6
  567654:	e1a01004 	mov	r1, r4
  567658:	ebfa35dc 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  56765c:	e5953884 	ldr	r3, [r5, #2180]
  567660:	e3530000 	cmp	r3, #0	; 0x0
  567664:	ee070a90 	fmsr	s15, r0
  567668:	0a000007 	beq	56768c <_ZNK9Character11getPropertyEi+0xf24>
  56766c:	e30038b8 	movw	r3, #2232	; 0x8b8
  567670:	e3a00c01 	mov	r0, #256	; 0x100
  567674:	e3a01000 	mov	r1, #0	; 0x0
  567678:	e18540d3 	ldrd	r4, [r5, r3]
  56767c:	e0042000 	and	r2, r4, r0
  567680:	e0053001 	and	r3, r5, r1
  567684:	e3520c01 	cmp	r2, #256	; 0x100
  567688:	0a000409 	beq	5686b4 <_ZNK9Character11getPropertyEi+0x1f4c>
  56768c:	ed9f7aea 	flds	s14, [pc, #936]
  567690:	eeb47ae7 	fcmpes	s14, s15
  567694:	eef1fa10 	fmstat
  567698:	b3a03000 	movlt	r3, #0	; 0x0
  56769c:	a3a03001 	movge	r3, #1	; 0x1
  5676a0:	eafffd06 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5676a4:	e5902850 	ldr	r2, [r0, #2128]
  5676a8:	e3520000 	cmp	r2, #0	; 0x0
  5676ac:	0a000103 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5676b0:	e592304c 	ldr	r3, [r2, #76]
  5676b4:	e3a04002 	mov	r4, #2	; 0x2
  5676b8:	e3a05000 	mov	r5, #0	; 0x0
  5676bc:	e1c361d8 	ldrd	r6, [r3, #24]
  5676c0:	e0060004 	and	r0, r6, r4
  5676c4:	e0071005 	and	r1, r7, r5
  5676c8:	e1903001 	orrs	r3, r0, r1
  5676cc:	0a0000fb 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5676d0:	e5923884 	ldr	r3, [r2, #2180]
  5676d4:	e3530000 	cmp	r3, #0	; 0x0
  5676d8:	0afffcf8 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5676dc:	e30018b8 	movw	r1, #2232	; 0x8b8
  5676e0:	e3a04c01 	mov	r4, #256	; 0x100
  5676e4:	e3a05000 	mov	r5, #0	; 0x0
  5676e8:	e3a03000 	mov	r3, #0	; 0x0
  5676ec:	e18260d1 	ldrd	r6, [r2, r1]
  5676f0:	e0060004 	and	r0, r6, r4
  5676f4:	e0071005 	and	r1, r7, r5
  5676f8:	e3500c01 	cmp	r0, #256	; 0x100
  5676fc:	1afffcef 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567700:	e1510003 	cmp	r1, r3
  567704:	13a03000 	movne	r3, #0	; 0x0
  567708:	03a03001 	moveq	r3, #1	; 0x1
  56770c:	eafffceb 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567710:	eb000d7b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567714:	e3500000 	cmp	r0, #0	; 0x0
  567718:	13a03001 	movne	r3, #1	; 0x1
  56771c:	05d536de 	ldrbeq	r3, [r5, #1758]
  567720:	eafffce6 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567724:	e5903850 	ldr	r3, [r0, #2128]
  567728:	e3530000 	cmp	r3, #0	; 0x0
  56772c:	0a0000e3 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  567730:	e28d603c 	add	r6, sp, #60	; 0x3c
  567734:	e1a01000 	mov	r1, r0
  567738:	e5953000 	ldr	r3, [r5]
  56773c:	e1a00006 	mov	r0, r6
  567740:	e1a0e00f 	mov	lr, pc
  567744:	e593f06c 	ldr	pc, [r3, #108]
  567748:	e5953850 	ldr	r3, [r5, #2128]
  56774c:	e28d4030 	add	r4, sp, #48	; 0x30
  567750:	e1a01003 	mov	r1, r3
  567754:	e1a00004 	mov	r0, r4
  567758:	e5933000 	ldr	r3, [r3]
  56775c:	e1a0e00f 	mov	lr, pc
  567760:	e593f06c 	ldr	pc, [r3, #108]
  567764:	e1a00006 	mov	r0, r6
  567768:	e1a01004 	mov	r1, r4
  56776c:	ebfa3597 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  567770:	e5953884 	ldr	r3, [r5, #2180]
  567774:	e3530000 	cmp	r3, #0	; 0x0
  567778:	ee070a90 	fmsr	s15, r0
  56777c:	0a000007 	beq	5677a0 <_ZNK9Character11getPropertyEi+0x1038>
  567780:	e30038b8 	movw	r3, #2232	; 0x8b8
  567784:	e3a00c01 	mov	r0, #256	; 0x100
  567788:	e3a01000 	mov	r1, #0	; 0x0
  56778c:	e18540d3 	ldrd	r4, [r5, r3]
  567790:	e0042000 	and	r2, r4, r0
  567794:	e0053001 	and	r3, r5, r1
  567798:	e3520c01 	cmp	r2, #256	; 0x100
  56779c:	0a0003c0 	beq	5686a4 <_ZNK9Character11getPropertyEi+0x1f3c>
  5677a0:	ed9f7aa6 	flds	s14, [pc, #664]
  5677a4:	eeb47ae7 	fcmpes	s14, s15
  5677a8:	eef1fa10 	fmstat
  5677ac:	b3a03000 	movlt	r3, #0	; 0x0
  5677b0:	a3a03001 	movge	r3, #1	; 0x1
  5677b4:	eafffcc1 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5677b8:	e5903850 	ldr	r3, [r0, #2128]
  5677bc:	e3530000 	cmp	r3, #0	; 0x0
  5677c0:	0a0000be 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5677c4:	e28d606c 	add	r6, sp, #108	; 0x6c
  5677c8:	e1a01000 	mov	r1, r0
  5677cc:	e5953000 	ldr	r3, [r5]
  5677d0:	e1a00006 	mov	r0, r6
  5677d4:	e1a0e00f 	mov	lr, pc
  5677d8:	e593f06c 	ldr	pc, [r3, #108]
  5677dc:	e5953850 	ldr	r3, [r5, #2128]
  5677e0:	e28d4060 	add	r4, sp, #96	; 0x60
  5677e4:	e1a01003 	mov	r1, r3
  5677e8:	e1a00004 	mov	r0, r4
  5677ec:	e5933000 	ldr	r3, [r3]
  5677f0:	e1a0e00f 	mov	lr, pc
  5677f4:	e593f06c 	ldr	pc, [r3, #108]
  5677f8:	e1a00006 	mov	r0, r6
  5677fc:	e1a01004 	mov	r1, r4
  567800:	ebfa3572 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  567804:	e5953884 	ldr	r3, [r5, #2180]
  567808:	e3530000 	cmp	r3, #0	; 0x0
  56780c:	ee070a10 	fmsr	s14, r0
  567810:	0a000007 	beq	567834 <_ZNK9Character11getPropertyEi+0x10cc>
  567814:	e30038b8 	movw	r3, #2232	; 0x8b8
  567818:	e3a00c01 	mov	r0, #256	; 0x100
  56781c:	e3a01000 	mov	r1, #0	; 0x0
  567820:	e18560d3 	ldrd	r6, [r5, r3]
  567824:	e0062000 	and	r2, r6, r0
  567828:	e0073001 	and	r3, r7, r1
  56782c:	e3520c01 	cmp	r2, #256	; 0x100
  567830:	0a000463 	beq	5689c4 <_ZNK9Character11getPropertyEi+0x225c>
  567834:	eddf7a82 	flds	s15, [pc, #520]
  567838:	eddf6a82 	flds	s13, [pc, #520]
  56783c:	e5953670 	ldr	r3, [r5, #1648]
  567840:	e3130010 	tst	r3, #16	; 0x10
  567844:	0ef07a66 	fcpyseq	s15, s13
  567848:	eef47ac7 	fcmpes	s15, s14
  56784c:	eef1fa10 	fmstat
  567850:	53a03000 	movpl	r3, #0	; 0x0
  567854:	43a03001 	movmi	r3, #1	; 0x1
  567858:	eafffc98 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56785c:	e5903960 	ldr	r3, [r0, #2400]
  567860:	e3530000 	cmp	r3, #0	; 0x0
  567864:	0a000095 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  567868:	e28d6f42 	add	r6, sp, #264	; 0x108
  56786c:	e1a01000 	mov	r1, r0
  567870:	e5953000 	ldr	r3, [r5]
  567874:	e1a00006 	mov	r0, r6
  567878:	e1a0e00f 	mov	lr, pc
  56787c:	e593f06c 	ldr	pc, [r3, #108]
  567880:	e5953960 	ldr	r3, [r5, #2400]
  567884:	e28d40fc 	add	r4, sp, #252	; 0xfc
  567888:	e1a01003 	mov	r1, r3
  56788c:	e1a00004 	mov	r0, r4
  567890:	e5933000 	ldr	r3, [r3]
  567894:	e1a0e00f 	mov	lr, pc
  567898:	e593f06c 	ldr	pc, [r3, #108]
  56789c:	e1a01004 	mov	r1, r4
  5678a0:	e1a00006 	mov	r0, r6
  5678a4:	ebfa3549 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  5678a8:	e3a01000 	mov	r1, #0	; 0x0
  5678ac:	ee080a90 	fmsr	s17, r0
  5678b0:	e1a00005 	mov	r0, r5
  5678b4:	eb0061e2 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  5678b8:	e3a01000 	mov	r1, #0	; 0x0
  5678bc:	ee080a10 	fmsr	s16, r0
  5678c0:	e1a00005 	mov	r0, r5
  5678c4:	eb0061de 	bl	580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>
  5678c8:	ee070a10 	fmsr	s14, r0
  5678cc:	ee687a07 	fmuls	s15, s16, s14
  5678d0:	eef48ae7 	fcmpes	s17, s15
  5678d4:	eef1fa10 	fmstat
  5678d8:	c5d53900 	ldrbgt	r3, [r5, #2304]
  5678dc:	d3a03000 	movle	r3, #0	; 0x0
  5678e0:	c2233001 	eorgt	r3, r3, #1	; 0x1
  5678e4:	eafffc75 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5678e8:	e5903960 	ldr	r3, [r0, #2400]
  5678ec:	e3530000 	cmp	r3, #0	; 0x0
  5678f0:	0a000072 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5678f4:	e28d6e12 	add	r6, sp, #288	; 0x120
  5678f8:	e1a01000 	mov	r1, r0
  5678fc:	e5953000 	ldr	r3, [r5]
  567900:	e1a00006 	mov	r0, r6
  567904:	e1a0e00f 	mov	lr, pc
  567908:	e593f06c 	ldr	pc, [r3, #108]
  56790c:	e5953960 	ldr	r3, [r5, #2400]
  567910:	e28d4f45 	add	r4, sp, #276	; 0x114
  567914:	e1a01003 	mov	r1, r3
  567918:	e1a00004 	mov	r0, r4
  56791c:	e5933000 	ldr	r3, [r3]
  567920:	e1a0e00f 	mov	lr, pc
  567924:	e593f06c 	ldr	pc, [r3, #108]
  567928:	e1a00006 	mov	r0, r6
  56792c:	e1a01004 	mov	r1, r4
  567930:	ebfa3526 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  567934:	e5953a58 	ldr	r3, [r5, #2648]
  567938:	e3530000 	cmp	r3, #0	; 0x0
  56793c:	ee080a90 	fmsr	s17, r0
  567940:	da000438 	ble	568a28 <_ZNK9Character11getPropertyEi+0x22c0>
  567944:	e0030393 	mul	r3, r3, r3
  567948:	ee073a90 	fmsr	s15, r3
  56794c:	eef87ae7 	fsitos	s15, s15
  567950:	eef48ae7 	fcmpes	s17, s15
  567954:	eef1fa10 	fmstat
  567958:	53a03000 	movpl	r3, #0	; 0x0
  56795c:	43a03001 	movmi	r3, #1	; 0x1
  567960:	eafffc56 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567964:	eb000ce6 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567968:	e3500000 	cmp	r0, #0	; 0x0
  56796c:	13a03001 	movne	r3, #1	; 0x1
  567970:	05d539b5 	ldrbeq	r3, [r5, #2485]
  567974:	02233001 	eoreq	r3, r3, #1	; 0x1
  567978:	eafffc50 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56797c:	e5903000 	ldr	r3, [r0]
  567980:	e1a0e00f 	mov	lr, pc
  567984:	e593f164 	ldr	pc, [r3, #356]
  567988:	e3500000 	cmp	r0, #0	; 0x0
  56798c:	03a03001 	moveq	r3, #1	; 0x1
  567990:	0afffc4a 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567994:	e5953000 	ldr	r3, [r5]
  567998:	e1a00005 	mov	r0, r5
  56799c:	e1a0e00f 	mov	lr, pc
  5679a0:	e593f164 	ldr	pc, [r3, #356]
  5679a4:	ebfb88dc 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5679a8:	e3500001 	cmp	r0, #1	; 0x1
  5679ac:	13a03000 	movne	r3, #0	; 0x0
  5679b0:	03a03001 	moveq	r3, #1	; 0x1
  5679b4:	eafffc41 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5679b8:	e5903000 	ldr	r3, [r0]
  5679bc:	e1a0e00f 	mov	lr, pc
  5679c0:	e593f140 	ldr	pc, [r3, #320]
  5679c4:	e2503000 	subs	r3, r0, #0	; 0x0
  5679c8:	0afffc3c 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5679cc:	e5953000 	ldr	r3, [r5]
  5679d0:	e1a00005 	mov	r0, r5
  5679d4:	e1a0e00f 	mov	lr, pc
  5679d8:	e593f140 	ldr	pc, [r3, #320]
  5679dc:	e59f3068 	ldr	r3, [pc, #104]	; 567a4c <_ZNK9Character11getPropertyEi+0x12e4>
  5679e0:	e7943003 	ldr	r3, [r4, r3]
  5679e4:	e5933010 	ldr	r3, [r3, #16]
  5679e8:	e5902050 	ldr	r2, [r0, #80]
  5679ec:	e1a01302 	lsl	r1, r2, #6
  5679f0:	e0412182 	sub	r2, r1, r2, lsl #3
  5679f4:	e0833002 	add	r3, r3, r2
  5679f8:	e5933010 	ldr	r3, [r3, #16]
  5679fc:	e3530006 	cmp	r3, #6	; 0x6
  567a00:	13a03000 	movne	r3, #0	; 0x0
  567a04:	03a03001 	moveq	r3, #1	; 0x1
  567a08:	eafffc2c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a0c:	e5d0361e 	ldrb	r3, [r0, #1566]
  567a10:	eafffc2a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a14:	e59036f0 	ldr	r3, [r0, #1776]
  567a18:	e2533000 	subs	r3, r3, #0	; 0x0
  567a1c:	13a03001 	movne	r3, #1	; 0x1
  567a20:	eafffc26 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a24:	e5d0361d 	ldrb	r3, [r0, #1565]
  567a28:	eafffc24 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a2c:	e590392c 	ldr	r3, [r0, #2348]
  567a30:	eafffc22 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a34:	e59038c8 	ldr	r3, [r0, #2248]
  567a38:	eafffc20 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a3c:	471c4000 	.word	0x471c4000
  567a40:	46742400 	.word	0x46742400
  567a44:	495bba00 	.word	0x495bba00
  567a48:	47afc800 	.word	0x47afc800
  567a4c:	00003600 	.word	0x00003600
  567a50:	e59038c4 	ldr	r3, [r0, #2244]
  567a54:	eafffc19 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a58:	e5903000 	ldr	r3, [r0]
  567a5c:	e1a0e00f 	mov	lr, pc
  567a60:	e593f164 	ldr	pc, [r3, #356]
  567a64:	e5951700 	ldr	r1, [r5, #1792]
  567a68:	ebfb874a 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  567a6c:	e1a03000 	mov	r3, r0
  567a70:	eafffc12 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567a74:	e5903000 	ldr	r3, [r0]
  567a78:	e1a0e00f 	mov	lr, pc
  567a7c:	e593f164 	ldr	pc, [r3, #356]
  567a80:	e3500000 	cmp	r0, #0	; 0x0
  567a84:	0a00000d 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  567a88:	e5953000 	ldr	r3, [r5]
  567a8c:	e1a00005 	mov	r0, r5
  567a90:	e1a0e00f 	mov	lr, pc
  567a94:	e593f164 	ldr	pc, [r3, #356]
  567a98:	ebfb88eb 	bl	449e4c <_ZNK6Weapon5isGunEv>
  567a9c:	e3500000 	cmp	r0, #0	; 0x0
  567aa0:	1a0003ac 	bne	568958 <_ZNK9Character11getPropertyEi+0x21f0>
  567aa4:	e5953000 	ldr	r3, [r5]
  567aa8:	e1a00005 	mov	r0, r5
  567aac:	e1a0e00f 	mov	lr, pc
  567ab0:	e593f164 	ldr	pc, [r3, #356]
  567ab4:	ebfb88f6 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  567ab8:	e3500000 	cmp	r0, #0	; 0x0
  567abc:	1a000322 	bne	56874c <_ZNK9Character11getPropertyEi+0x1fe4>
  567ac0:	e3a03000 	mov	r3, #0	; 0x0
  567ac4:	eafffbfd 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ac8:	e5d038e3 	ldrb	r3, [r0, #2275]
  567acc:	e3530000 	cmp	r3, #0	; 0x0
  567ad0:	0a00036b 	beq	568884 <_ZNK9Character11getPropertyEi+0x211c>
  567ad4:	e5903000 	ldr	r3, [r0]
  567ad8:	e1a0e00f 	mov	lr, pc
  567adc:	e593f164 	ldr	pc, [r3, #356]
  567ae0:	ebfb888d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  567ae4:	e3500005 	cmp	r0, #5	; 0x5
  567ae8:	13a03000 	movne	r3, #0	; 0x0
  567aec:	1afffbf3 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567af0:	e5953000 	ldr	r3, [r5]
  567af4:	e1a00005 	mov	r0, r5
  567af8:	e1a0e00f 	mov	lr, pc
  567afc:	e593f164 	ldr	pc, [r3, #356]
  567b00:	e5903000 	ldr	r3, [r0]
  567b04:	e1a0e00f 	mov	lr, pc
  567b08:	e593f068 	ldr	pc, [r3, #104]
  567b0c:	e1a03000 	mov	r3, r0
  567b10:	eafffbea 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567b14:	e5903000 	ldr	r3, [r0]
  567b18:	e1a0e00f 	mov	lr, pc
  567b1c:	e593f164 	ldr	pc, [r3, #356]
  567b20:	ebfb88ee 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  567b24:	e3500000 	cmp	r0, #0	; 0x0
  567b28:	13a03000 	movne	r3, #0	; 0x0
  567b2c:	1afffbe3 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567b30:	e1a00005 	mov	r0, r5
  567b34:	eb000c72 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567b38:	e3500000 	cmp	r0, #0	; 0x0
  567b3c:	13a03001 	movne	r3, #1	; 0x1
  567b40:	05d53a54 	ldrbeq	r3, [r5, #2644]
  567b44:	eafffbdd 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567b48:	e5903000 	ldr	r3, [r0]
  567b4c:	e1a0e00f 	mov	lr, pc
  567b50:	e593f164 	ldr	pc, [r3, #356]
  567b54:	e3500000 	cmp	r0, #0	; 0x0
  567b58:	0a00031c 	beq	5687d0 <_ZNK9Character11getPropertyEi+0x2068>
  567b5c:	e5953000 	ldr	r3, [r5]
  567b60:	e1a00005 	mov	r0, r5
  567b64:	e1a0e00f 	mov	lr, pc
  567b68:	e593f164 	ldr	pc, [r3, #356]
  567b6c:	ebfb88db 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  567b70:	e3500000 	cmp	r0, #0	; 0x0
  567b74:	1a000315 	bne	5687d0 <_ZNK9Character11getPropertyEi+0x2068>
  567b78:	e5953000 	ldr	r3, [r5]
  567b7c:	e1a00005 	mov	r0, r5
  567b80:	e1a0e00f 	mov	lr, pc
  567b84:	e593f164 	ldr	pc, [r3, #356]
  567b88:	ebfb88af 	bl	449e4c <_ZNK6Weapon5isGunEv>
  567b8c:	e3500000 	cmp	r0, #0	; 0x0
  567b90:	0a000390 	beq	5689d8 <_ZNK9Character11getPropertyEi+0x2270>
  567b94:	e1a00005 	mov	r0, r5
  567b98:	eb004688 	bl	5795c0 <_ZNK9Character8canBurstEv>
  567b9c:	e1a03000 	mov	r3, r0
  567ba0:	eafffbc6 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ba4:	e5d038f6 	ldrb	r3, [r0, #2294]
  567ba8:	eafffbc4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567bac:	eb000c54 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567bb0:	e3500000 	cmp	r0, #0	; 0x0
  567bb4:	1a000002 	bne	567bc4 <_ZNK9Character11getPropertyEi+0x145c>
  567bb8:	e5d538f4 	ldrb	r3, [r5, #2292]
  567bbc:	e3530000 	cmp	r3, #0	; 0x0
  567bc0:	1a0002dd 	bne	56873c <_ZNK9Character11getPropertyEi+0x1fd4>
  567bc4:	e3a03000 	mov	r3, #0	; 0x0
  567bc8:	eafffbbc 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567bcc:	e5903960 	ldr	r3, [r0, #2400]
  567bd0:	e3530000 	cmp	r3, #0	; 0x0
  567bd4:	0a00000b 	beq	567c08 <_ZNK9Character11getPropertyEi+0x14a0>
  567bd8:	e593204c 	ldr	r2, [r3, #76]
  567bdc:	e3a04002 	mov	r4, #2	; 0x2
  567be0:	e3a05000 	mov	r5, #0	; 0x0
  567be4:	e1c261d8 	ldrd	r6, [r2, #24]
  567be8:	e0060004 	and	r0, r6, r4
  567bec:	e0071005 	and	r1, r7, r5
  567bf0:	e1902001 	orrs	r2, r0, r1
  567bf4:	0a000003 	beq	567c08 <_ZNK9Character11getPropertyEi+0x14a0>
  567bf8:	e5d328fa 	ldrb	r2, [r3, #2298]
  567bfc:	e3520000 	cmp	r2, #0	; 0x0
  567c00:	15d33af0 	ldrbne	r3, [r3, #2800]
  567c04:	1afffbad 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c08:	e3a03000 	mov	r3, #0	; 0x0
  567c0c:	eafffbab 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c10:	e5d03af1 	ldrb	r3, [r0, #2801]
  567c14:	eafffba9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c18:	e5903960 	ldr	r3, [r0, #2400]
  567c1c:	e3530000 	cmp	r3, #0	; 0x0
  567c20:	0afffba6 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c24:	e1a00003 	mov	r0, r3
  567c28:	e5933000 	ldr	r3, [r3]
  567c2c:	e1a0e00f 	mov	lr, pc
  567c30:	e593f098 	ldr	pc, [r3, #152]
  567c34:	e2203001 	eor	r3, r0, #1	; 0x1
  567c38:	e6ef3073 	uxtb	r3, r3
  567c3c:	eafffb9f 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c40:	e30028b8 	movw	r2, #2232	; 0x8b8
  567c44:	e3a04040 	mov	r4, #64	; 0x40
  567c48:	e3a05000 	mov	r5, #0	; 0x0
  567c4c:	e3a03000 	mov	r3, #0	; 0x0
  567c50:	e18060d2 	ldrd	r6, [r0, r2]
  567c54:	e0060004 	and	r0, r6, r4
  567c58:	e0071005 	and	r1, r7, r5
  567c5c:	e3500040 	cmp	r0, #64	; 0x40
  567c60:	1afffb96 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c64:	e1510003 	cmp	r1, r3
  567c68:	13a03000 	movne	r3, #0	; 0x0
  567c6c:	03a03001 	moveq	r3, #1	; 0x1
  567c70:	eafffb92 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c74:	eb00ae73 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567c78:	e3500009 	cmp	r0, #9	; 0x9
  567c7c:	13a03000 	movne	r3, #0	; 0x0
  567c80:	03a03001 	moveq	r3, #1	; 0x1
  567c84:	eafffb8d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c88:	eb00ae6e 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567c8c:	e3500007 	cmp	r0, #7	; 0x7
  567c90:	13a03000 	movne	r3, #0	; 0x0
  567c94:	03a03001 	moveq	r3, #1	; 0x1
  567c98:	eafffb88 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567c9c:	eb00ae69 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567ca0:	e3500004 	cmp	r0, #4	; 0x4
  567ca4:	13a03000 	movne	r3, #0	; 0x0
  567ca8:	03a03001 	moveq	r3, #1	; 0x1
  567cac:	eafffb83 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567cb0:	eb00ae64 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567cb4:	e3500008 	cmp	r0, #8	; 0x8
  567cb8:	13a03000 	movne	r3, #0	; 0x0
  567cbc:	03a03001 	moveq	r3, #1	; 0x1
  567cc0:	eafffb7e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567cc4:	eb00ae5f 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567cc8:	e3500001 	cmp	r0, #1	; 0x1
  567ccc:	01a03000 	moveq	r3, r0
  567cd0:	0afffb7a 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567cd4:	e1a00005 	mov	r0, r5
  567cd8:	eb00ae5a 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567cdc:	e3500002 	cmp	r0, #2	; 0x2
  567ce0:	13a03000 	movne	r3, #0	; 0x0
  567ce4:	03a03001 	moveq	r3, #1	; 0x1
  567ce8:	eafffb74 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567cec:	eb00ae55 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567cf0:	e3500005 	cmp	r0, #5	; 0x5
  567cf4:	03a03001 	moveq	r3, #1	; 0x1
  567cf8:	0afffb70 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567cfc:	e1a00005 	mov	r0, r5
  567d00:	eb00ae50 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  567d04:	e3500006 	cmp	r0, #6	; 0x6
  567d08:	13a03000 	movne	r3, #0	; 0x0
  567d0c:	03a03001 	moveq	r3, #1	; 0x1
  567d10:	eafffb6a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d14:	e30028b8 	movw	r2, #2232	; 0x8b8
  567d18:	e3a04004 	mov	r4, #4	; 0x4
  567d1c:	e3a05000 	mov	r5, #0	; 0x0
  567d20:	e3a03000 	mov	r3, #0	; 0x0
  567d24:	e18060d2 	ldrd	r6, [r0, r2]
  567d28:	e0060004 	and	r0, r6, r4
  567d2c:	e0071005 	and	r1, r7, r5
  567d30:	e3500004 	cmp	r0, #4	; 0x4
  567d34:	1afffb61 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d38:	e1510003 	cmp	r1, r3
  567d3c:	13a03000 	movne	r3, #0	; 0x0
  567d40:	03a03001 	moveq	r3, #1	; 0x1
  567d44:	eafffb5d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d48:	e5903914 	ldr	r3, [r0, #2324]
  567d4c:	e3530000 	cmp	r3, #0	; 0x0
  567d50:	0afffb5a 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d54:	e5903920 	ldr	r3, [r0, #2336]
  567d58:	e3530001 	cmp	r3, #1	; 0x1
  567d5c:	13a03000 	movne	r3, #0	; 0x0
  567d60:	03a03001 	moveq	r3, #1	; 0x1
  567d64:	eafffb55 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d68:	e5903914 	ldr	r3, [r0, #2324]
  567d6c:	e3530000 	cmp	r3, #0	; 0x0
  567d70:	0a00026d 	beq	56872c <_ZNK9Character11getPropertyEi+0x1fc4>
  567d74:	e5d5391e 	ldrb	r3, [r5, #2334]
  567d78:	eafffb50 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567d7c:	eb000be0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567d80:	e3500000 	cmp	r0, #0	; 0x0
  567d84:	0a00027b 	beq	568778 <_ZNK9Character11getPropertyEi+0x2010>
  567d88:	ebf8a3a4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  567d8c:	ebffbade 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  567d90:	e3500000 	cmp	r0, #0	; 0x0
  567d94:	0a000277 	beq	568778 <_ZNK9Character11getPropertyEi+0x2010>
  567d98:	e5953914 	ldr	r3, [r5, #2324]
  567d9c:	e3530000 	cmp	r3, #0	; 0x0
  567da0:	0a000271 	beq	56876c <_ZNK9Character11getPropertyEi+0x2004>
  567da4:	e3a03001 	mov	r3, #1	; 0x1
  567da8:	eafffb44 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567dac:	eb000bd4 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567db0:	e3500000 	cmp	r0, #0	; 0x0
  567db4:	13a03000 	movne	r3, #0	; 0x0
  567db8:	1afffb40 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567dbc:	e30028b8 	movw	r2, #2232	; 0x8b8
  567dc0:	e3a04000 	mov	r4, #0	; 0x0
  567dc4:	e1a03000 	mov	r3, r0
  567dc8:	e18560d2 	ldrd	r6, [r5, r2]
  567dcc:	e3a05008 	mov	r5, #8	; 0x8
  567dd0:	e0060004 	and	r0, r6, r4
  567dd4:	e0071005 	and	r1, r7, r5
  567dd8:	e3500000 	cmp	r0, #0	; 0x0
  567ddc:	1afffb37 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567de0:	e3510008 	cmp	r1, #8	; 0x8
  567de4:	13a03000 	movne	r3, #0	; 0x0
  567de8:	03a03001 	moveq	r3, #1	; 0x1
  567dec:	eafffb33 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567df0:	e5903884 	ldr	r3, [r0, #2180]
  567df4:	e5933518 	ldr	r3, [r3, #1304]
  567df8:	e7e039d3 	ubfx	r3, r3, #19, #1
  567dfc:	eafffb2f 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e00:	e590302c 	ldr	r3, [r0, #44]
  567e04:	e5934094 	ldr	r4, [r3, #148]
  567e08:	e5d4305c 	ldrb	r3, [r4, #92]
  567e0c:	e3530000 	cmp	r3, #0	; 0x0
  567e10:	1a000199 	bne	56847c <_ZNK9Character11getPropertyEi+0x1d14>
  567e14:	e3a03000 	mov	r3, #0	; 0x0
  567e18:	eafffb28 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e1c:	e5902884 	ldr	r2, [r0, #2180]
  567e20:	e5923108 	ldr	r3, [r2, #264]
  567e24:	e3530000 	cmp	r3, #0	; 0x0
  567e28:	0afffb24 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e2c:	e592310c 	ldr	r3, [r2, #268]
  567e30:	e2533000 	subs	r3, r3, #0	; 0x0
  567e34:	13a03001 	movne	r3, #1	; 0x1
  567e38:	eafffb20 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e3c:	eb000bb0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  567e40:	e3500000 	cmp	r0, #0	; 0x0
  567e44:	1a000003 	bne	567e58 <_ZNK9Character11getPropertyEi+0x16f0>
  567e48:	e5953960 	ldr	r3, [r5, #2400]
  567e4c:	e3530000 	cmp	r3, #0	; 0x0
  567e50:	15d536b1 	ldrbne	r3, [r5, #1713]
  567e54:	1afffb19 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e58:	e3a03001 	mov	r3, #1	; 0x1
  567e5c:	eafffb17 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e60:	e5953000 	ldr	r3, [r5]
  567e64:	e1a0e00f 	mov	lr, pc
  567e68:	e593f144 	ldr	pc, [r3, #324]
  567e6c:	e1a03000 	mov	r3, r0
  567e70:	eafffb12 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e74:	e5d03554 	ldrb	r3, [r0, #1364]
  567e78:	eafffb10 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567e7c:	e59035ac 	ldr	r3, [r0, #1452]
  567e80:	e3530000 	cmp	r3, #0	; 0x0
  567e84:	0a000005 	beq	567ea0 <_ZNK9Character11getPropertyEi+0x1738>
  567e88:	e5933020 	ldr	r3, [r3, #32]
  567e8c:	e59330a4 	ldr	r3, [r3, #164]
  567e90:	e593300c 	ldr	r3, [r3, #12]
  567e94:	e3530000 	cmp	r3, #0	; 0x0
  567e98:	02833001 	addeq	r3, r3, #1	; 0x1
  567e9c:	0afffb07 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ea0:	e5d53554 	ldrb	r3, [r5, #1364]
  567ea4:	eafffb05 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ea8:	e5d036b0 	ldrb	r3, [r0, #1712]
  567eac:	eafffb03 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567eb0:	e5d038dd 	ldrb	r3, [r0, #2269]
  567eb4:	eafffb01 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567eb8:	e5d038dc 	ldrb	r3, [r0, #2268]
  567ebc:	eafffaff 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ec0:	e5d03780 	ldrb	r3, [r0, #1920]
  567ec4:	eafffafd 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ec8:	e5903890 	ldr	r3, [r0, #2192]
  567ecc:	e3530007 	cmp	r3, #7	; 0x7
  567ed0:	13a03000 	movne	r3, #0	; 0x0
  567ed4:	03a03001 	moveq	r3, #1	; 0x1
  567ed8:	eafffaf8 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567edc:	e59038c0 	ldr	r3, [r0, #2240]
  567ee0:	e3530001 	cmp	r3, #1	; 0x1
  567ee4:	13a03000 	movne	r3, #0	; 0x0
  567ee8:	03a03001 	moveq	r3, #1	; 0x1
  567eec:	eafffaf3 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567ef0:	e59038c0 	ldr	r3, [r0, #2240]
  567ef4:	e2733001 	rsbs	r3, r3, #1	; 0x1
  567ef8:	33a03000 	movcc	r3, #0	; 0x0
  567efc:	eafffaef 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f00:	e590383c 	ldr	r3, [r0, #2108]
  567f04:	e2533000 	subs	r3, r3, #0	; 0x0
  567f08:	13a03001 	movne	r3, #1	; 0x1
  567f0c:	eafffaeb 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f10:	e5902960 	ldr	r2, [r0, #2400]
  567f14:	e3520000 	cmp	r2, #0	; 0x0
  567f18:	0a000234 	beq	5687f0 <_ZNK9Character11getPropertyEi+0x2088>
  567f1c:	e592304c 	ldr	r3, [r2, #76]
  567f20:	e3a04002 	mov	r4, #2	; 0x2
  567f24:	e3a05000 	mov	r5, #0	; 0x0
  567f28:	e1c361d8 	ldrd	r6, [r3, #24]
  567f2c:	e0060004 	and	r0, r6, r4
  567f30:	e0071005 	and	r1, r7, r5
  567f34:	e1903001 	orrs	r3, r0, r1
  567f38:	0a00022c 	beq	5687f0 <_ZNK9Character11getPropertyEi+0x2088>
  567f3c:	e5923884 	ldr	r3, [r2, #2180]
  567f40:	e3530000 	cmp	r3, #0	; 0x0
  567f44:	0a000229 	beq	5687f0 <_ZNK9Character11getPropertyEi+0x2088>
  567f48:	e30018b8 	movw	r1, #2232	; 0x8b8
  567f4c:	e3a04c01 	mov	r4, #256	; 0x100
  567f50:	e3a05000 	mov	r5, #0	; 0x0
  567f54:	e3a03000 	mov	r3, #0	; 0x0
  567f58:	e18260d1 	ldrd	r6, [r2, r1]
  567f5c:	e0060004 	and	r0, r6, r4
  567f60:	e0071005 	and	r1, r7, r5
  567f64:	e3500c01 	cmp	r0, #256	; 0x100
  567f68:	1afffad4 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f6c:	e1510003 	cmp	r1, r3
  567f70:	13a03000 	movne	r3, #0	; 0x0
  567f74:	03a03001 	moveq	r3, #1	; 0x1
  567f78:	eafffad0 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f7c:	e5d03620 	ldrb	r3, [r0, #1568]
  567f80:	eaffface 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f84:	e5903778 	ldr	r3, [r0, #1912]
  567f88:	e3530001 	cmp	r3, #1	; 0x1
  567f8c:	0a00019d 	beq	568608 <_ZNK9Character11getPropertyEi+0x1ea0>
  567f90:	e3a03000 	mov	r3, #0	; 0x0
  567f94:	eafffac9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567f98:	e5904778 	ldr	r4, [r0, #1912]
  567f9c:	e3540001 	cmp	r4, #1	; 0x1
  567fa0:	0a0001a9 	beq	56864c <_ZNK9Character11getPropertyEi+0x1ee4>
  567fa4:	e3a03000 	mov	r3, #0	; 0x0
  567fa8:	eafffac4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  567fac:	e5d0361f 	ldrb	r3, [r0, #1567]
  567fb0:	e590483c 	ldr	r4, [r0, #2108]
  567fb4:	e3530000 	cmp	r3, #0	; 0x0
  567fb8:	0a000216 	beq	568818 <_ZNK9Character11getPropertyEi+0x20b0>
  567fbc:	e1a01004 	mov	r1, r4
  567fc0:	eb00ad6f 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  567fc4:	e3500000 	cmp	r0, #0	; 0x0
  567fc8:	1a0002d7 	bne	568b2c <_ZNK9Character11getPropertyEi+0x23c4>
  567fcc:	e5953708 	ldr	r3, [r5, #1800]
  567fd0:	e3530000 	cmp	r3, #0	; 0x0
  567fd4:	ba000276 	blt	5689b4 <_ZNK9Character11getPropertyEi+0x224c>
  567fd8:	e59427d0 	ldr	r2, [r4, #2000]
  567fdc:	e1530002 	cmp	r3, r2
  567fe0:	aa000273 	bge	5689b4 <_ZNK9Character11getPropertyEi+0x224c>
  567fe4:	e0833103 	add	r3, r3, r3, lsl #2
  567fe8:	e59427dc 	ldr	r2, [r4, #2012]
  567fec:	e0823103 	add	r3, r2, r3, lsl #2
  567ff0:	e5931008 	ldr	r1, [r3, #8]
  567ff4:	e1a00004 	mov	r0, r4
  567ff8:	eb02f29a 	bl	624a68 <_ZNK7Vehicle13isDoorOpeningEi>
  567ffc:	e1a03000 	mov	r3, r0
  568000:	eafffaae 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568004:	e590683c 	ldr	r6, [r0, #2108]
  568008:	e1a01006 	mov	r1, r6
  56800c:	eb00ad5c 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  568010:	e3500000 	cmp	r0, #0	; 0x0
  568014:	0a000015 	beq	568070 <_ZNK9Character11getPropertyEi+0x1908>
  568018:	e59637d0 	ldr	r3, [r6, #2000]
  56801c:	e3530000 	cmp	r3, #0	; 0x0
  568020:	da000012 	ble	568070 <_ZNK9Character11getPropertyEi+0x1908>
  568024:	e59637dc 	ldr	r3, [r6, #2012]
  568028:	e5933000 	ldr	r3, [r3]
  56802c:	e3530000 	cmp	r3, #0	; 0x0
  568030:	0a00000e 	beq	568070 <_ZNK9Character11getPropertyEi+0x1908>
  568034:	ebf8a126 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  568038:	e59637d0 	ldr	r3, [r6, #2000]
  56803c:	e59518d0 	ldr	r1, [r5, #2256]
  568040:	e3530000 	cmp	r3, #0	; 0x0
  568044:	d3a03000 	movle	r3, #0	; 0x0
  568048:	c59637dc 	ldrgt	r3, [r6, #2012]
  56804c:	c5933000 	ldrgt	r3, [r3]
  568050:	e59328d0 	ldr	r2, [r3, #2256]
  568054:	ebfc8844 	bl	48a16c <_ZN15FactionsManager9isHostileEii>
  568058:	e3500000 	cmp	r0, #0	; 0x0
  56805c:	0a0002bc 	beq	568b54 <_ZNK9Character11getPropertyEi+0x23ec>
  568060:	e5d637d8 	ldrb	r3, [r6, #2008]
  568064:	e3530000 	cmp	r3, #0	; 0x0
  568068:	15d637d9 	ldrbne	r3, [r6, #2009]
  56806c:	1afffa93 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568070:	e3a03000 	mov	r3, #0	; 0x0
  568074:	eafffa91 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568078:	e5903778 	ldr	r3, [r0, #1912]
  56807c:	e3530009 	cmp	r3, #9	; 0x9
  568080:	13a03000 	movne	r3, #0	; 0x0
  568084:	03a03001 	moveq	r3, #1	; 0x1
  568088:	eafffa8c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56808c:	e5903778 	ldr	r3, [r0, #1912]
  568090:	e3530008 	cmp	r3, #8	; 0x8
  568094:	13a03000 	movne	r3, #0	; 0x0
  568098:	03a03001 	moveq	r3, #1	; 0x1
  56809c:	eafffa87 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5680a0:	e5953000 	ldr	r3, [r5]
  5680a4:	e1a0e00f 	mov	lr, pc
  5680a8:	e593f098 	ldr	pc, [r3, #152]
  5680ac:	e1a03000 	mov	r3, r0
  5680b0:	eafffa82 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5680b4:	e5d03901 	ldrb	r3, [r0, #2305]
  5680b8:	e3530000 	cmp	r3, #0	; 0x0
  5680bc:	13a03001 	movne	r3, #1	; 0x1
  5680c0:	05d03902 	ldrbeq	r3, [r0, #2306]
  5680c4:	eafffa7d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5680c8:	e5d0361f 	ldrb	r3, [r0, #1567]
  5680cc:	eafffa7b 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5680d0:	e590483c 	ldr	r4, [r0, #2108]
  5680d4:	e3540000 	cmp	r4, #0	; 0x0
  5680d8:	0afffe78 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5680dc:	e1a01004 	mov	r1, r4
  5680e0:	eb00ad27 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  5680e4:	e3500000 	cmp	r0, #0	; 0x0
  5680e8:	0afffe74 	beq	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  5680ec:	e28d7024 	add	r7, sp, #36	; 0x24
  5680f0:	e5953000 	ldr	r3, [r5]
  5680f4:	e1a01005 	mov	r1, r5
  5680f8:	e1a00007 	mov	r0, r7
  5680fc:	e28d6018 	add	r6, sp, #24	; 0x18
  568100:	e1a0e00f 	mov	lr, pc
  568104:	e593f06c 	ldr	pc, [r3, #108]
  568108:	e1a01004 	mov	r1, r4
  56810c:	e5952704 	ldr	r2, [r5, #1796]
  568110:	e1a00006 	mov	r0, r6
  568114:	e2844e7f 	add	r4, r4, #2032	; 0x7f0
  568118:	eb030ab4 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  56811c:	e1a00005 	mov	r0, r5
  568120:	eb0005d7 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  568124:	e1a01006 	mov	r1, r6
  568128:	e2844004 	add	r4, r4, #4	; 0x4
  56812c:	e3500000 	cmp	r0, #0	; 0x0
  568130:	e1a00007 	mov	r0, r7
  568134:	1ddf7aca 	fldsne	s15, [pc, #808]
  568138:	1dcd7a08 	fstsne	s15, [sp, #32]
  56813c:	1dcd7a0b 	fstsne	s15, [sp, #44]
  568140:	ebfa3322 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  568144:	edd47a00 	flds	s15, [r4]
  568148:	ee677aa7 	fmuls	s15, s15, s15
  56814c:	ee060a90 	fmsr	s13, r0
  568150:	eef46ae7 	fcmpes	s13, s15
  568154:	eef1fa10 	fmstat
  568158:	83a03000 	movhi	r3, #0	; 0x0
  56815c:	93a03001 	movls	r3, #1	; 0x1
  568160:	eafffa56 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568164:	e5d038fa 	ldrb	r3, [r0, #2298]
  568168:	e3530000 	cmp	r3, #0	; 0x0
  56816c:	0a000002 	beq	56817c <_ZNK9Character11getPropertyEi+0x1a14>
  568170:	e5d03af0 	ldrb	r3, [r0, #2800]
  568174:	e3530000 	cmp	r3, #0	; 0x0
  568178:	1a000144 	bne	568690 <_ZNK9Character11getPropertyEi+0x1f28>
  56817c:	e5d53af2 	ldrb	r3, [r5, #2802]
  568180:	e3530000 	cmp	r3, #0	; 0x0
  568184:	1a000141 	bne	568690 <_ZNK9Character11getPropertyEi+0x1f28>
  568188:	e1a00005 	mov	r0, r5
  56818c:	eb000adc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  568190:	e2503000 	subs	r3, r0, #0	; 0x0
  568194:	159f32d0 	ldrne	r3, [pc, #720]	; 56846c <_ZNK9Character11getPropertyEi+0x1d04>
  568198:	17943003 	ldrne	r3, [r4, r3]
  56819c:	15d33000 	ldrbne	r3, [r3]
  5681a0:	eafffa46 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681a4:	e5d03a70 	ldrb	r3, [r0, #2672]
  5681a8:	eafffa44 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681ac:	e5903764 	ldr	r3, [r0, #1892]
  5681b0:	eafffa42 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681b4:	e5d03769 	ldrb	r3, [r0, #1897]
  5681b8:	eafffa40 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681bc:	e5903670 	ldr	r3, [r0, #1648]
  5681c0:	e7e03153 	ubfx	r3, r3, #2, #1
  5681c4:	eafffa3d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681c8:	e5903670 	ldr	r3, [r0, #1648]
  5681cc:	e7e030d3 	ubfx	r3, r3, #1, #1
  5681d0:	eafffa3a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681d4:	e5903670 	ldr	r3, [r0, #1648]
  5681d8:	e7e03453 	ubfx	r3, r3, #8, #1
  5681dc:	eafffa37 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681e0:	e5903778 	ldr	r3, [r0, #1912]
  5681e4:	e3530002 	cmp	r3, #2	; 0x2
  5681e8:	13a03000 	movne	r3, #0	; 0x0
  5681ec:	03a03001 	moveq	r3, #1	; 0x1
  5681f0:	eafffa32 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5681f4:	e5903778 	ldr	r3, [r0, #1912]
  5681f8:	e3530006 	cmp	r3, #6	; 0x6
  5681fc:	13a03000 	movne	r3, #0	; 0x0
  568200:	03a03001 	moveq	r3, #1	; 0x1
  568204:	eafffa2d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568208:	e5903778 	ldr	r3, [r0, #1912]
  56820c:	e2533000 	subs	r3, r3, #0	; 0x0
  568210:	13a03001 	movne	r3, #1	; 0x1
  568214:	eafffa29 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568218:	eb00af19 	bl	593e84 <_ZNK9Character25hasTargetLastKnowPositionEv>
  56821c:	e3500000 	cmp	r0, #0	; 0x0
  568220:	0afffb84 	beq	567038 <_ZNK9Character11getPropertyEi+0x8d0>
  568224:	e28d6f69 	add	r6, sp, #420	; 0x1a4
  568228:	e5953000 	ldr	r3, [r5]
  56822c:	e1a01005 	mov	r1, r5
  568230:	e1a00006 	mov	r0, r6
  568234:	e28d4f66 	add	r4, sp, #408	; 0x198
  568238:	e1a0e00f 	mov	lr, pc
  56823c:	e593f06c 	ldr	pc, [r3, #108]
  568240:	e1a01005 	mov	r1, r5
  568244:	e1a00004 	mov	r0, r4
  568248:	eb00aedd 	bl	593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>
  56824c:	e1a00006 	mov	r0, r6
  568250:	e1a01004 	mov	r1, r4
  568254:	ebfa32dd 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  568258:	eddf7a82 	flds	s15, [pc, #520]
  56825c:	ee060a90 	fmsr	s13, r0
  568260:	eef46ae7 	fcmpes	s13, s15
  568264:	eef1fa10 	fmstat
  568268:	53a03000 	movpl	r3, #0	; 0x0
  56826c:	43a03001 	movmi	r3, #1	; 0x1
  568270:	eafffa12 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568274:	e5902960 	ldr	r2, [r0, #2400]
  568278:	e3520000 	cmp	r2, #0	; 0x0
  56827c:	0a000159 	beq	5687e8 <_ZNK9Character11getPropertyEi+0x2080>
  568280:	e592304c 	ldr	r3, [r2, #76]
  568284:	e3a04002 	mov	r4, #2	; 0x2
  568288:	e3a05000 	mov	r5, #0	; 0x0
  56828c:	e1c361d8 	ldrd	r6, [r3, #24]
  568290:	e0060004 	and	r0, r6, r4
  568294:	e0071005 	and	r1, r7, r5
  568298:	e1903001 	orrs	r3, r0, r1
  56829c:	0a000151 	beq	5687e8 <_ZNK9Character11getPropertyEi+0x2080>
  5682a0:	e5923884 	ldr	r3, [r2, #2180]
  5682a4:	e3530000 	cmp	r3, #0	; 0x0
  5682a8:	0a00014e 	beq	5687e8 <_ZNK9Character11getPropertyEi+0x2080>
  5682ac:	e30018b8 	movw	r1, #2232	; 0x8b8
  5682b0:	e3a04c01 	mov	r4, #256	; 0x100
  5682b4:	e3a05000 	mov	r5, #0	; 0x0
  5682b8:	e3a03000 	mov	r3, #0	; 0x0
  5682bc:	e18260d1 	ldrd	r6, [r2, r1]
  5682c0:	e0060004 	and	r0, r6, r4
  5682c4:	e0071005 	and	r1, r7, r5
  5682c8:	e3500c01 	cmp	r0, #256	; 0x100
  5682cc:	1afff9fb 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5682d0:	e1510003 	cmp	r1, r3
  5682d4:	13a03000 	movne	r3, #0	; 0x0
  5682d8:	03a03001 	moveq	r3, #1	; 0x1
  5682dc:	eafff9f7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5682e0:	e5903960 	ldr	r3, [r0, #2400]
  5682e4:	e3530000 	cmp	r3, #0	; 0x0
  5682e8:	0a000008 	beq	568310 <_ZNK9Character11getPropertyEi+0x1ba8>
  5682ec:	e593204c 	ldr	r2, [r3, #76]
  5682f0:	e3a04002 	mov	r4, #2	; 0x2
  5682f4:	e3a05000 	mov	r5, #0	; 0x0
  5682f8:	e1c261d8 	ldrd	r6, [r2, #24]
  5682fc:	e0060004 	and	r0, r6, r4
  568300:	e0071005 	and	r1, r7, r5
  568304:	e1902001 	orrs	r2, r0, r1
  568308:	15d33af1 	ldrbne	r3, [r3, #2801]
  56830c:	1afff9eb 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568310:	e3a03000 	mov	r3, #0	; 0x0
  568314:	eafff9e9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568318:	e5903a4c 	ldr	r3, [r0, #2636]
  56831c:	e3530000 	cmp	r3, #0	; 0x0
  568320:	1a000003 	bne	568334 <_ZNK9Character11getPropertyEi+0x1bcc>
  568324:	e5903a50 	ldr	r3, [r0, #2640]
  568328:	e3530000 	cmp	r3, #0	; 0x0
  56832c:	03a03001 	moveq	r3, #1	; 0x1
  568330:	0afff9e2 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568334:	ebf88a11 	bl	38ab80 <_ZN11Application7getTimeEv>
  568338:	e5953a48 	ldr	r3, [r5, #2632]
  56833c:	e1500003 	cmp	r0, r3
  568340:	33a03000 	movcc	r3, #0	; 0x0
  568344:	23a03001 	movcs	r3, #1	; 0x1
  568348:	eafff9dc 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56834c:	e5d0361f 	ldrb	r3, [r0, #1567]
  568350:	e590483c 	ldr	r4, [r0, #2108]
  568354:	e3530000 	cmp	r3, #0	; 0x0
  568358:	0a000137 	beq	56883c <_ZNK9Character11getPropertyEi+0x20d4>
  56835c:	e1a01004 	mov	r1, r4
  568360:	eb00ac87 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  568364:	e3500000 	cmp	r0, #0	; 0x0
  568368:	1a0001f4 	bne	568b40 <_ZNK9Character11getPropertyEi+0x23d8>
  56836c:	e5953708 	ldr	r3, [r5, #1800]
  568370:	e3530000 	cmp	r3, #0	; 0x0
  568374:	ba000190 	blt	5689bc <_ZNK9Character11getPropertyEi+0x2254>
  568378:	e59427d0 	ldr	r2, [r4, #2000]
  56837c:	e1530002 	cmp	r3, r2
  568380:	aa00018d 	bge	5689bc <_ZNK9Character11getPropertyEi+0x2254>
  568384:	e0833103 	add	r3, r3, r3, lsl #2
  568388:	e59427dc 	ldr	r2, [r4, #2012]
  56838c:	e0823103 	add	r3, r2, r3, lsl #2
  568390:	e5931008 	ldr	r1, [r3, #8]
  568394:	e1a00004 	mov	r0, r4
  568398:	eb02f19b 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  56839c:	e1a03000 	mov	r3, r0
  5683a0:	eafff9c6 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5683a4:	e5d0361f 	ldrb	r3, [r0, #1567]
  5683a8:	e590483c 	ldr	r4, [r0, #2108]
  5683ac:	e3530000 	cmp	r3, #0	; 0x0
  5683b0:	0a00012a 	beq	568860 <_ZNK9Character11getPropertyEi+0x20f8>
  5683b4:	e1a01004 	mov	r1, r4
  5683b8:	eb00ac71 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  5683bc:	e3500000 	cmp	r0, #0	; 0x0
  5683c0:	1a0001d4 	bne	568b18 <_ZNK9Character11getPropertyEi+0x23b0>
  5683c4:	e5953708 	ldr	r3, [r5, #1800]
  5683c8:	e3530000 	cmp	r3, #0	; 0x0
  5683cc:	ba000176 	blt	5689ac <_ZNK9Character11getPropertyEi+0x2244>
  5683d0:	e59427d0 	ldr	r2, [r4, #2000]
  5683d4:	e1530002 	cmp	r3, r2
  5683d8:	aa000173 	bge	5689ac <_ZNK9Character11getPropertyEi+0x2244>
  5683dc:	e0833103 	add	r3, r3, r3, lsl #2
  5683e0:	e59427dc 	ldr	r2, [r4, #2012]
  5683e4:	e0823103 	add	r3, r2, r3, lsl #2
  5683e8:	e5931008 	ldr	r1, [r3, #8]
  5683ec:	e1a00004 	mov	r0, r4
  5683f0:	eb02f172 	bl	6249c0 <_ZNK7Vehicle12isDoorClosedEi>
  5683f4:	e1a03000 	mov	r3, r0
  5683f8:	eafff9b0 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5683fc:	e5d038f8 	ldrb	r3, [r0, #2296]
  568400:	eafff9ae 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568404:	e5d038f7 	ldrb	r3, [r0, #2295]
  568408:	eafff9ac 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56840c:	e3530000 	cmp	r3, #0	; 0x0
  568410:	1afff997 	bne	566a74 <_ZNK9Character11getPropertyEi+0x30c>
  568414:	e3a03000 	mov	r3, #0	; 0x0
  568418:	eafff9a8 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56841c:	ebf8a02c 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  568420:	e59518d0 	ldr	r1, [r5, #2256]
  568424:	e59428d0 	ldr	r2, [r4, #2256]
  568428:	ebfc873c 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  56842c:	e1a03000 	mov	r3, r0
  568430:	eafff9a2 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568434:	ebf8a026 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  568438:	e59518d0 	ldr	r1, [r5, #2256]
  56843c:	e59428d0 	ldr	r2, [r4, #2256]
  568440:	ebfc8736 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  568444:	e1a03000 	mov	r3, r0
  568448:	eafff99c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56844c:	e3530000 	cmp	r3, #0	; 0x0
  568450:	1afff9b3 	bne	566b24 <_ZNK9Character11getPropertyEi+0x3bc>
  568454:	e5953850 	ldr	r3, [r5, #2128]
  568458:	e2533000 	subs	r3, r3, #0	; 0x0
  56845c:	13a03001 	movne	r3, #1	; 0x1
  568460:	eafff996 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568464:	00000000 	.word	0x00000000
  568468:	461c4000 	.word	0x461c4000
  56846c:	00004190 	.word	0x00004190
  568470:	453b8000 	.word	0x453b8000
  568474:	49742400 	.word	0x49742400
  568478:	4b095440 	.word	0x4b095440
  56847c:	e28d6f63 	add	r6, sp, #396	; 0x18c
  568480:	e1a01000 	mov	r1, r0
  568484:	e5953000 	ldr	r3, [r5]
  568488:	e1a00006 	mov	r0, r6
  56848c:	e1a0e00f 	mov	lr, pc
  568490:	e593f06c 	ldr	pc, [r3, #108]
  568494:	e2841060 	add	r1, r4, #96	; 0x60
  568498:	e1a02006 	mov	r2, r6
  56849c:	e28d0d06 	add	r0, sp, #384	; 0x180
  5684a0:	ebfa30f2 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5684a4:	eddd7a61 	flds	s15, [sp, #388]
  5684a8:	ee677aa7 	fmuls	s15, s15, s15
  5684ac:	eddd6a60 	flds	s13, [sp, #384]
  5684b0:	ed9d7a62 	flds	s14, [sp, #392]
  5684b4:	e5953884 	ldr	r3, [r5, #2180]
  5684b8:	ed936aca 	flds	s12, [r3, #808]
  5684bc:	ee467aa6 	fmacs	s15, s13, s13
  5684c0:	ee477a07 	fmacs	s15, s14, s14
  5684c4:	eef17ae7 	fsqrts	s15, s15
  5684c8:	eebe7a00 	fconsts	s14, #224
  5684cc:	ee467a07 	fmacs	s15, s12, s14
  5684d0:	ed1f7a1a 	flds	s14, [pc, #-104]
  5684d4:	eef47ac7 	fcmpes	s15, s14
  5684d8:	eef1fa10 	fmstat
  5684dc:	5afffe4c 	bpl	567e14 <_ZNK9Character11getPropertyEi+0x16ac>
  5684e0:	e1a01003 	mov	r1, r3
  5684e4:	e28d0f5d 	add	r0, sp, #372	; 0x174
  5684e8:	e5933000 	ldr	r3, [r3]
  5684ec:	e28d4f5a 	add	r4, sp, #360	; 0x168
  5684f0:	e1a0e00f 	mov	lr, pc
  5684f4:	e593f078 	ldr	pc, [r3, #120]
  5684f8:	e595202c 	ldr	r2, [r5, #44]
  5684fc:	e1a00004 	mov	r0, r4
  568500:	e1a01005 	mov	r1, r5
  568504:	e5953000 	ldr	r3, [r5]
  568508:	e5926094 	ldr	r6, [r2, #148]
  56850c:	e1a0e00f 	mov	lr, pc
  568510:	e593f06c 	ldr	pc, [r3, #108]
  568514:	e1a02004 	mov	r2, r4
  568518:	e28d0f57 	add	r0, sp, #348	; 0x15c
  56851c:	e2866060 	add	r6, r6, #96	; 0x60
  568520:	e1a01006 	mov	r1, r6
  568524:	ebfa30d1 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  568528:	ed9d7a5e 	flds	s14, [sp, #376]
  56852c:	eddd7a58 	flds	s15, [sp, #352]
  568530:	ee677a27 	fmuls	s15, s14, s15
  568534:	eddd6a5d 	flds	s13, [sp, #372]
  568538:	ed9d7a57 	flds	s14, [sp, #348]
  56853c:	ee467a87 	fmacs	s15, s13, s14
  568540:	ed9d7a59 	flds	s14, [sp, #356]
  568544:	eddd6a5f 	flds	s13, [sp, #380]
  568548:	ee467a87 	fmacs	s15, s13, s14
  56854c:	eef57ac0 	fcmpezs	s15
  568550:	eef1fa10 	fmstat
  568554:	dafffe2e 	ble	567e14 <_ZNK9Character11getPropertyEi+0x16ac>
  568558:	e28d4e15 	add	r4, sp, #336	; 0x150
  56855c:	e5953000 	ldr	r3, [r5]
  568560:	e1a01005 	mov	r1, r5
  568564:	e1a00004 	mov	r0, r4
  568568:	e1a0e00f 	mov	lr, pc
  56856c:	e593f06c 	ldr	pc, [r3, #108]
  568570:	e2851e85 	add	r1, r5, #2128	; 0x850
  568574:	e1a02004 	mov	r2, r4
  568578:	e281100c 	add	r1, r1, #12	; 0xc
  56857c:	e28d0f51 	add	r0, sp, #324	; 0x144
  568580:	e28d4f4e 	add	r4, sp, #312	; 0x138
  568584:	ebfa30b9 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  568588:	e595202c 	ldr	r2, [r5, #44]
  56858c:	e5953000 	ldr	r3, [r5]
  568590:	e1a01005 	mov	r1, r5
  568594:	e1a00004 	mov	r0, r4
  568598:	e5925094 	ldr	r5, [r2, #148]
  56859c:	e1a0e00f 	mov	lr, pc
  5685a0:	e593f06c 	ldr	pc, [r3, #108]
  5685a4:	e1a02004 	mov	r2, r4
  5685a8:	e28d0f4b 	add	r0, sp, #300	; 0x12c
  5685ac:	e2855060 	add	r5, r5, #96	; 0x60
  5685b0:	e1a01005 	mov	r1, r5
  5685b4:	ebfa30ad 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5685b8:	ed9d7a52 	flds	s14, [sp, #328]
  5685bc:	eddd7a4c 	flds	s15, [sp, #304]
  5685c0:	ee677a27 	fmuls	s15, s14, s15
  5685c4:	eddd6a51 	flds	s13, [sp, #324]
  5685c8:	ed9d7a4b 	flds	s14, [sp, #300]
  5685cc:	ee467a87 	fmacs	s15, s13, s14
  5685d0:	ed9d7a4d 	flds	s14, [sp, #308]
  5685d4:	eddd6a53 	flds	s13, [sp, #332]
  5685d8:	ee467a87 	fmacs	s15, s13, s14
  5685dc:	eef57ac0 	fcmpezs	s15
  5685e0:	eef1fa10 	fmstat
  5685e4:	d3a03000 	movle	r3, #0	; 0x0
  5685e8:	c3a03001 	movgt	r3, #1	; 0x1
  5685ec:	eafff933 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5685f0:	e3530000 	cmp	r3, #0	; 0x0
  5685f4:	1afffb30 	bne	5672bc <_ZNK9Character11getPropertyEi+0xb54>
  5685f8:	e5953708 	ldr	r3, [r5, #1800]
  5685fc:	e2733001 	rsbs	r3, r3, #1	; 0x1
  568600:	33a03000 	movcc	r3, #0	; 0x0
  568604:	eafff92d 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568608:	e5d0297e 	ldrb	r2, [r0, #2430]
  56860c:	e3520000 	cmp	r2, #0	; 0x0
  568610:	1afff92a 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568614:	eb0009ba 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  568618:	e2503000 	subs	r3, r0, #0	; 0x0
  56861c:	1afffe5b 	bne	567f90 <_ZNK9Character11getPropertyEi+0x1828>
  568620:	e30028b8 	movw	r2, #2232	; 0x8b8
  568624:	e3a04601 	mov	r4, #1048576	; 0x100000
  568628:	e18560d2 	ldrd	r6, [r5, r2]
  56862c:	e3a05000 	mov	r5, #0	; 0x0
  568630:	e0060004 	and	r0, r6, r4
  568634:	e0071005 	and	r1, r7, r5
  568638:	e3500601 	cmp	r0, #1048576	; 0x100000
  56863c:	1afff91f 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568640:	e2713001 	rsbs	r3, r1, #1	; 0x1
  568644:	33a03000 	movcc	r3, #0	; 0x0
  568648:	eafff91c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56864c:	e5d0397e 	ldrb	r3, [r0, #2430]
  568650:	e3530000 	cmp	r3, #0	; 0x0
  568654:	1afffe52 	bne	567fa4 <_ZNK9Character11getPropertyEi+0x183c>
  568658:	eb0009a9 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56865c:	e2503000 	subs	r3, r0, #0	; 0x0
  568660:	11a03004 	movne	r3, r4
  568664:	1afff915 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568668:	e30028b8 	movw	r2, #2232	; 0x8b8
  56866c:	e3a04601 	mov	r4, #1048576	; 0x100000
  568670:	e18560d2 	ldrd	r6, [r5, r2]
  568674:	e3a05000 	mov	r5, #0	; 0x0
  568678:	e0060004 	and	r0, r6, r4
  56867c:	e0071005 	and	r1, r7, r5
  568680:	e3500601 	cmp	r0, #1048576	; 0x100000
  568684:	0a00004e 	beq	5687c4 <_ZNK9Character11getPropertyEi+0x205c>
  568688:	e3a03001 	mov	r3, #1	; 0x1
  56868c:	eafff90b 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568690:	e3a03001 	mov	r3, #1	; 0x1
  568694:	eafff909 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568698:	eb000479 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56869c:	e1a03000 	mov	r3, r0
  5686a0:	eafff906 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5686a4:	e3530000 	cmp	r3, #0	; 0x0
  5686a8:	1afffc3c 	bne	5677a0 <_ZNK9Character11getPropertyEi+0x1038>
  5686ac:	ed1f7a90 	flds	s14, [pc, #-576]
  5686b0:	eafffc3b 	b	5677a4 <_ZNK9Character11getPropertyEi+0x103c>
  5686b4:	e3530000 	cmp	r3, #0	; 0x0
  5686b8:	1afffbf3 	bne	56768c <_ZNK9Character11getPropertyEi+0xf24>
  5686bc:	ed1f7a93 	flds	s14, [pc, #-588]
  5686c0:	eafffbf2 	b	567690 <_ZNK9Character11getPropertyEi+0xf28>
  5686c4:	e1a00003 	mov	r0, r3
  5686c8:	e5933000 	ldr	r3, [r3]
  5686cc:	e1a0e00f 	mov	lr, pc
  5686d0:	e593f140 	ldr	pc, [r3, #320]
  5686d4:	e3500000 	cmp	r0, #0	; 0x0
  5686d8:	0afff992 	beq	566d28 <_ZNK9Character11getPropertyEi+0x5c0>
  5686dc:	e5953960 	ldr	r3, [r5, #2400]
  5686e0:	e1a00003 	mov	r0, r3
  5686e4:	e5933000 	ldr	r3, [r3]
  5686e8:	e1a0e00f 	mov	lr, pc
  5686ec:	e593f140 	ldr	pc, [r3, #320]
  5686f0:	e5900050 	ldr	r0, [r0, #80]
  5686f4:	eb01c8c2 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  5686f8:	e2203001 	eor	r3, r0, #1	; 0x1
  5686fc:	e6ef3073 	uxtb	r3, r3
  568700:	eafff8ee 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568704:	e3510000 	cmp	r1, #0	; 0x0
  568708:	1afffa4a 	bne	567038 <_ZNK9Character11getPropertyEi+0x8d0>
  56870c:	e1a00003 	mov	r0, r3
  568710:	e5933000 	ldr	r3, [r3]
  568714:	e1a0e00f 	mov	lr, pc
  568718:	e593f140 	ldr	pc, [r3, #320]
  56871c:	e5900050 	ldr	r0, [r0, #80]
  568720:	eb01c8b7 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  568724:	e1a03000 	mov	r3, r0
  568728:	eafff8e4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56872c:	e5903918 	ldr	r3, [r0, #2328]
  568730:	e3530000 	cmp	r3, #0	; 0x0
  568734:	15d5391e 	ldrbne	r3, [r5, #2334]
  568738:	eafff8e0 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56873c:	e1a00005 	mov	r0, r5
  568740:	eb00aad1 	bl	59328c <_ZNK9Character12isAggressiveEv>
  568744:	e1a03000 	mov	r3, r0
  568748:	eafff8dc 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56874c:	e5953000 	ldr	r3, [r5]
  568750:	e1a00005 	mov	r0, r5
  568754:	e1a0e00f 	mov	lr, pc
  568758:	e593f164 	ldr	pc, [r3, #356]
  56875c:	e5903100 	ldr	r3, [r0, #256]
  568760:	e2733001 	rsbs	r3, r3, #1	; 0x1
  568764:	33a03000 	movcc	r3, #0	; 0x0
  568768:	eafff8d4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56876c:	e5953918 	ldr	r3, [r5, #2328]
  568770:	e3530000 	cmp	r3, #0	; 0x0
  568774:	1afffd8a 	bne	567da4 <_ZNK9Character11getPropertyEi+0x163c>
  568778:	e1a00005 	mov	r0, r5
  56877c:	eb000960 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  568780:	e3500000 	cmp	r0, #0	; 0x0
  568784:	13a03000 	movne	r3, #0	; 0x0
  568788:	1afff8cc 	bne	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56878c:	e5953914 	ldr	r3, [r5, #2324]
  568790:	e3530000 	cmp	r3, #0	; 0x0
  568794:	1afffd82 	bne	567da4 <_ZNK9Character11getPropertyEi+0x163c>
  568798:	e5953918 	ldr	r3, [r5, #2328]
  56879c:	e3530000 	cmp	r3, #0	; 0x0
  5687a0:	1afffd7f 	bne	567da4 <_ZNK9Character11getPropertyEi+0x163c>
  5687a4:	e2855e93 	add	r5, r5, #2352	; 0x930
  5687a8:	e2855004 	add	r5, r5, #4	; 0x4
  5687ac:	edd57a00 	flds	s15, [r5]
  5687b0:	eef57ac0 	fcmpezs	s15
  5687b4:	eef1fa10 	fmstat
  5687b8:	d3a03000 	movle	r3, #0	; 0x0
  5687bc:	c3a03001 	movgt	r3, #1	; 0x1
  5687c0:	eafff8be 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687c4:	e3510000 	cmp	r1, #0	; 0x0
  5687c8:	13a03001 	movne	r3, #1	; 0x1
  5687cc:	eafff8bb 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687d0:	e3a03000 	mov	r3, #0	; 0x0
  5687d4:	eafff8b9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687d8:	e3a03000 	mov	r3, #0	; 0x0
  5687dc:	eafff8b7 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687e0:	e3e01000 	mvn	r1, #0	; 0x0
  5687e4:	eafffb81 	b	5675f0 <_ZNK9Character11getPropertyEi+0xe88>
  5687e8:	e3a03000 	mov	r3, #0	; 0x0
  5687ec:	eafff8b3 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687f0:	e3a03000 	mov	r3, #0	; 0x0
  5687f4:	eafff8b1 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5687f8:	e3e01000 	mvn	r1, #0	; 0x0
  5687fc:	eafffb11 	b	567448 <_ZNK9Character11getPropertyEi+0xce0>
  568800:	e3a03000 	mov	r3, #0	; 0x0
  568804:	eafff8ad 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568808:	e3530000 	cmp	r3, #0	; 0x0
  56880c:	1afff996 	bne	566e6c <_ZNK9Character11getPropertyEi+0x704>
  568810:	e3a03001 	mov	r3, #1	; 0x1
  568814:	eafff8a9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568818:	e1a01004 	mov	r1, r4
  56881c:	eb00ab58 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  568820:	e2503000 	subs	r3, r0, #0	; 0x0
  568824:	0afff8a5 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568828:	e1a00004 	mov	r0, r4
  56882c:	e5951704 	ldr	r1, [r5, #1796]
  568830:	eb02f08c 	bl	624a68 <_ZNK7Vehicle13isDoorOpeningEi>
  568834:	e1a03000 	mov	r3, r0
  568838:	eafff8a0 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56883c:	e1a01004 	mov	r1, r4
  568840:	eb00ab4f 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  568844:	e2503000 	subs	r3, r0, #0	; 0x0
  568848:	0afff89c 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56884c:	e1a00004 	mov	r0, r4
  568850:	e5951704 	ldr	r1, [r5, #1796]
  568854:	eb02f06c 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  568858:	e1a03000 	mov	r3, r0
  56885c:	eafff897 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568860:	e1a01004 	mov	r1, r4
  568864:	eb00ab46 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  568868:	e2503000 	subs	r3, r0, #0	; 0x0
  56886c:	0afff893 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568870:	e1a00004 	mov	r0, r4
  568874:	e5951704 	ldr	r1, [r5, #1796]
  568878:	eb02f050 	bl	6249c0 <_ZNK7Vehicle12isDoorClosedEi>
  56887c:	e1a03000 	mov	r3, r0
  568880:	eafff88e 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568884:	e5903000 	ldr	r3, [r0]
  568888:	e1a0e00f 	mov	lr, pc
  56888c:	e593f164 	ldr	pc, [r3, #356]
  568890:	ebfb8521 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  568894:	e3500001 	cmp	r0, #1	; 0x1
  568898:	0a000071 	beq	568a64 <_ZNK9Character11getPropertyEi+0x22fc>
  56889c:	e5953000 	ldr	r3, [r5]
  5688a0:	e1a00005 	mov	r0, r5
  5688a4:	e1a0e00f 	mov	lr, pc
  5688a8:	e593f164 	ldr	pc, [r3, #356]
  5688ac:	ebfb858b 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  5688b0:	e3500000 	cmp	r0, #0	; 0x0
  5688b4:	1a00000b 	bne	5688e8 <_ZNK9Character11getPropertyEi+0x2180>
  5688b8:	e5d538e2 	ldrb	r3, [r5, #2274]
  5688bc:	e3530000 	cmp	r3, #0	; 0x0
  5688c0:	1a000001 	bne	5688cc <_ZNK9Character11getPropertyEi+0x2164>
  5688c4:	e3a03000 	mov	r3, #0	; 0x0
  5688c8:	eafff87c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5688cc:	e5953000 	ldr	r3, [r5]
  5688d0:	e1a00005 	mov	r0, r5
  5688d4:	e1a0e00f 	mov	lr, pc
  5688d8:	e593f164 	ldr	pc, [r3, #356]
  5688dc:	ebfb859c 	bl	449f54 <_ZNK6Weapon16isUseableInMeleeEv>
  5688e0:	e3500000 	cmp	r0, #0	; 0x0
  5688e4:	0afffff6 	beq	5688c4 <_ZNK9Character11getPropertyEi+0x215c>
  5688e8:	e5953000 	ldr	r3, [r5]
  5688ec:	e1a00005 	mov	r0, r5
  5688f0:	e1a0e00f 	mov	lr, pc
  5688f4:	e593f164 	ldr	pc, [r3, #356]
  5688f8:	e5903000 	ldr	r3, [r0]
  5688fc:	e1a0e00f 	mov	lr, pc
  568900:	e593f068 	ldr	pc, [r3, #104]
  568904:	e1a03000 	mov	r3, r0
  568908:	eafff86c 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56890c:	e3a03000 	mov	r3, #0	; 0x0
  568910:	eafff86a 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568914:	e5953000 	ldr	r3, [r5]
  568918:	e1a00005 	mov	r0, r5
  56891c:	e1a0e00f 	mov	lr, pc
  568920:	e593f164 	ldr	pc, [r3, #356]
  568924:	eeb79a08 	fconsts	s18, #120
  568928:	e5953000 	ldr	r3, [r5]
  56892c:	edd07a3b 	flds	s15, [r0, #236]
  568930:	eef87ae7 	fsitos	s15, s15
  568934:	e1a00005 	mov	r0, r5
  568938:	ee678a89 	fmuls	s17, s15, s18
  56893c:	e1a0e00f 	mov	lr, pc
  568940:	e593f164 	ldr	pc, [r3, #356]
  568944:	edd07a3b 	flds	s15, [r0, #236]
  568948:	eef87ae7 	fsitos	s15, s15
  56894c:	ee677a89 	fmuls	s15, s15, s18
  568950:	ee687aa7 	fmuls	s15, s17, s15
  568954:	eafff97a 	b	566f44 <_ZNK9Character11getPropertyEi+0x7dc>
  568958:	e5953000 	ldr	r3, [r5]
  56895c:	e1a00005 	mov	r0, r5
  568960:	e1a0e00f 	mov	lr, pc
  568964:	e593f164 	ldr	pc, [r3, #356]
  568968:	e590309c 	ldr	r3, [r0, #156]
  56896c:	e3530000 	cmp	r3, #0	; 0x0
  568970:	c3a03000 	movgt	r3, #0	; 0x0
  568974:	d3a03001 	movle	r3, #1	; 0x1
  568978:	eafff850 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56897c:	e3530000 	cmp	r3, #0	; 0x0
  568980:	03a03001 	moveq	r3, #1	; 0x1
  568984:	0afff84d 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568988:	eafffabf 	b	56748c <_ZNK9Character11getPropertyEi+0xd24>
  56898c:	e5930050 	ldr	r0, [r3, #80]
  568990:	eb01c81b 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  568994:	e1a03000 	mov	r3, r0
  568998:	eafff848 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  56899c:	e3530000 	cmp	r3, #0	; 0x0
  5689a0:	03a03001 	moveq	r3, #1	; 0x1
  5689a4:	0afff845 	beq	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  5689a8:	eafff8f1 	b	566d74 <_ZNK9Character11getPropertyEi+0x60c>
  5689ac:	e3e01000 	mvn	r1, #0	; 0x0
  5689b0:	eafffe8d 	b	5683ec <_ZNK9Character11getPropertyEi+0x1c84>
  5689b4:	e3e01000 	mvn	r1, #0	; 0x0
  5689b8:	eafffd8d 	b	567ff4 <_ZNK9Character11getPropertyEi+0x188c>
  5689bc:	e3e01000 	mvn	r1, #0	; 0x0
  5689c0:	eafffe73 	b	568394 <_ZNK9Character11getPropertyEi+0x1c2c>
  5689c4:	e3530000 	cmp	r3, #0	; 0x0
  5689c8:	1afffb99 	bne	567834 <_ZNK9Character11getPropertyEi+0x10cc>
  5689cc:	eddf7a6f 	flds	s15, [pc, #444]
  5689d0:	eddf6a6f 	flds	s13, [pc, #444]
  5689d4:	eafffb98 	b	56783c <_ZNK9Character11getPropertyEi+0x10d4>
  5689d8:	e5953000 	ldr	r3, [r5]
  5689dc:	e1a00005 	mov	r0, r5
  5689e0:	e1a0e00f 	mov	lr, pc
  5689e4:	e593f164 	ldr	pc, [r3, #356]
  5689e8:	ebfb8529 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  5689ec:	e3500000 	cmp	r0, #0	; 0x0
  5689f0:	0affff76 	beq	5687d0 <_ZNK9Character11getPropertyEi+0x2068>
  5689f4:	e5953000 	ldr	r3, [r5]
  5689f8:	e1a00005 	mov	r0, r5
  5689fc:	e1a0e00f 	mov	lr, pc
  568a00:	e593f164 	ldr	pc, [r3, #356]
  568a04:	eef57a00 	fconsts	s15, #80
  568a08:	e2855ea2 	add	r5, r5, #2592	; 0xa20
  568a0c:	e2855008 	add	r5, r5, #8	; 0x8
  568a10:	ed957a00 	flds	s14, [r5]
  568a14:	ee676a27 	fmuls	s13, s14, s15
  568a18:	ee161a90 	fmrs	r1, s13
  568a1c:	ebfb864c 	bl	44a354 <_ZN6Weapon7isReadyEf>
  568a20:	e1a03000 	mov	r3, r0
  568a24:	eafff825 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568a28:	e3a01000 	mov	r1, #0	; 0x0
  568a2c:	e1a00005 	mov	r0, r5
  568a30:	eb005d6a 	bl	57ffe0 <_ZNK9Character26getMinSweetSpotWeaponRangeEP11LevelObject>
  568a34:	e3a01000 	mov	r1, #0	; 0x0
  568a38:	ee080a10 	fmsr	s16, r0
  568a3c:	e1a00005 	mov	r0, r5
  568a40:	eb005d66 	bl	57ffe0 <_ZNK9Character26getMinSweetSpotWeaponRangeEP11LevelObject>
  568a44:	ee060a90 	fmsr	s13, r0
  568a48:	ee687a26 	fmuls	s15, s16, s13
  568a4c:	eef48ae7 	fcmpes	s17, s15
  568a50:	eef1fa10 	fmstat
  568a54:	45d53900 	ldrbmi	r3, [r5, #2304]
  568a58:	53a03000 	movpl	r3, #0	; 0x0
  568a5c:	42233001 	eormi	r3, r3, #1	; 0x1
  568a60:	eafff816 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568a64:	ebf8a0ee 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  568a68:	e5951a0c 	ldr	r1, [r5, #2572]
  568a6c:	e5952700 	ldr	r2, [r5, #1792]
  568a70:	ebfb8d7c 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  568a74:	e5953a0c 	ldr	r3, [r5, #2572]
  568a78:	e3530001 	cmp	r3, #1	; 0x1
  568a7c:	e1a04000 	mov	r4, r0
  568a80:	0a000002 	beq	568a90 <_ZNK9Character11getPropertyEi+0x2328>
  568a84:	ebfb8515 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  568a88:	e3500000 	cmp	r0, #0	; 0x0
  568a8c:	1afffc0b 	bne	567ac0 <_ZNK9Character11getPropertyEi+0x1358>
  568a90:	e5d538e2 	ldrb	r3, [r5, #2274]
  568a94:	e3530000 	cmp	r3, #0	; 0x0
  568a98:	0afff966 	beq	567038 <_ZNK9Character11getPropertyEi+0x8d0>
  568a9c:	e1a00004 	mov	r0, r4
  568aa0:	ebfb852b 	bl	449f54 <_ZNK6Weapon16isUseableInMeleeEv>
  568aa4:	e2203001 	eor	r3, r0, #1	; 0x1
  568aa8:	e6ef3073 	uxtb	r3, r3
  568aac:	eafff803 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568ab0:	e3530000 	cmp	r3, #0	; 0x0
  568ab4:	1afffa25 	bne	567350 <_ZNK9Character11getPropertyEi+0xbe8>
  568ab8:	e5943000 	ldr	r3, [r4]
  568abc:	e1a00004 	mov	r0, r4
  568ac0:	e1a0e00f 	mov	lr, pc
  568ac4:	e593f140 	ldr	pc, [r3, #320]
  568ac8:	e5903000 	ldr	r3, [r0]
  568acc:	e1a0e00f 	mov	lr, pc
  568ad0:	e593f0a0 	ldr	pc, [r3, #160]
  568ad4:	eef77a00 	fconsts	s15, #112
  568ad8:	ee060a90 	fmsr	s13, r0
  568adc:	eef46ae7 	fcmpes	s13, s15
  568ae0:	eef1fa10 	fmstat
  568ae4:	83a03000 	movhi	r3, #0	; 0x0
  568ae8:	93a03001 	movls	r3, #1	; 0x1
  568aec:	eafff7f3 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568af0:	e3510000 	cmp	r1, #0	; 0x0
  568af4:	1afff847 	bne	566c18 <_ZNK9Character11getPropertyEi+0x4b0>
  568af8:	e5952708 	ldr	r2, [r5, #1800]
  568afc:	e3520000 	cmp	r2, #0	; 0x0
  568b00:	dafff844 	ble	566c18 <_ZNK9Character11getPropertyEi+0x4b0>
  568b04:	e5933364 	ldr	r3, [r3, #868]
  568b08:	e3530000 	cmp	r3, #0	; 0x0
  568b0c:	0afff841 	beq	566c18 <_ZNK9Character11getPropertyEi+0x4b0>
  568b10:	e3a03000 	mov	r3, #0	; 0x0
  568b14:	eafff7e9 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568b18:	e1a00004 	mov	r0, r4
  568b1c:	e5951704 	ldr	r1, [r5, #1796]
  568b20:	eb02efa6 	bl	6249c0 <_ZNK7Vehicle12isDoorClosedEi>
  568b24:	e1a03000 	mov	r3, r0
  568b28:	eafff7e4 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568b2c:	e1a00004 	mov	r0, r4
  568b30:	e5951704 	ldr	r1, [r5, #1796]
  568b34:	eb02efcb 	bl	624a68 <_ZNK7Vehicle13isDoorOpeningEi>
  568b38:	e1a03000 	mov	r3, r0
  568b3c:	eafff7df 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568b40:	e1a00004 	mov	r0, r4
  568b44:	e5951704 	ldr	r1, [r5, #1796]
  568b48:	eb02efaf 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  568b4c:	e1a03000 	mov	r3, r0
  568b50:	eafff7da 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568b54:	e59f203c 	ldr	r2, [pc, #60]	; 568b98 <_ZNK9Character11getPropertyEi+0x2430>
  568b58:	e3a01038 	mov	r1, #56	; 0x38
  568b5c:	e5953050 	ldr	r3, [r5, #80]
  568b60:	e7942002 	ldr	r2, [r4, r2]
  568b64:	e5922010 	ldr	r2, [r2, #16]
  568b68:	e0232391 	mla	r3, r1, r3, r2
  568b6c:	e5932028 	ldr	r2, [r3, #40]
  568b70:	e5933024 	ldr	r3, [r3, #36]
  568b74:	e1530002 	cmp	r3, r2
  568b78:	0afffd3c 	beq	568070 <_ZNK9Character11getPropertyEi+0x1908>
  568b7c:	e5933000 	ldr	r3, [r3]
  568b80:	e3530000 	cmp	r3, #0	; 0x0
  568b84:	aafffd35 	bge	568060 <_ZNK9Character11getPropertyEi+0x18f8>
  568b88:	e3a03000 	mov	r3, #0	; 0x0
  568b8c:	eafff7cb 	b	566ac0 <_ZNK9Character11getPropertyEi+0x358>
  568b90:	4d6e6b28 	.word	0x4d6e6b28
  568b94:	4bbebc20 	.word	0x4bbebc20
  568b98:	00003600 	.word	0x00003600
