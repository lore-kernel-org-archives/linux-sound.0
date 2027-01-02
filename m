Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798878743;
	b=PALEYeIYsl85AsibiCGgidSxNCPRt09v3nJz7JQ1WJ6KZQk1i8/RdnmXlqZYB+NT1odg
	 KR9M1hwdxOuBaYmYP3ZXIuATNl0d7RxsQ+ToC4K+SdfcH6H6S9YajkdHcoW+1jwAtsuZq
	 7NOUtBzUTYEoUkl8Imz11WXmWwES/yuJldnO/f4r3SzwL95SSXrLGcbKJOmPFi1Z+q3A7
	 GiHr+BVkvlVDYJbC7ETa5goi6okkmugB30J4HlvpDNqJXgjSaLBV4A8X3Gdypw+N4a5vP
	 jMCDoiOjLo76ekxQD0mH6yI+FXaD79RFH+Y4a3cu/95tFPVavLKKEkQqWTS2pHcvJGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v27eINQyrEin6J/b6XdZF/QYuop9fyJ3ELYWEexHpZ4=;
	b=rPDp9xuw+3vNew+egprkztWbGyEqS1PADyX0x6zNX9CKgXuH+QAw1AxJMeKKNPPSj7Vd
	 ooHH0Sj2mMh9TGe3If9Q2kF4V45w91lWvzf1YAA5ZbQ3H2nnHOhGb1AD5BW5db6jfPA9h
	 eDMEMmKH5kHk1DHHzqk26HGMH4+LhuT+olt/7+JQN7Qm65WEvlA00NwQxByVk9vWr3rYO
	 v+rK48VyF+w4v4ckDZdYraCzt6EYTT/FBLKwxSCaCBFtnL61Eu4iKg1pqLA+IUomV8lVg
	 0UIZZrQ0hcR4ZQesSkR7B5yReKHzEaqT2K03AebEVr8dOPFcoAqbioeSivgWAhfoYrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUiuxP5+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84D8606A688;
	Sat,  2 Jan 2027 08:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUiuxP5+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798878743;
	b=Q6DuLjI9JEv9aoSDYttFJ0QrD1+qe8fd3/hWL8XBiHkMGQbNIVORuCUWvSuz+PqGBBWc
	 poNXIgffM6Y2P+GimAt4n9Jp102aQSOskf8WsGoQtj4kJmgwi3zk5u2qrJJcdatVg+oVd
	 57ESUHnlmY78adyG1jgcaxWGAwmdLoK4DQcDcqFDwnThMNU0WbzzVYAaJURwz77if5y3n
	 zzyQYvua7M/jtMDgwDhwMcWOsuCAW8P9zhTxZSQRJplPLzLhnp5K4Z6SicidZO2VeXnDs
	 FTWLS/EFIfCngundkJbcXIzIW+kATTL2qhstOm7rTzEuZjTY5gAIGoBTGd1xHEns99g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798878743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v27eINQyrEin6J/b6XdZF/QYuop9fyJ3ELYWEexHpZ4=;
	b=wylXPrEgX5HfxhPCSxmGEKiDrQ0Bn8B4bTFkpANQydJN6dKE6pgYKD0oBAKFgtqbTbdj
	 yml6Laj15u56DMetP9MurzGMGxKdjomUUPGrR+vPbbYhuVupjobPp/zPcsVtc/AimxiU9
	 W/0uG+AFYRX9Qs16lFRp9aO29ehTmrmwlDqG9/7Hkl/kqauW8MGho8SwOQebIMb1qtbS9
	 irCGtk2bBqwlurOGYYeeMUnC1usRDl0yEDOCRbLwf0RPajL+X1OjSm7Oj8kFLtBgXF3sJ
	 ajGSUSy2rCjGQ56ICAwNsme5Wv97CWWvNQo9oTpUuaSQ8zyD3/wj5+icT+z0xNm7m7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF56A1F000C4;
	Sat,  2 Jan 2027 08:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878743;
	bh=v27eINQyrEin6J/b6XdZF/QYuop9fyJ3ELYWEexHpZ4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kUiuxP5+MEzHk3mqSeIK9omyrD784i9rxbI9C3sU87+OP6IetkO/C+n547+tJ3Rr7
	 XE3QmQvO5yncJq074zuehGJj+2wqya/urS0czuW0KZhR7qD6/lhIdkYuzQn6BjhLAh
	 s1WACKTikqyBIEbXsvXjl8M5bhPDbFslNmhHONO3a5CfAPXHcwvxgQ8MAfMWFYKMu4
	 V7vAt4LIaLRkuYYbsIewZHSlBvmJK9cCFQSt1K4pDEzXcgq4ZJB+fe3O4w+kIPlFQk
	 GqYKnTby0fCggd96h1SrXfnR6+k7EBi9e2cI6HzxAkdrVAOfS0L3jWeH8MZFxSP0md
	 LND4HoeKSk39w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 514C8594E6;
	Sat,  2 Jan 2027 08:32:22 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 03:32:20 -0500
