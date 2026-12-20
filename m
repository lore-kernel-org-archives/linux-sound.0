Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778456;
	b=1giPmLuZNkrrARUHXooDLT0IIJRibwdg15Jl9erX6w47c91z9eGJQLHt5yf8QImI3eTP
	 4X6GPU4GSL5LTR7TP8lcTjMBw/8X24RyIyFrTUQNg8+9INVZ/G2Fwl4IHSa63DTrBiooh
	 8l+sStQJkl6g3aD0zZlbN5b9bjzkHWrmbB1MmZzQRcZTAaLAjK2Zvt85qk3L5fUw8vZai
	 t0ZyKnFNXv1HVF2qZbsYl37E+CqjWx3oJScbJeEudALWt8szM04cem4tR+v6XlkBQz1r7
	 r5dNcDnNJXOMLsq8WdZ6AlAN6ow074bmyqP8h/Mek6zQTlbQJoGpz1ute7jpigguyUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	b=d5OY1IoSzxQ1JQfjiQRmqz220icn8mSdtvT0iY38X4tjf6TGF1QD7C5UpnpTmz+pLd0C
	 /R8xbpQJ25aOAZqRQ+q730xjHuZyr4idScI70RrXUPHJarglvnx6M2WocmmOqEdtE5sdw
	 RU3QhMZ/t/IAO2MksTSKSa9Ve23ddDQ4aWVpDSMfY1iO9opp3Do+ZaBM6xHKoq98Cd6QS
	 /psz8jAyy1guiGcCm5+Lbl5rfvrpdt1VX6rmE5sQrDyaUxLskqSTiihfRo9Vmp2Ui1HlN
	 pklj1CR4cpIzTOtCi2nLDLOf8xihY5upRD1G1YuLOYFloxQMBZQtDr6b+2Y980X1NnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfWVhhmC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD49E606A68D;
	Sun, 20 Dec 2026 14:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfWVhhmC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778456;
	b=nhO6AzBxS8JBp/vam7Z2nVNYEqlEHIRuKeP6wKOMUax5AlOo3uUXvSfhERgXp47MUJ7L
	 fgRO+dB3hz+QyAfnejaZ65koiHxOcdu7J0hPywBVfLELyRPvR5IlHWhvfZw4riyLabPGH
	 grkKluaHGDthMr+c+tkoWQImYhsNS3zfMbcEUCstYZ6P8Nb0nDbPXV7rMuYLnbvIDw3bR
	 pZ/tfVWXVnJf+odX5ksVrnUDRuTNNSW7SdnwOE46G5xQLQ1RKtxxkY0aA33fpQMCBmjn3
	 jcegAOsFKCzocyeN+5H4ooUsf7sS8RuF/QRSr96iZmXf4aES1BPjEEzot47YbKXxC8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	b=M8T9CqSdSh3SczTOvD2pTzcZiafGkwx5sVR01eVHZ8WWDLrxna8oOsU3KkhKfp7RoIGC
	 9FsSObkdgWwYNEakmXq0iNvx/WbCw10faeB6mCnP6u9D1nDNwDnUb3tBQwtmCddwLmpPH
	 UBw6WtMul3bf5/QWkOyMqqAyH/cuf/RZVSIUV+FK8C1wxqiWBP4qNihKC2VyfeIy61zwh
	 NxBjwc3OIRgcWKqRi0NhHk2IR8AeWks739bpbi+tYx5mQ9B5dyXykJq5ZN0/yRKGOGXNE
	 GrwEQ1f3/NscHsTFPrFLhdDLhta5UI9gcuQExFP79DQY6clwtYHC6speMjCyQcfdbKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDDEF1F000DC;
	Sun, 20 Dec 2026 14:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778456;
	bh=d4icGlNwAMVi45/nMc6oSUFLclHrFQkxGhGm115GEpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jfWVhhmCZuwi6jiCzYKPjzxhyp6lLWncuqSQCR1vzSmSPOwI8gEsdBkxsPjiFJ/RA
	 j7MC9cqPaPUbMTknsRzDiBMYpTjZQ7jBLk7trJFDb77ArT88gA0T8yxJqDGPGfcOlw
	 sxUQPVkwGqqd2tfjC3aYT2rUeNPAyIRfaPcefUW4DozZRFaXTAcZOtvYerCMK+//MJ
	 P3bQOLSQ9uk3PPUU++tAfRmXArdvd+cmr4GFT7OjzfHpdpkiBMAvqoqvr0IkYsg1XK
	 eC0IhwBFxWhfYckWnAga4mPVB392etadfUmnPe6Dh9+2vRAixdPVm+be17XnYuHev3
	 ghdAhrlz5sZFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A5DA55D02;
	Sun, 20 Dec 2026 14:54:15 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:14 +0000
Subject: [PATCH v2 1/2] ASoC: dt-bindings: maxim,max98505: Describe the
 speaker amplifier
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
Message-Id: <20261220-asoc-max98505-v2-1-a411258c5f93@gmail.com>
References: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
In-Reply-To: <20261220-asoc-max98505-v2-0-a411258c5f93@gmail.com>
To: broonie@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 lgirdwood@gmail.com, robh@kernel.org
Cc: perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778453; l=2137;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=gJWKI24g0X6OjaVTduGrojfdPJlQ9T0OAZUaM/Mvb5A=;
 b=GAPLDBWQvqK/unrz8fZcpIrrvC/fn8QskeW6Q5bDUvPa4cq9VdELXFHmOYFIQcjwpeMZbWpWq
 AEv2c3mH1JPBLRuPpxJjlh5mB+o1vJRynpI6+bjnq4aP5ke5VGXbgS4
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Describe the MAX98505 mono amplifier, its supplies, interrupt and
optional external reference clock. Boards using the serial bit clock
do not need to provide MCLK.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/sound/maxim,max98505.yaml  | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/maxim,max98505.yaml b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
new file mode 100644
index 0000000..f25e1ab
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/maxim,max98505.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/maxim,max98505.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Maxim Integrated MAX98505 Class-D speaker amplifier
+
+maintainers:
+  - Jiang Tianyou <jiangtianyou189@gmail.com>
+
+description:
+  Maxim Integrated MAX98505 is an I2C-controlled Class-D mono speaker
+  amplifier with an integrated boost converter. A single digital audio
+  interface receives stereo samples for the mono output.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: maxim,max98505
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Optional external MCLK input. BCLK can be used instead.
+
+  vbat-supply:
+    description: Battery supply for the boost converter.
+
+  dvdd-supply:
+    description: Digital supply.
+
+  pvdd-supply:
+    description: Power amplifier supply.
+
+  vioc-supply:
+    description: Digital interface supply.
+
+  interrupts:
+    maxItems: 1
+
+  "#sound-dai-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        amplifier@31 {
+            compatible = "maxim,max98505";
+            reg = <0x31>;
+            #sound-dai-cells = <0>;
+        };
+    };

-- 
2.56.1


