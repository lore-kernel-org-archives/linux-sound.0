Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712356;
	b=lzJP5RAQYYBSeJFpcvZG3LmJz/Rq+++bfVIUNnVF96Jx18khiYUHQzmVR8+U4mQgxyvV
	 209a3KWT4Uk5gDvou0KE9HaRkvkzAiCwbdQ/904lof7rJRRPTMpdjJZL/XrlvTiEcPWg5
	 eSi4CTssuFYDtExC+zcPtzvssy4BMJbUe0/dqlQUsxfDY/CKowl/TWkiOaBTmMZs/iGem
	 VpYiWVL265iOfwtH+0t2O77bM40IlVZKGta8Iaul/kYb0ATts60ruGcR5JhrtX0sDe0pS
	 nLfaDJbT0vDLIJUJwdX8aWyq5jW9Ne5eqVM6javMhydG74OiXKJnVauAPB3Vh5OJTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
	b=yV/nYQBSi61CTXnsYa07y1Q97RJTPufx0IniARIqlnV8eVqAX6rocPuu887C6C5LN3x3
	 K+qhxnbmamNHYaYiRHzmtXYXnnZkyPM2tksmb9V27OckTot/33ekH213iUkB7kDlfqLox
	 EO5hpzwwRZg9xcfEBNjDO0fkP1p9HcNlBKrzR5bEDhPVP7TGX7VhB9NSWAVnBWoioQ7Vo
	 c25TNI0DH7KljEXde6kiGlTmy3IjWiqjFVnBU6kXcCA6g3hh2Bl0/WM3pje4OjcGelLXY
	 clwCOAnripbRsE73LgXsNznKJExE3YmnSIAUW+llCA4jrEPimhwx7bOT3Y+cMWxs7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB0C606A681
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 20:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB0C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28100955e9.1
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712355; x=1798317155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=epIZUygGl5NZ3OSGsE53ZxXhXchlEXzyVgwngkYRLsXGdLqA+1aVS5rXvY+JVHKq+v
         NzwYtHq8wabQIQfglk4Oiv07/2gn2PT1AhrLTXDH7s1IpGuhXo/2guYksaIbTP50R1h2
         bCYwGc6mc9XpA90hIyS2blipsnrFRlD0xv6aTuu2MjZsCO02RyeT40f/FmcHj4j6cpuw
         Rp6fHn8WXwetNcR/llCbgc8MF8OT1Z70ILiA2tYIoR9pJYiQBjq/txPCbIfA3WVuylkW
         luzTJp4Xn+qYFZdn4KYxP7ODrYrfLN9aRCO4KqbTz0uEwI4SPxhxkdhe3h1cQGdEEzGN
         PW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712355; x=1798317155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=ArPEW9WHunHYhW23eNk5VVY5cvKb4ko6lZCchtwXKfk22TAIMDE6L7iiojRVQtUqDm
         l58LJmTzjbUARxfMqZBJT8pMn9++o86H5rQbE8Ere3GHyRxiLxH2gy4Xb+0OLoiNZI3D
         PCsSrpylW5cTyYMF78XbXjoNHWeb+0POrdhdtpznAYgjXTAbkoFFj663dIBEvKo2E00K
         zYENfjbnzpeQOWLaNk3270hgMaMSfE9DJ+6LEo0xqP8ZsbkPkpgB0r+sIGwBBdgQewKX
         rH7JCjJ6xEV+x4WvTPS6jYZs8jq9Ox4/JbYb7vj8OmoemQ6g3DF/ROKMZFELwTjhz00E
         1ViA==
X-Forwarded-Encrypted: i=1; AL+hErHekAlrZDYxKa5F8YHckcuh57kdhpG6RbJxWAMuUjwmH+3PmWLbLEW5q8DcV4+jblisItM72XMCkqiGDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGP02I1hLTe2VZ0GHiP4jVpAa/1Qpq1mjtDZB3URHj3wZQN8Rw1
	1b5GR4IJvfmoG3bvvkXD2RbcD7R1f/pDF8oiRsBwQp+KowYd+eZ3zbAJ
