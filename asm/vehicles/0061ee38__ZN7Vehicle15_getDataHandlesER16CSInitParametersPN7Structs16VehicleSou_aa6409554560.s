/* _ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE
 * Vehicle::_getDataHandles(CSInitParameters&, Structs::VehicleSoundPack*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13795
 * Address: 0x0061ee38  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13795
 * Status: analysis listing
 */

0061ee38 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE>:
  61ee38:	e59f3178 	ldr	r3, [pc, #376]	; 61efb8 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x180>
  61ee3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  61ee40:	e79f6003 	ldr	r6, [pc, r3]
  61ee44:	e24dd0c8 	sub	sp, sp, #200	; 0xc8
  61ee48:	e1a05001 	mov	r5, r1
  61ee4c:	e5968000 	ldr	r8, [r6]
  61ee50:	e1a04002 	mov	r4, r2
  61ee54:	e3580000 	cmp	r8, #0	; 0x0
  61ee58:	0a000049 	beq	61ef84 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x14c>
  61ee5c:	e594302c 	ldr	r3, [r4, #44]
  61ee60:	e3530000 	cmp	r3, #0	; 0x0
  61ee64:	da000011 	ble	61eeb0 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x78>
  61ee68:	e3a06000 	mov	r6, #0	; 0x0
  61ee6c:	e28d70a0 	add	r7, sp, #160	; 0xa0
  61ee70:	e594306c 	ldr	r3, [r4, #108]
  61ee74:	e1a00007 	mov	r0, r7
  61ee78:	e1a01008 	mov	r1, r8
  61ee7c:	e7932106 	ldr	r2, [r3, r6, lsl #2]
  61ee80:	ebfc8840 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ee84:	e0860106 	add	r0, r6, r6, lsl #2
  61ee88:	e1a01007 	mov	r1, r7
  61ee8c:	e2866001 	add	r6, r6, #1	; 0x1
  61ee90:	e0850180 	add	r0, r5, r0, lsl #3
  61ee94:	e2800058 	add	r0, r0, #88	; 0x58
  61ee98:	eb0be5d6 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61ee9c:	e1a00007 	mov	r0, r7
  61eea0:	eb0be571 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61eea4:	e594302c 	ldr	r3, [r4, #44]
  61eea8:	e1530006 	cmp	r3, r6
  61eeac:	caffffef 	bgt	61ee70 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x38>
  61eeb0:	e5943028 	ldr	r3, [r4, #40]
  61eeb4:	e3530000 	cmp	r3, #0	; 0x0
  61eeb8:	da000011 	ble	61ef04 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0xcc>
  61eebc:	e3a06000 	mov	r6, #0	; 0x0
  61eec0:	e28d7078 	add	r7, sp, #120	; 0x78
  61eec4:	e5943038 	ldr	r3, [r4, #56]
  61eec8:	e1a00007 	mov	r0, r7
  61eecc:	e1a01008 	mov	r1, r8
  61eed0:	e7932106 	ldr	r2, [r3, r6, lsl #2]
  61eed4:	ebfc882b 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61eed8:	e0860106 	add	r0, r6, r6, lsl #2
  61eedc:	e1a01007 	mov	r1, r7
  61eee0:	e2866001 	add	r6, r6, #1	; 0x1
  61eee4:	e0850180 	add	r0, r5, r0, lsl #3
  61eee8:	e2800f82 	add	r0, r0, #520	; 0x208
  61eeec:	eb0be5c1 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61eef0:	e1a00007 	mov	r0, r7
  61eef4:	eb0be55c 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61eef8:	e5943028 	ldr	r3, [r4, #40]
  61eefc:	e1530006 	cmp	r3, r6
  61ef00:	caffffef 	bgt	61eec4 <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x8c>
  61ef04:	e28d6050 	add	r6, sp, #80	; 0x50
  61ef08:	e59420bc 	ldr	r2, [r4, #188]
  61ef0c:	e1a00006 	mov	r0, r6
  61ef10:	e1a01008 	mov	r1, r8
  61ef14:	ebfc881b 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ef18:	e1a01006 	mov	r1, r6
  61ef1c:	e2850fee 	add	r0, r5, #952	; 0x3b8
  61ef20:	e28d7028 	add	r7, sp, #40	; 0x28
  61ef24:	eb0be5b3 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61ef28:	e1a00006 	mov	r0, r6
  61ef2c:	eb0be54e 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61ef30:	e59420c4 	ldr	r2, [r4, #196]
  61ef34:	e1a00007 	mov	r0, r7
  61ef38:	e1a01008 	mov	r1, r8
  61ef3c:	ebfc8811 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ef40:	e1a01007 	mov	r1, r7
  61ef44:	e2850b01 	add	r0, r5, #1024	; 0x400
  61ef48:	e1a0600d 	mov	r6, sp
  61ef4c:	eb0be5a9 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61ef50:	e1a00007 	mov	r0, r7
  61ef54:	eb0be544 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61ef58:	e1a01008 	mov	r1, r8
  61ef5c:	e5942004 	ldr	r2, [r4, #4]
  61ef60:	e1a0000d 	mov	r0, sp
  61ef64:	ebfc8807 	bl	540f88 <_ZNK12SoundManager13getDataHandleEPKc>
  61ef68:	e2850e43 	add	r0, r5, #1072	; 0x430
  61ef6c:	e1a0100d 	mov	r1, sp
  61ef70:	eb0be5a0 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  61ef74:	e1a0000d 	mov	r0, sp
  61ef78:	eb0be53b 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  61ef7c:	e28dd0c8 	add	sp, sp, #200	; 0xc8
  61ef80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61ef84:	eb0bc5d3 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  61ef88:	e59f102c 	ldr	r1, [pc, #44]	; 61efbc <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x184>
  61ef8c:	e30021df 	movw	r2, #479	; 0x1df
  61ef90:	e3a03001 	mov	r3, #1	; 0x1
  61ef94:	e08f1001 	add	r1, pc, r1
  61ef98:	e1a07000 	mov	r7, r0
  61ef9c:	e3a00f56 	mov	r0, #344	; 0x158
  61efa0:	ebf5b4c1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61efa4:	e1a01007 	mov	r1, r7
  61efa8:	e1a08000 	mov	r8, r0
  61efac:	ebfc8597 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  61efb0:	e5868000 	str	r8, [r6]
  61efb4:	eaffffa8 	b	61ee5c <_ZN7Vehicle15_getDataHandlesER16CSInitParametersPN7Structs16VehicleSoundPackE+0x24>
  61efb8:	00868138 	.word	0x00868138
  61efbc:	0070afa4 	.word	0x0070afa4
