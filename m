Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419793;
	b=BkxbZA7oeRTD8GFXlK6y9uQrJ9jKENIee350Iyx5KjyQsPhO3mqyD4awkzRXkd0TVDQp
	 UgfCH66yfCSMvC/Dc0yGJKmkbx6jrt7kYEHiO8LCz7Yo1XimJG+govzDbTB6lwoNEFErL
	 K4cQY2W9UCRZk+JVxM/jh3AghxvI3AVj7Se1lUI3Zx+IAewEUAS3W8HzZArcJ9Y5tVsSl
	 1tALHPH+3H0dTTzpOWUW1bkZvQrKNNxG8oy3lHPpRWFwG0ePFaIqs//uEMvL8Y0FSOFKj
	 vjG2AGAXfVsSOOAAfYcDccPWBjgDHhfxl6nIjBCtv9s2q2Vec36854a0tthiuPnXLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
	b=DOZ67vEdj3F0gqZ0g/5divfEct6geXG1CGqrUwidAkwZlIdV9k9XnQtbcqOxrOmnLAaq
	 2wF+CofpvDChntbUhTtWJ1JQEz5r/rnmoi3kLL8m7LbBhGYLaVGjcBfDZ46E1MzsFbGQG
	 nNVaEZ7ldvWV2xrNbzCw0pUYEBb7fNibVGfD7JPeACyNeVuYW3pziDJKDrii+kg+5DU0D
	 UiA6ruyCXZLKIeKrnaBI5l1GdLsHGpGXcA8pJi5ClIy3m+nePy+g/ggYy2SlAckcVIwWB
	 2QQIjMkH+TuaR0LpDaaxY7Z2QUmxEuv5qZHxvEM2AX57Oc6NKgEATUAVK7ikeVC9xRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD05606A329
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD05606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1326282f8f.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419791; x=1798024591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=T7ZefJ4vrLgMZ3X6XiKx8RATiHBCd0n6xT3BLPWtAX6VvlNrledMv7dGoV0OyhG4Ya
         bvL3gh+WbYKJIBiYMOgH/OpSn85E9QGv585eec+yP/g4h7dVFf/HtzfJemJ38q7V1Qgy
         Dq4qEX3aw+EOM4ClYH35YptE5u06yArob69G6hRH1WYEthCzUCQ6xlT94ULAPKNhNPIb
         njPJMo2a7BPat64gw7nai6dQEC5q05OInNrAy+rev4Uq1ctrBmkRqSt1OtAyet+/1703
         fbNtm38xtSGvloGAQfypL40UuEN0MrqG+dVy+l6oujvgTwKETfz7jF8P4lXWJKDFBOWS
         JH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419791; x=1798024591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=cU7ukn40q6s5J4ROY1gouj3YFbAJD8NOuvLSRfeDBxtAqWTM5VfH7jcAMT8cCYyCCy
         XEnDVgivPXdRBdvqyIrfr8qZUbyfYr6Z2R+nlrrPUj+wMXjEJdT9NkjtvYDqjKG726Dx
         brWjOPXfFkJrVgQd0OZy4brJKlrzBL4NncSP67cC9OQe714lrvM2hyIR2OObtSryorJm
         hUGR/Tdqi/8EL3UbCU7gA+96UyZOsgyyj8/CQBk9wOqM8GnkfF1WsYOi7Kkq+nRwYEYk
         iIX/7AXuTOzPLzOi5gk4VvJ4hNVilH+6wTeBhC0uyhishBUDq3kSTdDeO5i92ldLY8oI
         PDvQ==
X-Gm-Message-State: AB4q+uH0QGXVGWpVwLyaigyl8uf/3PQqV3cP8ZzR7U/9yCU0NPPUibck
	diMJc4XSxgJ4aMA2AYWNy1N1/uSNvTV9//TpeKFfbIGXg2eriZy2ssj+0ThmPNFmJsQ=
