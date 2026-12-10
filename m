Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869410;
	b=ciCQwAopZUO1+fBY0+FE2a5bAGJrlppfwoz2pFiY5K8MzRzHkNxQHcA91Ule7SnMioT6
	 OyNdawJaQNMKPjuhPRJjx01XYGChlY5OABx6gtCl8UCKYVGaDjT06SWXGCLWmncMkl51/
	 3SwizsL9XRDikrOeyus2QqVWXOzoqip7OXkev5KhbyRyTdoUU0EPw06iWtY+F3Q2cSE2m
	 afPU6n0+vyzEUWvTtolnGa6iual0TM9cP36QuaL62Ue+qp7ZLVxJGzAOO1Zv28kDPFs6/
	 T02mb8mC/HM/ntR3RFsPZ14Fqbfwbycsu+i5bPpM8Bj1v2DAUktvnxRnRuLcDnVOP9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WO2s5ZTEptwW8z+QYgdKSMlPqLn8zHVfUB3D2c33KE0=;
	b=f51b3pDGOOreTjHUIryj2lAl9Zrnqhrw2v8qEWybW4GBckx07w0dvafq4AFUtBMDX5id
	 XS+DQ3EYduSaIvYRbaWfc1s0GyqAm2a606mYZjq+o8aYDLtrDrHPSooSWxU+avvZbe2sa
	 e8b/oEfZXNuKDVQ+HHYjaoa/JiqItsOO8EoKlR6tq/xFSfWcBVTncjdwWfAehVsPJ8Phs
	 uFimF6AyljFocS86HYK/XtINHrbeQGgxFL+/eGcEeHC3TS9QFtDGH3NLQobZlymapxYi1
	 Odr8rl7Oni/ujsJhQAimXqkVZN/UNNiQdkMz6fRUiaE1H8hi+3GU+VaIRALxhloYaDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y67Hjh3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859C9606A33A;
	Thu, 10 Dec 2026 02:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y67Hjh3S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796869410;
	b=FQskNVn4ZLaoNORpQvgTeBX1Th6JzCy5qCKQh7FDNms6439ex1ypu0zDByC2jZjN20tD
	 oY0cWTBZ1QpLGyYzSiJruUlyi9xsJvd5DPKQwGH/xL9RobcaS6A7tNV1ezoxIH/Q2ke8Q
	 SpFJ/mcPopZLNDfcR0AVqn0No+vOTSZzV1r5fe2zffiH3hYJErmWWd3CCgWwrcR3SaS1D
	 R4mWo+vyjgqskyJQhzyW+xXv3MLTxw26PH2X5TX6BlMjn/84O1HwZ5rmg87+o1qPXZBGF
	 FFshSPjm6y0b83fpBb6o63LiJbIhFNSowr+YXVteuR2Y3xHbPCVj57Je6CbxHVaLg2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796869410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WO2s5ZTEptwW8z+QYgdKSMlPqLn8zHVfUB3D2c33KE0=;
	b=joZK64KPn5SPtYhlYJKGAMj7T9H8q6pzU5NBkLQ56QFbhCsHegGm46jSzHzB5G8JR01k
	 2U1AABObWU3Tbb3aALx7H4jY7GGdX7aD7pkkHbTriot4i+EQ2PaQWs5LGZte/NnrbBkYC
	 lFoQCBuKDyBFBh/c+LhYmy5DjgfDSKUN77IzvilN6ZLr/7RFv3AbyeTkm2Usbea6OYlXK
	 ohUXchbLVsYgd//EDzJSg632y2fO0JxCiN+/y5kuMKJhUvf68negokYAI5hdl/yWz6UHU
	 ww8KMPTnDIT8QqYh0FjcD2NEGcvSnjWDkK+7nh/LaoDDRDZhDyIrlQSCKbWEO7qrRgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5693C1F00936;
	Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869410;
	bh=WO2s5ZTEptwW8z+QYgdKSMlPqLn8zHVfUB3D2c33KE0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y67Hjh3Si7dhN3/xW/BD6tqB13tBU/qMyITjRcQOjUK5BhOU9dD8siC1Od6h5Hzn4
	 NisRv4Dx5ey/WQFSf2L0L4ZUPWl0dgTAMOeR/A/NE8P//OKEzPXS9FL0/atU76j0p4
	 cXyKSm3vmKNvPlEGs2Cef5ISzdF6LkTKIW6N6ogiCLyo/+naUQkdrQyOtfUGdZfqPD
	 Q3qK325rOiZsHhhoaj5FH4RqkOD+BWClmfOitkPZRRll6mJbFLEq3B0Wkwu9qKrh9/
	 onVLrAGu19a8C3vShxSYu6Uc+reBI+1b0lPPNtG3PxnIl+qkTfwtNWwO7Bb6jvRDHn
	 ZvaHq5DMraPnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB54351D07;
	Thu, 10 Dec 2026 02:23:26 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:23:25 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: cirrus,cs35l35: Convert to dtschema
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-cs35l35-yaml-bindings-v1-1-cbfa4f687c12@proton.me>
References: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
In-Reply-To: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796869405; l=17908;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=FwDeummmKzNFDjuNKph3plTaaORbqxo8AS4dSARSJwU=;
 b=lqCkAhTpSdBtmkqAOn/9k0vEvu/wYzqI8mOYXg+wPWc9/jzYTZKXpCKZ73pCy3pCuRfNP6Pfm
 3UbEIenvY1FBWrCTlM7x//DW94wD+wr4KRYV64aq8stxZufrmMerGIs
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Convert the Cirrus Logic CS35L35 Boosted Speaker Amplifier
devicetree binding from txt to DT schema format.