X-Gm-Gg: AZFdTZdRmNWvebCIdk9EoLgXnrlM1tCX6ubE063psqPcdnwtyd2xsXTiWdH8i0w7MPk
	w3zdCo12VzzQ0F5C+Z7tEpJN8zCYmISzLaY6UpRQK71vVHmEw0wVIMnqRhgdVlZxRYVa5DFrfGM
	ANRHgncjVGDGBGQ2ctXyzV2y2FICz82OteWwyL3MfQ6RVwmOivC9OB44TZqbLZzgT1w+/bxWHRR
	w6mByorzqKO6Vahvddv8mC0MEiL8xtUcQdCKu4sO+jGOpRRuoC6knkE7AvIFnE3FNtihEcmwHhz
	8H+xAOgH6oYxZ/BL/tKLX7NA15oDX0jtsXiI09VPqz+erMeklOLrya5n6G+OlSTXnDAY5gTLKNU
	JQNdWiE4jpHR0p/ntWZ1NXkE/aWppAUYnCFZOgtupOX4e7JxZc335pfmn2L68gldYKCTMPOQeBr
	CWHY5az1Xd4pJwgw7KYA0Qwpvvrkkk20Wi2rOU+slc3ryo7ZtUG8Rmgjf7o5k5w1IHqcnYrftgN
	YPo6RmlU+W8wVkbqK2/ihbkZONTp2eLK4OxFB/C7KInkepJBJUyzbaWegq03rTwQPaURkr2A04P
	1Q3WoDjCUYvfHWA90T8E4k+XhyDRTq58FBC6R8DbXG+p9NeePwZOdjYEGSb9iA2u7cbglnrxMRZ
	U6o69e2mHPfqp0RtaB+gWQO9lzYSHX1brQIbazInM2hY=
X-Received: by 2002:a05:600c:474e:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdb254e359mr48938425e9.17.1797712354882;
        Sat, 19 Dec 2026 12:32:34 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Date: Sat, 19 Dec 2026 21:32:04 +0100
Message-ID: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
own playback and capture FIFOs, serviced by the DMA controller, two DACs
feeding a stereo headphone amplifier and a mono line output, and two ADCs
with differential microphone inputs.

Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The line
output can be wired single-ended or as a differential pair, which is
described by a property.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
new file mode 100644
index 0000000000000..a4e0aa56a3eb5
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A100 Audio Codec
+
+maintainers:
+  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
+
+description:
+  The audio codec embedded in the Allwinner A100 and A133 SoCs. It contains
+  the playback and capture FIFOs as well as two DACs, two ADCs, a headphone
+  amplifier, a line output and two microphone inputs.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun50i-a100-codec
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: DAC module clock
+      - description: ADC module clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: dac
+      - const: adc
+
+  resets:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: RX DMA channel
+      - description: TX DMA channel
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+  "#sound-dai-cells":
+    const: 1
+    description:
+      The cell selects the DAI, 0 for the FIFO interface and 1 for the
+      analog codec.
+
+  avcc-supply:
+    description: Analog supply
+
+  cpvin-supply:
+    description: Headphone amplifier charge pump supply
+
+  allwinner,lineout-differential:
+    type: boolean
+    description:
+      The line output is wired as a differential pair (LINEOUTLP and
+      LINEOUTLN) instead of single-ended.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - dmas
+  - dma-names
+  - "#sound-dai-cells"
+  - avcc-supply
+  - cpvin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun50i-a100-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun50i-a100-ccu.h>
+
+    codec: codec@5096000 {
+        compatible = "allwinner,sun50i-a100-codec";
+        reg = <0x05096000 0x330>;
+        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+                 <&ccu CLK_AUDIO_DAC>,
+                 <&ccu CLK_AUDIO_ADC>;
+        clock-names = "bus", "dac", "adc";
+        resets = <&ccu RST_BUS_AUDIO_CODEC>;
+        dmas = <&dma 7>, <&dma 7>;
+        dma-names = "rx", "tx";
+        #sound-dai-cells = <1>;
+        avcc-supply = <&reg_aldo1>;
+        cpvin-supply = <&reg_eldo1>;
+    };
+
+    sound {
+        compatible = "simple-audio-card";
+        simple-audio-card,name = "sun50i-a100-audio";
+        simple-audio-card,widgets = "Headphone", "Headphone Jack";
+        simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+                                    "Headphone Jack", "HPOUTR";
+
+        simple-audio-card,cpu {
+            sound-dai = <&codec 0>;
+        };
+
+        simple-audio-card,codec {
+            sound-dai = <&codec 1>;
+        };
+    };
+...
-- 
2.56.1

