/* _ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE
 * Vehicle::_getTurboDataHandles(TurboSoundSettings&, Structs::VehicleSoundPack*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24463
 * Address: 0x0061efc0  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24463
 * Status: analysis listing
 */

0061efc0 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE>:
  61efc0:	e59f30fc 	ldr	r3, [pc, #252]	; 61f0c4 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0x104>
  61efc4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  61efc8:	e79f6003 	ldr	r6, [pc, r3]
  61efcc:	e24dd078 	sub	sp, sp, #120	; 0x78
  61efd0:	e1a05001 	mov	r5, r1
  61efd4:	e5968000 	ldr	r8, [r6]
  61efd8:	e1a04002 	mov	r4, r2
  61efdc:	e3580000 	cmp	r8, #0	; 0x0
  61efe0:	0a00002a 	beq	61f090 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0xd0>
  61efe4:	e28d7050 	add	r7, sp, #80	; 0x50
  61efe8:	e5942100 	ldr	r2, [r4, #256]
  61efec:	e1a00007 	mov	r0, r7
  61eff0:	e1a01008 	mov	r1, r8
  61eff4:	ebfc87e3 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61eff8:	e1a01007 	mov	r1, r7
  61effc:	e2850008 	add	r0, r5, #8	; 0x8
  61f000:	e28d6028 	add	r6, sp, #40	; 0x28
  61f004:	eb0be57b 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61f008:	e1a00007 	mov	r0, r7
  61f00c:	eb0be516 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61f010:	e59420ec 	ldr	r2, [r4, #236]
  61f014:	e1a00006 	mov	r0, r6
  61f018:	e1a01008 	mov	r1, r8
  61f01c:	ebfc87d9 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61f020:	e1a01006 	mov	r1, r6
  61f024:	e2850048 	add	r0, r5, #72	; 0x48
  61f028:	eb0be572 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61f02c:	e1a00006 	mov	r0, r6
  61f030:	eb0be50d 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61f034:	e5943030 	ldr	r3, [r4, #48]
  61f038:	e3530000 	cmp	r3, #0	; 0x0
  61f03c:	da000011 	ble	61f088 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0xc8>
  61f040:	e3a06000 	mov	r6, #0	; 0x0
  61f044:	e1a0700d 	mov	r7, sp
  61f048:	e59430dc 	ldr	r3, [r4, #220]
  61f04c:	e1a0000d 	mov	r0, sp
  61f050:	e1a01008 	mov	r1, r8
  61f054:	e7932106 	ldr	r2, [r3, r6, lsl #2]
  61f058:	ebfc87ca 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61f05c:	e0860106 	add	r0, r6, r6, lsl #2
  61f060:	e1a0100d 	mov	r1, sp
  61f064:	e2866001 	add	r6, r6, #1	; 0x1
  61f068:	e0850180 	add	r0, r5, r0, lsl #3
  61f06c:	e2800080 	add	r0, r0, #128	; 0x80
  61f070:	eb0be560 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61f074:	e1a0000d 	mov	r0, sp
  61f078:	eb0be4fb 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61f07c:	e5943030 	ldr	r3, [r4, #48]
  61f080:	e1530006 	cmp	r3, r6
  61f084:	caffffef 	bgt	61f048 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0x88>
  61f088:	e28dd078 	add	sp, sp, #120	; 0x78
  61f08c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61f090:	eb0bc590 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  61f094:	e59f102c 	ldr	r1, [pc, #44]	; 61f0c8 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0x108>
  61f098:	e30021df 	movw	r2, #479	; 0x1df
  61f09c:	e3a03001 	mov	r3, #1	; 0x1
  61f0a0:	e08f1001 	add	r1, pc, r1
  61f0a4:	e1a07000 	mov	r7, r0
  61f0a8:	e3a00f56 	mov	r0, #344	; 0x158
  61f0ac:	ebf5b47e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61f0b0:	e1a01007 	mov	r1, r7
  61f0b4:	e1a08000 	mov	r8, r0
  61f0b8:	ebfc8554 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  61f0bc:	e5868000 	str	r8, [r6]
  61f0c0:	eaffffc7 	b	61efe4 <_ZN7Vehicle20_getTurboDataHandlesER18TurboSoundSettingsPN7Structs16VehicleSoundPackE+0x24>
  61f0c4:	00867fb0 	.word	0x00867fb0
  61f0c8:	0070ae98 	.word	0x0070ae98