X-Gm-Gg: AZFdTZcXhzGy8ZcYE2hyNAXCyZe1VnFWS8QWRfLLWwZsQzxKm3wJhpeE3ajjfKZmd4S
	NEEzMTWvFnxDYCBNpYOuM/KVnTjtdMLRQG4sSmfof/rcPnzMWLRuzTotvb40iYUABHk0cs3u7fi
	rj6A5xxCyYV4CtYLhWWJ0b8GMdl9IMvYUIxnpMn35xbHEtCfrcVDPjM2BNfzCTREd6mND2AA76C
	c/UFeXpnMCnT4KbNqW5/kgYDjRpJZYwYDN4E7SBu3u0/QTuRh+cmb3WmqieKb13GCprQAlN8bSV
	/v+hnKKYnfeDFy3mTIo58j6MY2Pv8B2rbQ2oM6b0UjPyxjfRtMXYjm/W6/9vv/uAuMHGlQjQcUC
	UPSbyhBOcdKLSbq/FctKraUewljF0F+uqVNAisyttZNyX2ZjtPJEZztUWnpUKC44XWnLm9EjjA2
	JcH7kSNhvqhA3wXIRU3qpL/Elii7OYRygtBa+BJarTXI220sbiYkOIAO43f4Qz+4e/MTUjQqr1s
	9HBTyibPbSaea2RuDuxlHueaHv+Cmn+Rx0Yl2eY5dkb7ZNBw9njCvopoNgdSeYvpWRSS4IuZ9or
	fdxSZYA+i7OxPfb3uYqP5HyTZzd02EN/RpGHrzTuofPq+YE=
X-Received: by 2002:a05:6000:288b:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ea5d283219mr3795984f8f.30.1797419791217;
        Wed, 16 Dec 2026 03:16:31 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:30 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:19 +0100
Subject: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3684; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=ARkz2qe14kdTUIl8XiIJtusjVMgWCLZJUnJgvRR70lQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzumdyCjOfvJV07/2j2raqd91+UzI/ay/R3wdsLD
 ccb72xf1VHKwiDGxSArpsjCMv3e74JStYfGCScLYOawMoEMYeDiFICJzDvByNBi+4bxALPG34o9
 P/J++jcHThZqafbcKeYtvS5r5d7kOX6MDL+c98wT7zKf8/s/x7F5UnsmKHJ9t7G/YFG71zVP7rd
 IETMA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

AUDIN provides I2S audio input support to the Meson GXBB and GXL SoCs.

The AUDIN block on GXL is identical to the GXBB one, so "amlogic,gxl-audin"
uses "amlogic,gxbb-audin" as fallback; the SoC-specific compatible is
added so that differences can be handled later if any are found.

Add also a header defining the indexes of the AUDIN DAIs selected through
the sound-dai cell (FIFOs and PCM IN/OUT).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Note for Krzysztof: I kept your 'Reviewed-by' because since the last time
you reviewed (in v4) the interface is basically unchanged:
- I extended the AUDIN register range to 1KB based on an offline
  discussion with Amlogic engineers.
- I added an header file for the DAIs.

However if you deem that you want to take another look please let me know
and I will remove the 'Reviewed-by' tag.
---
 .../bindings/sound/amlogic,gxbb-audin.yaml         | 69 ++++++++++++++++++++++
 include/dt-bindings/sound/meson-audin.h            | 11 ++++
 2 files changed, 80 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
new file mode 100644
index 000000000000..19f40ffcda4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/amlogic,gxbb-audin.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic GXBB AUDIN audio input controller
+
+maintainers:
+  - Valerio Setti <vsetti@baylibre.com>
+
+description:
+  AUDIN is the audio input block of the Amlogic GXBB/GXL SoCs. It supports
+  various input formatters (I2S, SPDIF, PCM, HDMI) feeding three FIFOs that
+  transfer captured samples to memory. The sound-dai cell selects the DAI.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: amlogic,gxbb-audin
+      - items:
+          - const: amlogic,gxl-audin
+          - const: amlogic,gxbb-audin
+
+  reg:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AUDIN peripheral clock
+
+  "#sound-dai-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - resets
+  - interrupts
+  - clocks
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/amlogic,meson-gxbb-reset.h>
+
+    audio-controller@a000 {
+      compatible = "amlogic,gxbb-audin";
+      reg = <0xa000 0x400>;
+      resets = <&reset RESET_AUDIN>;
+      interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+      sound-name-prefix = "AUDIN";
+      #sound-dai-cells = <1>;
+      clocks = <&clkc CLKID_I2S_SPDIF>;
+    };
diff --git a/include/dt-bindings/sound/meson-audin.h b/include/dt-bindings/sound/meson-audin.h
new file mode 100644
index 000000000000..3003e83c920a
--- /dev/null
+++ b/include/dt-bindings/sound/meson-audin.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef __DT_MESON_AUDIN_H
+#define __DT_MESON_AUDIN_H
+
+#define AUDIN_FIFO_0		0
+#define AUDIN_FIFO_1		1
+#define AUDIN_FIFO_2		2
+#define AUDIN_PCM_IN		3
+#define AUDIN_PCM_OUT		4
+
+#endif /* __DT_MESON_AUDIN_H */

-- 
2.47.3