Fix discrepancies between the old txt binding and
sound/soc/codecs/cs35l35.c while converting:
- Rename cirrus,bst-pdn-fet-on to cirrus,boost-pdn-fet-on, as
  read by the driver.
- Fix the example cirrus,classh-headroom-millivolt to
  cirrus,classh-headroom, as read by the driver.
- Fix the example cirrus,imon array to 4 bytes, as the driver
  reads 4 bytes (depth, location, frame and ADC scale).
- Add #sound-dai-cells to the binding and example.

The Class H property ranges are derived from the register
masks in cs35l35.h.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../devicetree/bindings/sound/cirrus,cs35l35.yaml  | 320 +++++++++++++++++++++
 .../devicetree/bindings/sound/cs35l35.txt          | 181 ------------
 2 files changed, 320 insertions(+), 181 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml b/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml
new file mode 100644
index 000000000..4d879e365
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/cirrus,cs35l35.yaml
@@ -0,0 +1,320 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/cirrus,cs35l35.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cirrus Logic CS35L35 Boosted Speaker Amplifier
+
+maintainers:
+  - David Rhodes <david.rhodes@cirrus.com>
+  - Richard Fitzgerald <rf@opensource.cirrus.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: cirrus,cs35l35
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  VA-supply:
+    description: Regulator for the analog supply, VA
+
+  VP-supply:
+    description: Regulator for the boost converter / power supply, VP
+
+  reset-gpios:
+    maxItems: 1
+
+  "#sound-dai-cells":
+    enum: [0, 1]
+
+  cirrus,boost-ind-nanohenry:
+    description:
+      Inductor value for boost converter, in nH. Valid values are
+      1000, 1200, 1500 and 2200.
+    enum: [1000, 1200, 1500, 2200]
+
+  cirrus,boost-ctl-millivolt:
+    description:
+      Boost voltage value in mV. Configures the boost converter
+      output voltage, in increments of 100mV. Defaults to VP.
+    minimum: 2600
+    maximum: 9000
+    multipleOf: 100
+
+  cirrus,boost-peak-milliamp:
+    description:
+      Boost-converter peak current limit in mA. Configures the
+      peak current by monitoring the current through the boost FET.
+    minimum: 1680
+    maximum: 4480
+    default: 2460
+
+  cirrus,boost-pdn-fet-on:
+    description:
+      Boolean to determine if the Boost PDN control powers down
+      with a rectification FET on or off. If VSPK is supplied
+      externally then FET is off.
+    type: boolean
+
+  cirrus,stereo-config:
+    description:
+      Boolean to determine if there are 2 AMPs for a stereo
+      configuration.
+    type: boolean
+
+  cirrus,shared-boost:
+    description:
+      Boolean to enable ClassH tracking of advisory signal if
+      2 devices share boost BST_CTL.
+    type: boolean
+
+  cirrus,external-boost:
+    description:
+      Boolean to specify the device is using an external boost
+      supply. Note that sharing a boost from another CS35L35
+      constitutes using an external supply for the slave device.
+    type: boolean
+
+  cirrus,amp-gain-zc:
+    description:
+      Boolean to determine if to use amplifier gain-change
+      zero-cross.
+    type: boolean
+
+  cirrus,audio-channel:
+    description:
+      Set location of audio signal on serial port.
+      0 = Data packet received on left I2S channel.
+      1 = Data packet received on right I2S channel.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1]
+
+  cirrus,advisory-channel:
+    description:
+      Set location of advisory signal on serial port.
+      0 = Data packet received on left I2S channel.
+      1 = Data packet received on right I2S channel.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1]
+
+  cirrus,sp-drv-strength:
+    description:
+      Value for setting the serial port drive strength.
+      0 = 1x (default), 1 = 0.5x.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1]
+    default: 0
+
+  cirrus,sp-drv-unused:
+    description:
+      Determines how unused slots should be driven on the
+      serial port. 0 = Hi-Z, 2 = drive 0s (default), 3 = drive 1s.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 2, 3]
+    default: 2
+
+  cirrus,classh-internal-algo:
+    $ref: "#/$defs/classh-config"
+
+  cirrus,monitor-signal-format:
+    $ref: "#/$defs/monitor-config"
+
+$defs:
+  classh-config:
+    description:
+      Sub-node for the internal Class H algorithm. If not used,
+      the device manages the ClassH algorithm internally.
+    type: object
+    additionalProperties: false
+
+    properties:
+      cirrus,classh-bst-overide:
+        description: Boolean to override boost control
+        type: boolean
+
+      cirrus,classh-bst-max-limit:
+        description: Class H boost maximum limit
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 1
+
+      cirrus,classh-mem-depth:
+        description: Class H memory depth
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 1
+
+      cirrus,classh-headroom:
+        description: Class H headroom control
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 63
+
+      cirrus,classh-release-rate:
+        description: Class H release rate
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 255
+
+      cirrus,classh-wk-fet-disable:
+        description: Class H weak FET drive disable
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 1
+
+      cirrus,classh-wk-fet-delay:
+        description: Class H weak FET drive delay
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 7
+
+      cirrus,classh-wk-fet-thld:
+        description: Class H weak FET drive threshold
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 15
+
+      cirrus,classh-vpch-auto:
+        description: Class H VP control automatic mode
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 1
+
+      cirrus,classh-vpch-rate:
+        description: Class H VP control rate
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 3
+
+      cirrus,classh-vpch-man:
+        description: Class H VP control manual value
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 0
+        maximum: 31
+
+  monitor-config:
+    description:
+      Sub-node for the monitor signal formatting on the I2S port.
+      Each value contains settings for depth, location and frame.
+      If not used, the defaults for the 6 monitor signals are used.
+    type: object
+    additionalProperties: false
+
+    properties:
+      cirrus,imon:
+        description:
+          4 8-bit values to set depth, location, frame and ADC
+          scale of the IMON monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 4
+        maxItems: 4
+
+      cirrus,vmon:
+        description:
+          3 8-bit values to set depth, location and frame of the
+          VMON monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 3
+        maxItems: 3
+
+      cirrus,vpmon:
+        description:
+          3 8-bit values to set depth, location and frame of the
+          VPMON monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 3
+        maxItems: 3
+
+      cirrus,vbstmon:
+        description:
+          3 8-bit values to set depth, location and frame of the
+          VBSTMON monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 3
+        maxItems: 3
+
+      cirrus,vpbrstat:
+        description:
+          3 8-bit values to set depth, location and frame of the
+          VPBRSTAT monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 3
+        maxItems: 3
+
+      cirrus,zerofill:
+        description:
+          3 8-bit values to set depth, location and frame of the
+          ZEROFILL packet in the monitor signal.
+        $ref: /schemas/types.yaml#/definitions/uint8-array
+        minItems: 3
+        maxItems: 3
+
+required:
+  - compatible
+  - reg
+  - VA-supply
+  - VP-supply
+  - interrupts
+  - cirrus,boost-ind-nanohenry
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        audio-codec@40 {
+            compatible = "cirrus,cs35l35";
+            reg = <0x40>;
+            #sound-dai-cells = <0>;
+            VA-supply = <&dummy_vreg>;
+            VP-supply = <&dummy_vreg>;
+            reset-gpios = <&gpio0 54 GPIO_ACTIVE_HIGH>;
+            interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+            cirrus,boost-ind-nanohenry = <1000>;
+            cirrus,boost-ctl-millivolt = <9000>;
+            cirrus,boost-pdn-fet-on;
+            cirrus,stereo-config;
+            cirrus,audio-channel = <0>;
+            cirrus,advisory-channel = <1>;
+            cirrus,shared-boost;
+
+            cirrus,classh-internal-algo {
+                cirrus,classh-bst-overide;
+                cirrus,classh-bst-max-limit = <0x01>;
+                cirrus,classh-mem-depth = <0x01>;
+                cirrus,classh-headroom = <0x0b>;
+                cirrus,classh-release-rate = <0x08>;
+                cirrus,classh-wk-fet-disable = <0x01>;
+                cirrus,classh-wk-fet-delay = <0x04>;
+                cirrus,classh-wk-fet-thld = <0x01>;
+                cirrus,classh-vpch-auto = <0x01>;
+                cirrus,classh-vpch-rate = <0x02>;
+                cirrus,classh-vpch-man = <0x05>;
+            };
+
+            cirrus,monitor-signal-format {
+                cirrus,imon = /bits/ 8 <0x03 0x00 0x01 0x00>;
+                cirrus,vmon = /bits/ 8 <0x03 0x00 0x00>;
+                cirrus,vpmon = /bits/ 8 <0x03 0x04 0x00>;
+                cirrus,vbstmon = /bits/ 8 <0x03 0x04 0x01>;
+                cirrus,vpbrstat = /bits/ 8 <0x00 0x04 0x00>;
+                cirrus,zerofill = /bits/ 8 <0x00 0x00 0x00>;
+            };
+        };
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/sound/cs35l35.txt b/Documentation/devicetree/bindings/sound/cs35l35.txt
deleted file mode 100644
index e84f30c5c..000000000
--- a/Documentation/devicetree/bindings/sound/cs35l35.txt
+++ /dev/null
@@ -1,181 +0,0 @@
-CS35L35 Boosted Speaker Amplifier
-
-Required properties:
-
-  - compatible : "cirrus,cs35l35"
-
-  - reg : the I2C address of the device for I2C
-
-  - VA-supply, VP-supply : power supplies for the device,
-    as covered in
-    Documentation/devicetree/bindings/regulator/regulator.txt.
-
-  - interrupts : IRQ line info CS35L35.
-    (See Documentation/devicetree/bindings/interrupt-controller/interrupts.txt
-    for further information relating to interrupt properties)
-
- - cirrus,boost-ind-nanohenry: Inductor value for boost converter. The value is
-    in nH and they can be values of 1000nH, 1200nH, 1500nH, and 2200nH.
-
-Optional properties:
-  - reset-gpios : gpio used to reset the amplifier
-
-  - cirrus,stereo-config : Boolean to determine if there are 2 AMPs for a
-  Stereo configuration
-
-  - cirrus,audio-channel : Set Location of Audio Signal on Serial Port
-  0 = Data Packet received on Left I2S Channel
-  1 = Data Packet received on Right I2S Channel
-
-  - cirrus,advisory-channel : Set Location of Advisory Signal on Serial Port
-  0 = Data Packet received on Left I2S Channel
-  1 = Data Packet received on Right I2S Channel
-
-  - cirrus,shared-boost : Boolean to enable ClassH tracking of Advisory Signal
-  if 2 Devices share Boost BST_CTL
-
-  - cirrus,external-boost : Boolean to specify the device is using an external
-  boost supply, note that sharing a boost from another cs35l35 would constitute
-  using an external supply for the slave device
-
-  - cirrus,sp-drv-strength : Value for setting the Serial Port drive strength
-  Table 3-10 of the datasheet lists drive-strength specifications
-  0 = 1x (Default)
-  1 = .5x
-  - cirrus,sp-drv-unused : Determines how unused slots should be driven on the
-  Serial Port.
-  0 - Hi-Z
-  2 - Drive 0's (Default)
-  3 - Drive 1's
-
-  - cirrus,bst-pdn-fet-on : Boolean to determine if the Boost PDN control
-  powers down with a rectification FET On or Off. If VSPK is supplied
-  externally then FET is off.
-
-  - cirrus,boost-ctl-millivolt : Boost Voltage Value.  Configures the boost
-    converter's output voltage in mV. The range is from 2600mV to 9000mV with
-    increments of 100mV.
-    (Default) VP
-
-  - cirrus,boost-peak-milliamp : Boost-converter peak current limit in mA.
-  Configures the peak current by monitoring the current through the boost FET.
-  Range starts at 1680mA and goes to a maximum of 4480mA with increments of
-  110mA.
-  (Default) 2.46 Amps
-
-  - cirrus,amp-gain-zc : Boolean to determine if to use Amplifier gain-change
-  zero-cross
-
-Optional H/G Algorithm sub-node:
-
-  The cs35l35 node can have a single "cirrus,classh-internal-algo" sub-node
-  that will disable automatic control of the internal H/G Algorithm.
-
-  It is strongly recommended that the Datasheet be referenced when adjusting
-  or using these Class H Algorithm controls over the internal Algorithm.
-  Serious damage can occur to the Device and surrounding components.
-
-  - cirrus,classh-internal-algo : Sub-node for the Internal Class H Algorithm
-  See Section 4.3 Internal Class H Algorithm in the Datasheet.
-  If not used, the device manages the ClassH Algorithm internally.
-
-Optional properties for the "cirrus,classh-internal-algo" Sub-node
-
-  Section 7.29 Class H Control
-  - cirrus,classh-bst-overide : Boolean
-  - cirrus,classh-bst-max-limit
-  - cirrus,classh-mem-depth
-
-  Section 7.30 Class H Headroom Control
-  - cirrus,classh-headroom
-
-  Section 7.31 Class H Release Rate
-  - cirrus,classh-release-rate
-
-  Section 7.32 Class H Weak FET Drive Control
-  - cirrus,classh-wk-fet-disable
-  - cirrus,classh-wk-fet-delay
-  - cirrus,classh-wk-fet-thld
-
-  Section 7.34 Class H VP Control
-  - cirrus,classh-vpch-auto
-  - cirrus,classh-vpch-rate
-  - cirrus,classh-vpch-man
-
-Optional Monitor Signal Format sub-node:
-
-  The cs35l35 node can have a single "cirrus,monitor-signal-format" sub-node
-  for adjusting the Depth, Location and Frame of the Monitoring Signals
-  for Algorithms.
-
-  See Sections 4.8.2 through 4.8.4 Serial-Port Control in the Datasheet
-
-  -cirrus,monitor-signal-format : Sub-node for the Monitor Signaling Formatting
-  on the I2S Port. Each of the 3 8 bit values in the array contain the settings
-  for depth, location, and frame.
-
-  If not used, the defaults for the 6 monitor signals is used.
-
-  Sections 7.44 - 7.53 lists values for the depth, location, and frame
-  for each monitoring signal.
-
-  - cirrus,imon : 4 8 bit values to set the depth, location, frame and ADC
-  scale of the IMON monitor signal.
-
-  - cirrus,vmon : 3 8 bit values to set the depth, location, and frame
-  of the VMON monitor signal.
-
-  - cirrus,vpmon : 3 8 bit values to set the depth, location, and frame
-  of the VPMON monitor signal.
-
-  - cirrus,vbstmon : 3 8 bit values to set the depth, location, and frame
-  of the VBSTMON monitor signal
-
-  - cirrus,vpbrstat : 3 8 bit values to set the depth, location, and frame
-  of the VPBRSTAT monitor signal
-
-  - cirrus,zerofill : 3 8 bit values to set the depth, location, and frame\
-  of the ZEROFILL packet in the monitor signal
-
-Example:
-
-cs35l35: cs35l35@20 {
-	compatible = "cirrus,cs35l35";
-	reg = <0x20>;
-	VA-supply = <&dummy_vreg>;
-	VP-supply = <&dummy_vreg>;
-	reset-gpios = <&axi_gpio 54 0>;
-	interrupt-parent = <&gpio8>;
-	interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
-	cirrus,boost-ctl-millivolt = <9000>;
-
-	cirrus,stereo-config;
-	cirrus,audio-channel = <0x00>;
-	cirrus,advisory-channel = <0x01>;
-	cirrus,shared-boost;
-
-	cirrus,classh-internal-algo {
-		cirrus,classh-bst-overide;
-		cirrus,classh-bst-max-limit = <0x01>;
-		cirrus,classh-mem-depth = <0x01>;
-		cirrus,classh-release-rate = <0x08>;
-		cirrus,classh-headroom-millivolt = <0x0B>;
-		cirrus,classh-wk-fet-disable = <0x01>;
-		cirrus,classh-wk-fet-delay = <0x04>;
-		cirrus,classh-wk-fet-thld = <0x01>;
-		cirrus,classh-vpch-auto = <0x01>;
-		cirrus,classh-vpch-rate = <0x02>;
-		cirrus,classh-vpch-man = <0x05>;
-	};
-
-	/* Depth, Location, Frame */
-	cirrus,monitor-signal-format {
-		cirrus,imon = /bits/ 8 <0x03 0x00 0x01>;
-		cirrus,vmon = /bits/ 8 <0x03 0x00 0x00>;
-		cirrus,vpmon = /bits/ 8 <0x03 0x04 0x00>;
-		cirrus,vbstmon = /bits/ 8 <0x03 0x04 0x01>;
-		cirrus,vpbrstat = /bits/ 8 <0x00 0x04 0x00>;
-		cirrus,zerofill = /bits/ 8 <0x00 0x00 0x00>;
-	};
-
-};

-- 
2.56.1


