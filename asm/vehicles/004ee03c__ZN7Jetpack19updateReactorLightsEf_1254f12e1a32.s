/* _ZN7Jetpack19updateReactorLightsEf
 * Jetpack::updateReactorLights(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24688
 * Address: 0x004ee03c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 24688
 * Status: analysis listing
 */

004ee03c <_ZN7Jetpack19updateReactorLightsEf>:
  4ee03c:	e59027d0 	ldr	r2, [r0, #2000]
  4ee040:	e2803e8e 	add	r3, r0, #2272	; 0x8e0
  4ee044:	e2833008 	add	r3, r3, #8	; 0x8
  4ee048:	e3520000 	cmp	r2, #0	; 0x0
  4ee04c:	da000006 	ble	4ee06c <_ZN7Jetpack19updateReactorLightsEf+0x30>
  4ee050:	e59027dc 	ldr	r2, [r0, #2012]
  4ee054:	e5922000 	ldr	r2, [r2]
  4ee058:	e3520000 	cmp	r2, #0	; 0x0
  4ee05c:	0a000002 	beq	4ee06c <_ZN7Jetpack19updateReactorLightsEf+0x30>
  4ee060:	e1a00003 	mov	r0, r3
  4ee064:	e3a01001 	mov	r1, #1	; 0x1
  4ee068:	ea04ae8e 	b	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  4ee06c:	e1a00003 	mov	r0, r3
  4ee070:	e3a01000 	mov	r1, #0	; 0x0
  4ee074:	ea04ae8b 	b	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
