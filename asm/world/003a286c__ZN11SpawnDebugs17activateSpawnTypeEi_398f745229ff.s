/* _ZN11SpawnDebugs17activateSpawnTypeEi
 * SpawnDebugs::activateSpawnType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12747
 * Address: 0x003a286c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12747
 * Status: analysis listing
 */

003a286c <_ZN11SpawnDebugs17activateSpawnTypeEi>:
  3a286c:	e59f3110 	ldr	r3, [pc, #272]	; 3a2984 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x118>
  3a2870:	e2412001 	sub	r2, r1, #1	; 0x1
  3a2874:	e92d4070 	push	{r4, r5, r6, lr}
  3a2878:	e08f3003 	add	r3, pc, r3
  3a287c:	e5801080 	str	r1, [r0, #128]
  3a2880:	e1a04000 	mov	r4, r0
  3a2884:	e3520004 	cmp	r2, #4	; 0x4
  3a2888:	908ff102 	addls	pc, pc, r2, lsl #2
  3a288c:	ea000004 	b	3a28a4 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x38>
  3a2890:	ea00002b 	b	3a2944 <_ZN11SpawnDebugs17activateSpawnTypeEi+0xd8>
  3a2894:	ea00002e 	b	3a2954 <_ZN11SpawnDebugs17activateSpawnTypeEi+0xe8>
  3a2898:	ea000031 	b	3a2964 <_ZN11SpawnDebugs17activateSpawnTypeEi+0xf8>
  3a289c:	ea000034 	b	3a2974 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x108>
  3a28a0:	ea000023 	b	3a2934 <_ZN11SpawnDebugs17activateSpawnTypeEi+0xc8>
  3a28a4:	e59f20dc 	ldr	r2, [pc, #220]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a28a8:	e7935002 	ldr	r5, [r3, r2]
  3a28ac:	e59f10d8 	ldr	r1, [pc, #216]	; 3a298c <_ZN11SpawnDebugs17activateSpawnTypeEi+0x120>
  3a28b0:	e1a00004 	mov	r0, r4
  3a28b4:	e285200c 	add	r2, r5, #12	; 0xc
  3a28b8:	e08f1001 	add	r1, pc, r1
  3a28bc:	ebffa3ce 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a28c0:	e59f10c8 	ldr	r1, [pc, #200]	; 3a2990 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x124>
  3a28c4:	e1a00004 	mov	r0, r4
  3a28c8:	e2852010 	add	r2, r5, #16	; 0x10
  3a28cc:	e08f1001 	add	r1, pc, r1
  3a28d0:	ebffa3c9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a28d4:	e5955008 	ldr	r5, [r5, #8]
  3a28d8:	e59f10b4 	ldr	r1, [pc, #180]	; 3a2994 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x128>
  3a28dc:	e1a00004 	mov	r0, r4
  3a28e0:	e1a02005 	mov	r2, r5
  3a28e4:	e08f1001 	add	r1, pc, r1
  3a28e8:	ebffa45c 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  3a28ec:	e59f10a4 	ldr	r1, [pc, #164]	; 3a2998 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x12c>
  3a28f0:	e1a00004 	mov	r0, r4
  3a28f4:	e2852004 	add	r2, r5, #4	; 0x4
  3a28f8:	e08f1001 	add	r1, pc, r1
  3a28fc:	ebffa424 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a2900:	e59f1094 	ldr	r1, [pc, #148]	; 3a299c <_ZN11SpawnDebugs17activateSpawnTypeEi+0x130>
  3a2904:	e1a00004 	mov	r0, r4
  3a2908:	e285200c 	add	r2, r5, #12	; 0xc
  3a290c:	e08f1001 	add	r1, pc, r1
  3a2910:	ebffa386 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a2914:	e59f1084 	ldr	r1, [pc, #132]	; 3a29a0 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x134>
  3a2918:	e1a00004 	mov	r0, r4
  3a291c:	e2852014 	add	r2, r5, #20	; 0x14
  3a2920:	e08f1001 	add	r1, pc, r1
  3a2924:	ebffa381 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a2928:	e1a00004 	mov	r0, r4
  3a292c:	e8bd4070 	pop	{r4, r5, r6, lr}
  3a2930:	ea15b33d 	b	90f62c <_ZN3glf8debugger9Tweakable10SendValuesEv>
  3a2934:	e59f504c 	ldr	r5, [pc, #76]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a2938:	e7935005 	ldr	r5, [r3, r5]
  3a293c:	e2855f41 	add	r5, r5, #260	; 0x104
  3a2940:	eaffffd9 	b	3a28ac <_ZN11SpawnDebugs17activateSpawnTypeEi+0x40>
  3a2944:	e59f503c 	ldr	r5, [pc, #60]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a2948:	e7935005 	ldr	r5, [r3, r5]
  3a294c:	e2855034 	add	r5, r5, #52	; 0x34
  3a2950:	eaffffd5 	b	3a28ac <_ZN11SpawnDebugs17activateSpawnTypeEi+0x40>
  3a2954:	e59f502c 	ldr	r5, [pc, #44]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a2958:	e7935005 	ldr	r5, [r3, r5]
  3a295c:	e2855068 	add	r5, r5, #104	; 0x68
  3a2960:	eaffffd1 	b	3a28ac <_ZN11SpawnDebugs17activateSpawnTypeEi+0x40>
  3a2964:	e59f501c 	ldr	r5, [pc, #28]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a2968:	e7935005 	ldr	r5, [r3, r5]
  3a296c:	e285509c 	add	r5, r5, #156	; 0x9c
  3a2970:	eaffffcd 	b	3a28ac <_ZN11SpawnDebugs17activateSpawnTypeEi+0x40>
  3a2974:	e59f500c 	ldr	r5, [pc, #12]	; 3a2988 <_ZN11SpawnDebugs17activateSpawnTypeEi+0x11c>
  3a2978:	e7935005 	ldr	r5, [r3, r5]
  3a297c:	e28550d0 	add	r5, r5, #208	; 0xd0
  3a2980:	eaffffc9 	b	3a28ac <_ZN11SpawnDebugs17activateSpawnTypeEi+0x40>
  3a2984:	00ae2c2c 	.word	0x00ae2c2c
  3a2988:	000049e8 	.word	0x000049e8
  3a298c:	00988f2c 	.word	0x00988f2c
  3a2990:	00988f24 	.word	0x00988f24
  3a2994:	009c3f08 	.word	0x009c3f08
  3a2998:	00988f04 	.word	0x00988f04
  3a299c:	00988f04 	.word	0x00988f04
  3a29a0:	00988f08 	.word	0x00988f08
