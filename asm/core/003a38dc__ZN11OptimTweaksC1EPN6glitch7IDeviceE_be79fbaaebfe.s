/* _ZN11OptimTweaksC1EPN6glitch7IDeviceE
 * OptimTweaks::OptimTweaks(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10383
 * Address: 0x003a38dc  Size: 0x500
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10383
 * Status: analysis listing
 */

003a38dc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE>:
  3a38dc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a38e0:	e59f53cc 	ldr	r5, [pc, #972]	; 3a3cb4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3d8>
  3a38e4:	e1a04000 	mov	r4, r0
  3a38e8:	e1a06001 	mov	r6, r1
  3a38ec:	eb15ac30 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a38f0:	e59f33c0 	ldr	r3, [pc, #960]	; 3a3cb8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3dc>
  3a38f4:	e08f5005 	add	r5, pc, r5
  3a38f8:	e1a00004 	mov	r0, r4
  3a38fc:	e59f13b8 	ldr	r1, [pc, #952]	; 3a3cbc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3e0>
  3a3900:	e3a02006 	mov	r2, #6	; 0x6
  3a3904:	e7953003 	ldr	r3, [r5, r3]
  3a3908:	e5846054 	str	r6, [r4, #84]
  3a390c:	e08f1001 	add	r1, pc, r1
  3a3910:	e2833008 	add	r3, r3, #8	; 0x8
  3a3914:	e4803040 	str	r3, [r0], #64
  3a3918:	eb23311a 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a391c:	e59f339c 	ldr	r3, [pc, #924]	; 3a3cc0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3e4>
  3a3920:	e59f139c 	ldr	r1, [pc, #924]	; 3a3cc4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3e8>
  3a3924:	e1a00004 	mov	r0, r4
  3a3928:	e59fa398 	ldr	sl, [pc, #920]	; 3a3cc8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3ec>
  3a392c:	e7952003 	ldr	r2, [r5, r3]
  3a3930:	e08f1001 	add	r1, pc, r1
  3a3934:	ebffa016 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3938:	e59f338c 	ldr	r3, [pc, #908]	; 3a3ccc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3f0>
  3a393c:	e59f138c 	ldr	r1, [pc, #908]	; 3a3cd0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3f4>
  3a3940:	e1a00004 	mov	r0, r4
  3a3944:	e08fa00a 	add	sl, pc, sl
  3a3948:	e59f6384 	ldr	r6, [pc, #900]	; 3a3cd4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3f8>
  3a394c:	e7952003 	ldr	r2, [r5, r3]
  3a3950:	e08f1001 	add	r1, pc, r1
  3a3954:	ebffa00e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3958:	e59f3378 	ldr	r3, [pc, #888]	; 3a3cd8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x3fc>
  3a395c:	e1a00004 	mov	r0, r4
  3a3960:	e1a0100a 	mov	r1, sl
  3a3964:	e08f6006 	add	r6, pc, r6
  3a3968:	e59f736c 	ldr	r7, [pc, #876]	; 3a3cdc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x400>
  3a396c:	e7952003 	ldr	r2, [r5, r3]
  3a3970:	ebff9f6e 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3974:	e59f2364 	ldr	r2, [pc, #868]	; 3a3ce0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x404>
  3a3978:	e1a0100a 	mov	r1, sl
  3a397c:	e1a03006 	mov	r3, r6
  3a3980:	e1a00004 	mov	r0, r4
  3a3984:	e08f2002 	add	r2, pc, r2
  3a3988:	ebffa067 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a398c:	e59f3350 	ldr	r3, [pc, #848]	; 3a3ce4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x408>
  3a3990:	e59f1350 	ldr	r1, [pc, #848]	; 3a3ce8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x40c>
  3a3994:	e1a00004 	mov	r0, r4
  3a3998:	e08f7007 	add	r7, pc, r7
  3a399c:	e59f8348 	ldr	r8, [pc, #840]	; 3a3cec <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x410>
  3a39a0:	e7952003 	ldr	r2, [r5, r3]
  3a39a4:	e08f1001 	add	r1, pc, r1
  3a39a8:	ebff9ff9 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a39ac:	e59f333c 	ldr	r3, [pc, #828]	; 3a3cf0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x414>
  3a39b0:	e59f133c 	ldr	r1, [pc, #828]	; 3a3cf4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x418>
  3a39b4:	e1a00004 	mov	r0, r4
  3a39b8:	e08f8008 	add	r8, pc, r8
  3a39bc:	e59fa334 	ldr	sl, [pc, #820]	; 3a3cf8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x41c>
  3a39c0:	e7952003 	ldr	r2, [r5, r3]
  3a39c4:	e08f1001 	add	r1, pc, r1
  3a39c8:	ebff9f58 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a39cc:	e59f3328 	ldr	r3, [pc, #808]	; 3a3cfc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x420>
  3a39d0:	e59f1328 	ldr	r1, [pc, #808]	; 3a3d00 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x424>
  3a39d4:	e1a00004 	mov	r0, r4
  3a39d8:	e08fa00a 	add	sl, pc, sl
  3a39dc:	e7952003 	ldr	r2, [r5, r3]
  3a39e0:	e08f1001 	add	r1, pc, r1
  3a39e4:	ebff9fea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a39e8:	e59f3314 	ldr	r3, [pc, #788]	; 3a3d04 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x428>
  3a39ec:	e59f1314 	ldr	r1, [pc, #788]	; 3a3d08 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x42c>
  3a39f0:	e1a00004 	mov	r0, r4
  3a39f4:	e7952003 	ldr	r2, [r5, r3]
  3a39f8:	e08f1001 	add	r1, pc, r1
  3a39fc:	ebff9fe4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a00:	e59f3304 	ldr	r3, [pc, #772]	; 3a3d0c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x430>
  3a3a04:	e59f1304 	ldr	r1, [pc, #772]	; 3a3d10 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x434>
  3a3a08:	e1a00004 	mov	r0, r4
  3a3a0c:	e7952003 	ldr	r2, [r5, r3]
  3a3a10:	e08f1001 	add	r1, pc, r1
  3a3a14:	ebff9fde 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a18:	e59f32f4 	ldr	r3, [pc, #756]	; 3a3d14 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x438>
  3a3a1c:	e59f12f4 	ldr	r1, [pc, #756]	; 3a3d18 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x43c>
  3a3a20:	e1a00004 	mov	r0, r4
  3a3a24:	e7952003 	ldr	r2, [r5, r3]
  3a3a28:	e08f1001 	add	r1, pc, r1
  3a3a2c:	ebff9fd8 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a30:	e59f32e4 	ldr	r3, [pc, #740]	; 3a3d1c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x440>
  3a3a34:	e59f12e4 	ldr	r1, [pc, #740]	; 3a3d20 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x444>
  3a3a38:	e1a00004 	mov	r0, r4
  3a3a3c:	e7952003 	ldr	r2, [r5, r3]
  3a3a40:	e08f1001 	add	r1, pc, r1
  3a3a44:	ebff9fd2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a48:	e59f32d4 	ldr	r3, [pc, #724]	; 3a3d24 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x448>
  3a3a4c:	e59f12d4 	ldr	r1, [pc, #724]	; 3a3d28 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x44c>
  3a3a50:	e1a00004 	mov	r0, r4
  3a3a54:	e7952003 	ldr	r2, [r5, r3]
  3a3a58:	e08f1001 	add	r1, pc, r1
  3a3a5c:	ebff9fcc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a60:	e59f32c4 	ldr	r3, [pc, #708]	; 3a3d2c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x450>
  3a3a64:	e59f12c4 	ldr	r1, [pc, #708]	; 3a3d30 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x454>
  3a3a68:	e1a00004 	mov	r0, r4
  3a3a6c:	e7952003 	ldr	r2, [r5, r3]
  3a3a70:	e08f1001 	add	r1, pc, r1
  3a3a74:	ebff9fc6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a78:	e59f32b4 	ldr	r3, [pc, #692]	; 3a3d34 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x458>
  3a3a7c:	e59f12b4 	ldr	r1, [pc, #692]	; 3a3d38 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x45c>
  3a3a80:	e1a00004 	mov	r0, r4
  3a3a84:	e7952003 	ldr	r2, [r5, r3]
  3a3a88:	e08f1001 	add	r1, pc, r1
  3a3a8c:	ebff9fc0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3a90:	e59f32a4 	ldr	r3, [pc, #676]	; 3a3d3c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x460>
  3a3a94:	e59f12a4 	ldr	r1, [pc, #676]	; 3a3d40 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x464>
  3a3a98:	e1a00004 	mov	r0, r4
  3a3a9c:	e7952003 	ldr	r2, [r5, r3]
  3a3aa0:	e08f1001 	add	r1, pc, r1
  3a3aa4:	ebff9fba 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3aa8:	e59f3294 	ldr	r3, [pc, #660]	; 3a3d44 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x468>
  3a3aac:	e59f1294 	ldr	r1, [pc, #660]	; 3a3d48 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x46c>
  3a3ab0:	e1a00004 	mov	r0, r4
  3a3ab4:	e7952003 	ldr	r2, [r5, r3]
  3a3ab8:	e08f1001 	add	r1, pc, r1
  3a3abc:	ebff9fb4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3ac0:	e59f3284 	ldr	r3, [pc, #644]	; 3a3d4c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x470>
  3a3ac4:	e59f1284 	ldr	r1, [pc, #644]	; 3a3d50 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x474>
  3a3ac8:	e1a00004 	mov	r0, r4
  3a3acc:	e7952003 	ldr	r2, [r5, r3]
  3a3ad0:	e08f1001 	add	r1, pc, r1
  3a3ad4:	ebff9fae 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3ad8:	e59f3274 	ldr	r3, [pc, #628]	; 3a3d54 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x478>
  3a3adc:	e59f1274 	ldr	r1, [pc, #628]	; 3a3d58 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x47c>
  3a3ae0:	e1a00004 	mov	r0, r4
  3a3ae4:	e7952003 	ldr	r2, [r5, r3]
  3a3ae8:	e08f1001 	add	r1, pc, r1
  3a3aec:	ebff9f0f 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3af0:	e59f3264 	ldr	r3, [pc, #612]	; 3a3d5c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x480>
  3a3af4:	e59f1264 	ldr	r1, [pc, #612]	; 3a3d60 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x484>
  3a3af8:	e1a00004 	mov	r0, r4
  3a3afc:	e7952003 	ldr	r2, [r5, r3]
  3a3b00:	e08f1001 	add	r1, pc, r1
  3a3b04:	ebff9f09 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3b08:	e59f3254 	ldr	r3, [pc, #596]	; 3a3d64 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x488>
  3a3b0c:	e59f1254 	ldr	r1, [pc, #596]	; 3a3d68 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x48c>
  3a3b10:	e1a00004 	mov	r0, r4
  3a3b14:	e7952003 	ldr	r2, [r5, r3]
  3a3b18:	e08f1001 	add	r1, pc, r1
  3a3b1c:	ebff9f03 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3b20:	e59f3244 	ldr	r3, [pc, #580]	; 3a3d6c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x490>
  3a3b24:	e59f1244 	ldr	r1, [pc, #580]	; 3a3d70 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x494>
  3a3b28:	e1a00004 	mov	r0, r4
  3a3b2c:	e7952003 	ldr	r2, [r5, r3]
  3a3b30:	e08f1001 	add	r1, pc, r1
  3a3b34:	ebff9f96 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3b38:	e59f3234 	ldr	r3, [pc, #564]	; 3a3d74 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x498>
  3a3b3c:	e59f1234 	ldr	r1, [pc, #564]	; 3a3d78 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x49c>
  3a3b40:	e1a00004 	mov	r0, r4
  3a3b44:	e7952003 	ldr	r2, [r5, r3]
  3a3b48:	e08f1001 	add	r1, pc, r1
  3a3b4c:	ebff9f90 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3b50:	e59f3224 	ldr	r3, [pc, #548]	; 3a3d7c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4a0>
  3a3b54:	e59f1224 	ldr	r1, [pc, #548]	; 3a3d80 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4a4>
  3a3b58:	e1a00004 	mov	r0, r4
  3a3b5c:	e7952003 	ldr	r2, [r5, r3]
  3a3b60:	e08f1001 	add	r1, pc, r1
  3a3b64:	ebff9f8a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3b68:	e59f3214 	ldr	r3, [pc, #532]	; 3a3d84 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4a8>
  3a3b6c:	e59f1214 	ldr	r1, [pc, #532]	; 3a3d88 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4ac>
  3a3b70:	e1a00004 	mov	r0, r4
  3a3b74:	e7952003 	ldr	r2, [r5, r3]
  3a3b78:	e08f1001 	add	r1, pc, r1
  3a3b7c:	ebff9f84 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3b80:	e59f3204 	ldr	r3, [pc, #516]	; 3a3d8c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4b0>
  3a3b84:	e59f1204 	ldr	r1, [pc, #516]	; 3a3d90 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4b4>
  3a3b88:	e1a00004 	mov	r0, r4
  3a3b8c:	e7952003 	ldr	r2, [r5, r3]
  3a3b90:	e08f1001 	add	r1, pc, r1
  3a3b94:	ebff9f7e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3b98:	e59f31f4 	ldr	r3, [pc, #500]	; 3a3d94 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4b8>
  3a3b9c:	e59f11f4 	ldr	r1, [pc, #500]	; 3a3d98 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4bc>
  3a3ba0:	e1a00004 	mov	r0, r4
  3a3ba4:	e7952003 	ldr	r2, [r5, r3]
  3a3ba8:	e08f1001 	add	r1, pc, r1
  3a3bac:	ebff9f78 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3bb0:	e59f31e4 	ldr	r3, [pc, #484]	; 3a3d9c <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4c0>
  3a3bb4:	e59f11e4 	ldr	r1, [pc, #484]	; 3a3da0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4c4>
  3a3bb8:	e1a00004 	mov	r0, r4
  3a3bbc:	e7952003 	ldr	r2, [r5, r3]
  3a3bc0:	e08f1001 	add	r1, pc, r1
  3a3bc4:	ebff9f72 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3bc8:	e59f31d4 	ldr	r3, [pc, #468]	; 3a3da4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4c8>
  3a3bcc:	e1a00004 	mov	r0, r4
  3a3bd0:	e1a01007 	mov	r1, r7
  3a3bd4:	e7952003 	ldr	r2, [r5, r3]
  3a3bd8:	ebff9ed4 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3bdc:	e59f21c4 	ldr	r2, [pc, #452]	; 3a3da8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4cc>
  3a3be0:	e1a01007 	mov	r1, r7
  3a3be4:	e1a03006 	mov	r3, r6
  3a3be8:	e1a00004 	mov	r0, r4
  3a3bec:	e08f2002 	add	r2, pc, r2
  3a3bf0:	ebff9fcd 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a3bf4:	e59f31b0 	ldr	r3, [pc, #432]	; 3a3dac <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4d0>
  3a3bf8:	e1a00004 	mov	r0, r4
  3a3bfc:	e1a01008 	mov	r1, r8
  3a3c00:	e7952003 	ldr	r2, [r5, r3]
  3a3c04:	ebff9ec9 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3c08:	e59f21a0 	ldr	r2, [pc, #416]	; 3a3db0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4d4>
  3a3c0c:	e1a01008 	mov	r1, r8
  3a3c10:	e1a03006 	mov	r3, r6
  3a3c14:	e1a00004 	mov	r0, r4
  3a3c18:	e08f2002 	add	r2, pc, r2
  3a3c1c:	ebff9fc2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a3c20:	e59f318c 	ldr	r3, [pc, #396]	; 3a3db4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4d8>
  3a3c24:	e59f118c 	ldr	r1, [pc, #396]	; 3a3db8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4dc>
  3a3c28:	e1a00004 	mov	r0, r4
  3a3c2c:	e7952003 	ldr	r2, [r5, r3]
  3a3c30:	e08f1001 	add	r1, pc, r1
  3a3c34:	ebff9f56 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3c38:	e59f317c 	ldr	r3, [pc, #380]	; 3a3dbc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4e0>
  3a3c3c:	e59f117c 	ldr	r1, [pc, #380]	; 3a3dc0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4e4>
  3a3c40:	e1a00004 	mov	r0, r4
  3a3c44:	e7952003 	ldr	r2, [r5, r3]
  3a3c48:	e08f1001 	add	r1, pc, r1
  3a3c4c:	ebff9f50 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3c50:	e59f316c 	ldr	r3, [pc, #364]	; 3a3dc4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4e8>
  3a3c54:	e59f116c 	ldr	r1, [pc, #364]	; 3a3dc8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4ec>
  3a3c58:	e1a00004 	mov	r0, r4
  3a3c5c:	e7952003 	ldr	r2, [r5, r3]
  3a3c60:	e08f1001 	add	r1, pc, r1
  3a3c64:	ebff9f4a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3c68:	e59f315c 	ldr	r3, [pc, #348]	; 3a3dcc <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4f0>
  3a3c6c:	e1a00004 	mov	r0, r4
  3a3c70:	e1a0100a 	mov	r1, sl
  3a3c74:	e7952003 	ldr	r2, [r5, r3]
  3a3c78:	ebff9eac 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a3c7c:	e59f214c 	ldr	r2, [pc, #332]	; 3a3dd0 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4f4>
  3a3c80:	e1a0100a 	mov	r1, sl
  3a3c84:	e1a03006 	mov	r3, r6
  3a3c88:	e1a00004 	mov	r0, r4
  3a3c8c:	e08f2002 	add	r2, pc, r2
  3a3c90:	ebff9fa5 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a3c94:	e59f3138 	ldr	r3, [pc, #312]	; 3a3dd4 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4f8>
  3a3c98:	e59f1138 	ldr	r1, [pc, #312]	; 3a3dd8 <_ZN11OptimTweaksC1EPN6glitch7IDeviceE+0x4fc>
  3a3c9c:	e1a00004 	mov	r0, r4
  3a3ca0:	e7952003 	ldr	r2, [r5, r3]
  3a3ca4:	e08f1001 	add	r1, pc, r1
  3a3ca8:	ebff9f39 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3cac:	e1a00004 	mov	r0, r4
  3a3cb0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a3cb4:	00ae1bb0 	.word	0x00ae1bb0
  3a3cb8:	00004078 	.word	0x00004078
  3a3cbc:	0098821c 	.word	0x0098821c
  3a3cc0:	00001908 	.word	0x00001908
  3a3cc4:	00988200 	.word	0x00988200
  3a3cc8:	00988210 	.word	0x00988210
  3a3ccc:	00001fac 	.word	0x00001fac
  3a3cd0:	009881ec 	.word	0x009881ec
  3a3cd4:	009d0b80 	.word	0x009d0b80
  3a3cd8:	00002da8 	.word	0x00002da8
  3a3cdc:	00988384 	.word	0x00988384
  3a3ce0:	009881e4 	.word	0x009881e4
  3a3ce4:	00000bdc 	.word	0x00000bdc
  3a3ce8:	009881cc 	.word	0x009881cc
  3a3cec:	00988384 	.word	0x00988384
  3a3cf0:	00003278 	.word	0x00003278
  3a3cf4:	009881b8 	.word	0x009881b8
  3a3cf8:	009883bc 	.word	0x009883bc
  3a3cfc:	00003e00 	.word	0x00003e00
  3a3d00:	009a4f28 	.word	0x009a4f28
  3a3d04:	00001498 	.word	0x00001498
  3a3d08:	009881a0 	.word	0x009881a0
  3a3d0c:	000028f8 	.word	0x000028f8
  3a3d10:	0098819c 	.word	0x0098819c
  3a3d14:	00004a14 	.word	0x00004a14
  3a3d18:	00988190 	.word	0x00988190
  3a3d1c:	00003e78 	.word	0x00003e78
  3a3d20:	00988188 	.word	0x00988188
  3a3d24:	0000243c 	.word	0x0000243c
  3a3d28:	00988184 	.word	0x00988184
  3a3d2c:	00001c18 	.word	0x00001c18
  3a3d30:	00988188 	.word	0x00988188
  3a3d34:	0000304c 	.word	0x0000304c
  3a3d38:	00988180 	.word	0x00988180
  3a3d3c:	00000ae0 	.word	0x00000ae0
  3a3d40:	0098817c 	.word	0x0098817c
  3a3d44:	00002880 	.word	0x00002880
  3a3d48:	00988174 	.word	0x00988174
  3a3d4c:	00002a70 	.word	0x00002a70
  3a3d50:	00988170 	.word	0x00988170
  3a3d54:	00002eb8 	.word	0x00002eb8
  3a3d58:	0098816c 	.word	0x0098816c
  3a3d5c:	00004980 	.word	0x00004980
  3a3d60:	00988174 	.word	0x00988174
  3a3d64:	00002568 	.word	0x00002568
  3a3d68:	00988180 	.word	0x00988180
  3a3d6c:	00000da8 	.word	0x00000da8
  3a3d70:	00988184 	.word	0x00988184
  3a3d74:	000048c4 	.word	0x000048c4
  3a3d78:	00988178 	.word	0x00988178
  3a3d7c:	000007c0 	.word	0x000007c0
  3a3d80:	00988174 	.word	0x00988174
  3a3d84:	0000182c 	.word	0x0000182c
  3a3d88:	00988168 	.word	0x00988168
  3a3d8c:	00002034 	.word	0x00002034
  3a3d90:	00988160 	.word	0x00988160
  3a3d94:	0000164c 	.word	0x0000164c
  3a3d98:	00988158 	.word	0x00988158
  3a3d9c:	00003d8c 	.word	0x00003d8c
  3a3da0:	00988150 	.word	0x00988150
  3a3da4:	00002ee0 	.word	0x00002ee0
  3a3da8:	00988144 	.word	0x00988144
  3a3dac:	00001b5c 	.word	0x00001b5c
  3a3db0:	00988138 	.word	0x00988138
  3a3db4:	000008e8 	.word	0x000008e8
  3a3db8:	0098812c 	.word	0x0098812c
  3a3dbc:	000025f4 	.word	0x000025f4
  3a3dc0:	00988124 	.word	0x00988124
  3a3dc4:	00001c70 	.word	0x00001c70
  3a3dc8:	00988120 	.word	0x00988120
  3a3dcc:	00004128 	.word	0x00004128
  3a3dd0:	00988120 	.word	0x00988120
  3a3dd4:	00001a74 	.word	0x00001a74
  3a3dd8:	00988114 	.word	0x00988114
