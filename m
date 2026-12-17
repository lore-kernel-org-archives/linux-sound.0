Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504797;
	b=djGzep+R4l+nUnAD2vt8my7bP88GiBZxtjJAiukMvVuZ5zYR1cTMKuyGK6RL5X+DmkUk
	 yQeVuf0b5W+1qg0PDyYigOlmPqYVWHMmqROUeIVISFWJXKxA3QeVwUMmh2/1P+kLe231G
	 vp30Yisa39ZcpbBCkNi7PuQpmS7E2y1fLhSecYFjJX1OibBsEN4TI3dRmtaKKDesmiDLv
	 kPolBxAMfP588IEzJYpFMP72CcXoDrxe9M3YXLFu7HQb+sEWL8Iz6ResA+nzdJYMc11R7
	 JExciDl949+Ml9l0n/SkBboxM64ARTb0lDth/MO0IgmjemBJR2cHjF/6hB4tJkiPNDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
	b=jgFOfEmSAdO2zSoPpAo5779mbdRwwJ4bhT7PoEvJBpzZ63IJIOnjsWIs8KxSaG38iejo
	 Z0nzW69b7lXfWANwXolsmc2EFn/4+/9rbQclxLYFJLjhv+wcOou5tpX3KQX7XbNc+Crtu
	 GitcuWVummRwk2rrNlWljQ1Bw95K0RADuvfFDZWAvX4HZGbffxofAxeVPQzrLbxpCLwSW
	 EnIYhAjNOGC3kb2ydWWorRQX3uNxNLa55T0zdNh4NOZa0OWtPKpJFFmHzrJ5vSII4kSpj
	 Rtto83UHxEhgSNoMz/CfIObEvjQ55po8ZAQTxgKole92k8M7Kdu6KnkrThUGotn9W5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cCZ9V5ib;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF6C606A331
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 10:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF6C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cCZ9V5ib
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec721089f9so254346f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 02:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504795; x=1798109595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=cCZ9V5ibbrCjIFJeEiGKlQAF9V9hMTqUI58HRYM+V46V3ooDN7SIjk+EbzGodUYRxR
         nrmXozttViKiyqJk6KR+j36w1MDZ6a7c7NTwe5bj4Z7Q4iCyHSuDaIZVXVZRdPMkiCfP
         qhyOUinIbVMOEbXMwAgsNw8vS0NkRK3qmee7WNIjRynU3LzsUQta8suEu06RmxoNT/Sq
         DV5d8MdEv9uiSvXO4rCRIF82F7+X1VSBkQkJQ/CgnVNQkqpXnfJEomXOGID5jpJGTtJF
         3B+IUPv6Zuh4ZN0VPQPKsAkA2MdsdloIm526mqoZ932WxXvCy/hWgnDE55vKPuEbFBnW
         v/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504795; x=1798109595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=fbZakQlnPwmo/qWu/N+g6cnTSqiwrVRtrAAe5Z1kTHRY4j23vZL/6jkWkNPUmLKCkO
         d5jfzkelNUi4gIc2yNKEo0Z755GUUzf3QwaWKE75kRhVAySh5k8let43hwDVjZzuzODt
         oj3kDmDaxbAAwmdCbPEgo4wuf/2aW9VAOEXFxw+LqFdkMHQ7BJcvcFLHolY5yaMDjiKj
         op9w44GXB9cBPKpdT9av00Kygor6K4FLpnN/cmRI0QF/nceBQy/Xkd0gGm3OKI7cFEmX
         NFqZNTojBvkIDNDB2VBMmDuHRh2w4Eo4pAklrAHS3Cv2SzLyPSH3j7kpd7CNg9fxIgiU
         o75w==
X-Forwarded-Encrypted: i=1; AL+hErGghOAx2vbP9U4N3BNS6kUhT3X4xssyAyyiIqDht8K+LbnO1lchO+A9DRek0PH60KhEMynwY5ATNem9MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbYVuQ0O0QeyBb0w7eAW8Z+3bL1C7jfDamqAumcfj2koontQhU
	xe7s+lrBb15OIZYDOgmG/YcAXqs8KznNHjQwQHggkG/Zop1jayOhq1wjElwCGvCpQtI=
X-Gm-Gg: AZFdTZf28h14c3imd4PzkBYtuy+4pRrALkBSaFm8upFqbjPUq6ElVbMNYJOQjTpC+f+
	Aoudqn4rAp4J9eRahXnSxvBdYyLger2QHuc6hTS+CJ7GFH2OWdLnOVyGW2qPZW9dgthj5u2xHvt
	75HDjpJ/IZD8VtCYE2PDyIWKYEPfQPiTubw2ymQHmn7hfxPgmsnnpWURntFFwHXLvNMHRpJQTkH
	TlPR7Ww/N0AKVuaZrMMQHx+H8aUxbIugxqxLnjLR8QHtEgWrOueGh3SCd54LqIXofmyPNRIY6/g
	qM1EQ50Qwi2CMObrgiRUQw6EPXC1z9hPiAiaBOTjxVe7sJ0H3KI3eevImSmxgHw7SqGrdwLyjTJ
	VpLEyXAbIezfHurPS3g0o5PCadM146mdigYrHn0Xab3Tc7Ak8f9vx7kYEh/ff/RYN9FtmN7NcFq
	2T2y0nYBxZFblIQrpW7IbXYE2d39lA0CFWLhuQFBmx7QgxhmjV6bbhsvTGwnSeuUqKPUAcvI99P
	4cxHvRob0CM9kvEUyhZE1IXwpcL/rkhOhBMo1TxG6xZlzyAxOL/V4Cb3gFxNj5vPjjgeOZci5jx
	YaP383Hu0LchokDwM51mqigs67RTZSaX2kSiNYccFofJ700=
X-Received: by 2002:a5d:584f:0:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eb83caac73mr6465376f8f.9.1797504795290;
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:06 +0100
Subject: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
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
Message-Id: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=794; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=V9svkmtDyJTnSsALPbwQ0CEJP6wkT2WjfU1nQnajcnE=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsjvxigHEUE2wwoUSxO/I+sd5b5CAFahDBZ/SxvHtaUFZYmR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsjvxgACgkQ3kuTbdE6AQDHEAEA7oh5
 U9b6qoGEhGvD77bE5gBIWbqC250H1OI2FjWw/JQBAKrldYJeWaGk2TAKEwU9U7GxhyYyr0dZUfb
 EC1V5CeAC
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3