Subject: [PATCH v2] ASoC: dt-bindings: nxp,uda1334: convert to DT schema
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
Message-Id: <20270102-dt-yaml-uda1334-v2-1-1d7b1b089c2f@mailum.com>
X-B4-Tracking: v=1; b=H4sIABO2OGsC/3WNQQ6CMBBFr0Jm7ZhOERFX3sOwaNpBJqFgWmgkh
 Ltb2bt8L/nvbxA5CEe4FxsEThJlGjPoUwG2N+OLUVxm0ErXipRGN+Nq/ICLM1SWF7RUXitbdTU
 3BvLqHbiTz1F8tpl7ifMU1uMg0c/+byVCwqZyTMSWbto+vJFh8Wc7eWj3ff8CtCCJhK8AAAA=
X-Change-ID: 20270102-dt-yaml-uda1334-c1365c5f7e9a
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Andra Danciu <andradanciu1997@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798878741; l=3106;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=FpfZtfKCNLugridzJ061A88+Jr6hVbdwjTQqVqY++l0=;
 b=URK45b3F3H6LdrgboOOmEgEtSCTcXcbHls028YcTOWGBQ6HwT2q827H4xxKCE9oosA5/hHz5p
 PT46KRfygxxDkMArGtqQRxpxyg95nuF+/kpfdYzKbkVGiMCt8Xnf4yf
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Rewrite the UDA1334 audio CODEC binding from plain text to YAML schema
so dt_binding_check can validate it automatically instead of relying on
manual reading.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
Changes in v2:
- Use unevaluatedProperties: false instead of additionalProperties: false
  so properties inherited via dai-common.yaml (such as sound-name-prefix)
  are permitted.
- Link to v1: https://lore.kernel.org/r/20270102-dt-yaml-uda1334-v1-1-95de11ec182c@mailum.com
---
 .../devicetree/bindings/sound/nxp,uda1334.yaml     | 49 ++++++++++++++++++++++
 .../devicetree/bindings/sound/uda1334.txt          | 17 --------
 2 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml b/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5f5556d13f73f49a10fe17e1602c921cc713251f
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml
@@ -0,0 +1,49 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/nxp,uda1334.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP UDA1334 Audio CODEC
+
+maintainers:
+  - Andra Danciu <andradanciu1997@gmail.com>
+
+description:
+  The NXP UDA1334 is a low-power audio DAC controlled via simple GPIO pins
+  for mute and de-emphasis settings.
+
+properties:
+  compatible:
+    const: nxp,uda1334
+
+  nxp,mute-gpios:
+    description: GPIO specifier for the MUTE pin.
+    maxItems: 1
+
+  nxp,deemph-gpios:
+    description: GPIO specifier for the De-emphasis pin.
+    maxItems: 1
+
+  "#sound-dai-cells":
+    const: 0
+
+required:
+  - compatible
+  - nxp,mute-gpios
+  - nxp,deemph-gpios
+
+allOf:
+  - $ref: dai-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    audio-codec {
+        compatible = "nxp,uda1334";
+        nxp,mute-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
+        nxp,deemph-gpios = <&gpio3 3 GPIO_ACTIVE_LOW>;
+    };
diff --git a/Documentation/devicetree/bindings/sound/uda1334.txt b/Documentation/devicetree/bindings/sound/uda1334.txt
deleted file mode 100644
index f64071b25e8d271f764cd6c419bc21085ea3766c..0000000000000000000000000000000000000000
--- a/Documentation/devicetree/bindings/sound/uda1334.txt
+++ /dev/null
@@ -1,17 +0,0 @@
-UDA1334 audio CODEC
-
-This device uses simple GPIO pins for controlling codec settings.
-
-Required properties:
-
-  - compatible : "nxp,uda1334"
-  - nxp,mute-gpios: a GPIO spec for the MUTE pin.
-  - nxp,deemph-gpios: a GPIO spec for the De-emphasis pin
-
-Example:
-
-uda1334: audio-codec {
-	compatible = "nxp,uda1334";
-	nxp,mute-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
-	nxp,deemph-gpios = <&gpio3 3 GPIO_ACTIVE_LOW>;
-};

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-dt-yaml-uda1334-c1365c5f7e9a

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


