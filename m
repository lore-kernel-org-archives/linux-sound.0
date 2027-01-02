Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798878139;
	b=vBFr1crlVmZrm2TuEG1bpCZseeXHBEdxPYlqBiqdTwi/6GwwV4B3mM1afRUKKpz3IbRs
	 nXiWvxrZ3yOvUqndrGlzo2vJ27lA2snx4vOOqdjA1KdwfMWRd0Pya80aUImgOjfvPHrCy
	 NsRdxf7J6fEgCSloHnGgJtu+XFzulerLydgnbMle+BS0F6wbczz8e1n3wu2DrClWRjmgp
	 uxezGKQnWyRwfiQtWMt9bDjnj/MKlTMFVIaG+kjzzTkoJkq8Pqq2O+B/7XrOSLmQK2grN
	 68BcNvAXdeIrCPdJAfflKNc4J57MhBVJ8t5QfyN1aykOuMVNp74RJsVOghXi2yl1U/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zCkLHNCSs6KTh/7NZpunu+N5MLu+g8I++N2F9Eeghu8=;
	b=goPTq/Wp4+A4+wRw2B2EoblCgc+8fSGlvSrvwpCZ/2qleyMVep6JlbJ4KMy/GuezIg5C
	 02V/RoIGdo9p/4xzzjcdUhB66J7tWMLyd+bb9x0AqnE8g59I1xEz4WClStxJHif8z2ZjN
	 BlbdVPLVnItwaGbFOhctLcTeJcKyRoKoa91upj8oR+01kbohyIuL2KeusHdI9bKKaxl/1
	 etPuCddC/ODycOdPPBR4H+HjH4BYXNRDd519p93rTxnvDxmgbL8opTaV5J4/d9jbmrYza
	 oXwArrq0Rid0bBtwNurJf0OGOvKqODPK1zWtxANEB7V2/itIG2CXPe2BwR7O+oiPk4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPFONaFP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54EE606A31F;
	Sat,  2 Jan 2027 08:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPFONaFP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798878139;
	b=AZA0lgzxa9UaH5EVfvOBGgkQzw02j8P+jD7LeTqR0x3Uk0wltfu982iAlc/Fje6v2HQG
	 QEc1PucRt4Ao0Bctm7Xtkp+qL96Eu69GIBkEGy1U5azDAPZfYzk6Dbli2k1vz8lXwI7pF
	 HwhNK3nPyu4dMSk1uQKP5/JjnK36fjRp8P+1NKp6Ax6bXSHMqfP06ZAJ1DRfDi+C43Uh7
	 vPhUjoiVfLUwhSJhFdroiMnXUy+aQqVCS5NvP5N1gHy/83xfqv9bXw80uy3ctIDEs8TDd
	 bqukj3DonOfPKpImtyJQldfybEjqlE5FN6L+r+DogjCXNtQi7TbCyWKAslo0bcHH1CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798878139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zCkLHNCSs6KTh/7NZpunu+N5MLu+g8I++N2F9Eeghu8=;
	b=PuUiXTxZG+vIOi4GaJQ2e4PjDq+enmb99Ty1d8xIsWCJ9+kXJW3EaXh2DgrASQnc+XlL
	 7ikWxvMU5g9gwH4LpAc2Uc4r/8CL8oh0AnYFVcVLaj5tpQ/gZd5t9V3mYglsRUFPM46ps
	 y0RSpD+Ft793n9gFFDV4NpvCKPrxF+RA7GRE4iQvAg/v+U1KdEN8l6+4IrPmh8UHFVtS6
	 LaktUxWqdviO322O2UEfSZ5laoHmr4x88daJwOKJobtktq2d9FEB4CRQO/h4MFZp+c9PO
	 ugydrb/1qbLFwL9zI7qnUHTb2RcMDIh6SwNMx4jrlnn/etHHeumNVEVcunNaKkIR0SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5CA91F000CA;
	Sat,  2 Jan 2027 08:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878139;
	bh=zCkLHNCSs6KTh/7NZpunu+N5MLu+g8I++N2F9Eeghu8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SPFONaFP6MsSP68q3nZ+M3jvyZ1iX4EPbI3ba7+Vv33TnhRWRtXk93dM+p0hTW4ZR
	 Ql1f4vu9OfzZ3jgodeQJcyVS7DmEOb/ZcehItAoU7vRzcKdquV5UU8yx4W1iCzypne
	 KhE91qhtkwawX4sTJkxpoEvQZt8Npm8aDCvK6jsPRcch+UO78K4R8sTzGoRGNj1gS3
	 Mo5E9t6yfRloiBBK6Zi9kFHtsHe5mYF5GAnZxV+hXJxLvZWu+2Ya3cReTQPSD8b67f
	 TjPZKhQCZrPuNZFmbbSQZZy8QrM0/QD/p4hJVNXmcbWebKpO1bGFRO6EaLI1etMLxS
	 gab7AhRDTPXiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21A52594DE;
	Sat,  2 Jan 2027 08:22:18 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 03:21:30 -0500
Subject: [PATCH] ASoC: dt-bindings: nxp,uda1334: convert to DT schema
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
Message-Id: <20270102-dt-yaml-uda1334-v1-1-95de11ec182c@mailum.com>
X-B4-Tracking: v=1; b=H4sIAImzOGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwMj3ZQS3crE3Bzd0pREQ2NjE91kQ2Mz02TTNPNUy0QloK6CotS0zAq
 widGxtbUAHB/pfGEAAAA=
X-Change-ID: 20270102-dt-yaml-uda1334-c1365c5f7e9a
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Andra Danciu <andradanciu1997@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798878137; l=2821;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=bEVpR6Sxhr30NTO44AFwMekFLhugripzJnNPIgv+N2U=;
 b=Cp1/1YtIdd9s+aZbwR98+HEHSzIOE2A6IgJ+f1GDejyKcixttC466Ar+78BZcA5ZDduQF7Kc0
 suf7xPn6MaHAtJc1FoCfc4rZHEfDfS+keieE2mteg1GCivM3ZZygmpG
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
 .../devicetree/bindings/sound/nxp,uda1334.yaml     | 49 ++++++++++++++++++++++
 .../devicetree/bindings/sound/uda1334.txt          | 17 --------
 2 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml b/Documentation/devicetree/bindings/sound/nxp,uda1334.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..25daa8ca6124b3bb725c203ee9f315e02b473ac6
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
+additionalProperties: false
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


