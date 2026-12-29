Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544824;
	b=GUOrUjRWxmPnBL4VpJTTbKPSSeakPWDNbV3kVI7mwR0zYSL06xLiP2fBm6NNwY0jdcQI
	 Z0gi/I4jXhI2K/SunHQkOnDIc1zz7WPSJOjN1xAts/PuXO1/tUy6xw8hlkrhaHBwwec4c
	 MnysCN/cJYLBCYPgH+ZWPXV8008JK5hB58jdGhtoaDgyCOI8+r/f9Wj1SS7vAuxUozFog
	 F2Qh2Ax6elQoxcwxe1g6qA50/Qd1UVQYHeUgpBK1vhxNjubw1BLzFnEUrZECmyZ7x0+v9
	 4719ZWWAayafH2FO9mW0jcOLAA+s5+TQIC62q4m1lrARI3buYT9ahUaGSOXHaYk92cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
	b=ArJWzyc3RksuBRGDlstrSr9C+I85xmb0qXeN1eKgWfPnJTQ9lhRFLq7Jr9JqyC6aX7t1
	 s1fCZycmYWj4xo3+vJr7oBzpvLu4XMsIVXfz0IMx6x9aZTVqiyD31viGXr9PWckaABPbI
	 rBSNDY/brt4YRDYo2d44DPtz3z5hscEZ1xzpUROfeuNGRHgcUqxN5g0maduMr8atm6ABp
	 NfRmLa3ZtBJuMXsP2qcbN90Evq209YKvYikKSCYMeErCxPQeFci9aQgz5YP9Mn6u8Bi7n
	 G8+yTKfpoOBFj+isFDWRcr2/LTYBJdVHGjkV3RiOslkd+q7XdWw6ueikn3tfaOMvOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT+D2ll6;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB17606A682
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB17606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT+D2ll6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1832594f8f.2
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544822; x=1799149622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=JT+D2ll6NdyngdTZ6ypkvsMWsjSDL2zCQCofFMQyPQn2ZqfS4uhGi6bhNai0Qsr2OC
         6Un+HZ3UXDbe9rW3awHHIeIpNpXN2ImJ03YV3/1M/yGb/Sw21uOEf2oGS9dX8tFNtgcT
         k+VVieSFFka+qoie1NpzYWHU3abAhIMJ0u1o7Ox05LiiXA833RWhFaDGSdudIlxMpBRB
         M90tgJI7zz1AWfFdnioTnZk0pzI6IlDQ/MZ8I5jhAv7WD0LcpepIOYy2nM55MDccaAtE
         9Wy+zKo1ixP021rAVTbviz9icEv3OvMvlCcd+Gorz4bvh6KNewKY+VInjQTllUSOuzVV
         zrdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544822; x=1799149622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=ElLP1q4QOdcUctYAmffp5v7nv4eInT81K7Eb23CSG1uy16i11IutB5/407bJot8bTM
         t0gcttA5aoVmgighR/3QQRns1ttMnZ8hJuI664VcZEPHY6wZvAyc8UEspFtW77uxOm9v
         zYeXjpUM6QBlw+mMiYAr6/JEhamQoQR7bIxvt+vJuXGUrQeRt26XvO7jHMSUJS2JERVJ
         IfSBRPBRvEvmT9Kgh8Hxj/2MqFktXwRO/7D6u62Lx6L2CauZvAgrlW0y+o8QWZAEmPOF
         nnRzMMTAbn68YO8UEsTVqyA3EpuUiroagsWndABVHSuUamd1F8ozDoywhnvNDFdAwaP5
         w1SA==
X-Forwarded-Encrypted: i=1; AL+hErFQry0orhihGs1J6mUO/cH07qoMmNwS5lGw3F+MVcmF9DmQCzHCDMjrx9ZZ/6AJ9d5dnUxs1DlL/xgi8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhlFyBNPMNdbYSABRTcn/p8ifolhBOmjCCcmd5J2QOSMQIv2YW
	oXCM6Ho5YJhpDmU7sMYqbKFdQUWbhxpFw69fvuKQNMGJnVxPS4/skrwuzpp//JTjfoQ=
X-Gm-Gg: AZFdTZdhFjsAAXb9r+ITYgyS0vqrPZ8qv0eU0ZnEWjP2ToNfsHYXdxNhVoe8XpiQSLl
	8JeNRN0vsOX1LhXhoUZlb5+wNCm3GaqifyE7a6j30WlvZOq8BcUJGd/b4F15jx41I4j6qp2W4T5
	DuDaWG0XnDO9PAZxD2mKq8b0ROn0rNRqaOoYR5zcZ/3ha+LxmBR+Esh5Ssw5ZJ10u5Zya3opePF
	xssruqsbKV8y8q7rOh17Dgzd2wZ3C68spkPCGN68lywNT+H0MD31dIzUvUaXpUBxwLbqUQk7q1U
	peHZoExwbYdHGPhgbLU6YEUnKa9cBB4Tq6CvnwfkC+Bw/sozmV1J0ca7Zc3JwzqlEsrVAp1Sj6I
	iSI3WP8K5PVhtMgaeaEFGQlKbjGcglHwpvfpn9RWObTpSD/NQ5bJ6pu/Z1/k+dLdaG6EYovAwwe
	G8j9DDfyJjr/YhjuJuYfruYg8zMKT0nLaHbr+3etS0JsSbw2fmdh+gjAPl66DXx1LwciquF4Z2D
	ZPbpRGSR6fcag/XrHdl6yu6ivmfDjXAiHmG3bnN+s/nr7t9u7HQeWE4xfrbSVlDsS5W+ZP2lfDk
	lG9VnONSOJ93Oy0raE4LdZp2dYw41Hre0fK3dqU5Lc4878t8rNjq+mtaz4Wywg2U1w7aOSZhOw4
	ijlmumNE3Wl40Cqo/um3pYvEMVZDTbjjku7tc+I65cWNqBfzfxGzLDtO4nQ==
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr34497004f8f.46.1798544822586;
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:51 +0100
Subject: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF
 output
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 SPDIF output enables its channels in a different field than the
AXG one. With the AXG settings it outputs silence, so it can't use the
AXG compatible, not even as a fallback.

Add a compatible for it. Like on G12A and SM1, it takes a reset.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
index 15be8dae9398..5be598260ecc 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: amlogic,axg-spdifout
+      - enum:
+          - amlogic,axg-spdifout
+          - amlogic,s7-spdifout
       - items:
           - enum:
               - amlogic,g12a-spdifout
@@ -54,6 +56,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-spdifout
+              - amlogic,s7-spdifout
               - amlogic,sm1-spdifout
     then:
       required:

-- 
2.56.1

