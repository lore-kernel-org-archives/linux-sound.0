Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419795;
	b=kbmSwrigtAFfivaj6BiI3grppGmPSo/gvs6FGx3F48fWOZ6sFr1wagiux52O4isA0Ql8
	 XNDkywaXt1yeKl6zevrXNYCcc52zQJmXSPzODR7u75d3i/tEfj1L8kkQ2J/myibWdgOVq
	 Z5jzFM/y4YtKPBgeS7WLFrBwyt0adBqtACAjknTNEYyGfgY6RqyJNRp7+/YlblMJ2MnKq
	 Tm6gtLEtHajKJBd8b7i8SmDWd1AUjXmyWjYOZ2b992frgn9726LmiSz7+NwqHuzAHWCjb
	 GbDHgn9vXyJ8ikVEfjizniH1Hc67uiB69gZ92rCC4TNPbdArSRfPVdntEmJDjnEemQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
	b=zbfnlbzotRHqu7OFcllTYoMaGKQ6/x6tYon2NfEFlouWnnPCYewIh8P39Mu+GN0SbYDd
	 3vsyo3I7q9o9NhuI6ugC8ze3/p9iQsdN4nz0f38l7djpdfgdgmX0O4OoJwM1EfQvpVQVf
	 LEjIg8EZFqbIIo2rCHE7WvNZFUQPlalLxUn6mgO8Sz86IMEVwmqI3jinTzsGLBwbUq9Ma
	 bdJLxf6d6skFdsg+s6Hu1zq2+p8nwPtT45tQGDDNkxxmtKJQZ6moQAB+c3JU7sykFr3b4
	 X60xD5LJxKj91PPBy3Klhc7TCQHqSb/sDkACbLxgyJFIR6P9OF/usEsp9pgVmdPZ+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40920606A693
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40920606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1131792f8f.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419794; x=1798024594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=OpPUjkNIKLVde5VMwx0AkbvWBjYf1SPzPQLqab3VEoM+X/3bIbdM/97yusf+kq96Qe
         FcqJtIS9C/m0ztIUrSSxwbI4czyiobBt0eS1+EEloRxIgqoTaO9WPrY/aB3mL99DQ7Dp
         cbzIcEyYgFp2jVHEEV4cidMQfGTWQNw34ZpdHmgiANgZEOXVKLCIADUvgPx2+H4eF9PN
         laXGga/2a+3AwcbYsGBXxWBaVE+pBmxlOarFkoa7eCOfwGuVvHGuclXq6dfJBoDZz3vu
         JbabyOdj2cblv82++S6IYr6MLMldm2bKZpOT2rnDH/pjFoASSaAfIEWGYnVTJwDbfSqY
         DXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419794; x=1798024594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=sB6BhVHghqWdAzmoPngkkDSVCVLsvABogwvN1Ez3cDNORZctn0SS8yPVJsKi/uwPmA
         ifhMw1RUqLhmWcY6YMHOajPa3wC9d3MONNbNiTPvKjzR3uoP3VnJ96M+wnYmY/EylCxB
         BitvzvWvSErb9lcDW64KJShakIv592NHQrWDw5rPc2A4J896ur3bLQOdvWDBSminSXC3
         0BTKval8Vc5XJg4SmV9itHEgAwcQT6wEOd58fsIMXqELjkAj0nXey8/c6G2BWLH3C/fx
         TxtypGgmjq8iQ5NNxC/yV4BlAQ2fhNnWTZryx/eUdO+gExqmh6rA3edFjSttGaMuUDIN
         BvXQ==
X-Gm-Message-State: AB4q+uH3WFBTBKPAbh0sF0o0976NDqEMo2BVy7nfr8ASfM5TQcoesMpy
	r5aXUvVQ+7jKbQH7uZGx1PcloQZQOwLaPk+6vAYZ4DddkVYsUB0lRIonYiyv15oSHCw=
X-Gm-Gg: AZFdTZfO3sK8wefj2hjUsuUWfPWgrhKyouQAm3pIqKcOARyxlN+n+yVn1gUuIoLSWdL
	Ct9jV1fqbOXnwj0TFFQGcxvZUky4z4s/GntywXCvFqYRnwKcp4ecnxwh23xvK8e5wVp3vJ1DnzL
	Q/UUw5g+F5SEF39HEWMNzT6naJMuzDV4fbBiVsI7k1JStOZXQFmtqkyqlJS/k15Ae/2jntHrDuT
	9xBDf907mJoBIeNVv2vUCzkUrrpOZaYxNfIAqISKZUO/Z4glPRAHwpC7obeVJYgPzodqE+Q+R/J
	H19vdAFIfRHOShiL5U/x53lPXJ12btQ8SW4uGrItZqGZIOyt9rEBrunhf7qMG9PpHqc4fzfee2a
	qI9SZ30WnlzDYqjtIgZEud8xCBpx0LAOI70iK2ZxmwLJCN40LQSV8KyL6DDGSxiWWJXrqRVk7D1
	e2KHgMrScCqo+shl23BkLM7XkKygdmWE64igceMsDDWPe82WH4tDPn2/TzvB7UK8AL1cwdiSE/4
	DpxJdaHEqiZD8Nod9pI8lagzMcPa1G361ya+kQ58XNf21slzAEXuexD0hqptBZeMVHco/0oIb8h
	2HZBWjPagU5+h3sTrEafCy2Rey36InvM2VqpLV7czEL3MKc=
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4ea5bb7e173mr3489648f8f.12.1797419793668;
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:21 +0100
Subject: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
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
Message-Id: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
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
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2507; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=kQsKTrzimpNVbFJe8eoL6eDhQnzqUkUfZdxwJpDxaho=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdwPdih6zUz8eE47Zc8X0QLVEs7OA18cfocve+72w
 NE7baJbRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACYy243hv1vnxX2cooYO8/un
 TRESn7ZsdWnl4fB3V1+YS8vm8W7nW8jI0Cb++ZOmp03Z/fu3f99+XPyk/M+UoJhXf6Rn71j04vv
 8TTwA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

A recent Sashiko review [1] on this code revealed the following problem:

  If a user opens both streams so snd_soc_dai_active(dai) evaluates to 2,
  and explicitly calls SNDRV_PCM_IOCTL_HW_FREE before closing them,
  snd_soc_dai_active(dai) remains 2. This skips disabling the clock
  divider.
  When the streams are subsequently closed, the ALSA core skips invoking
  hw_free again because the state was already changed to
  SNDRV_PCM_STATE_OPEN. This would leave the clock divider permanently
  enabled, potentially draining battery or blocking system suspend.

This commit resolves this problem by using the 'clk_enabled' field of
'struct gx_stream'. In particular when 'hw_free()' is called on a stream
the code check what is the status of the other stream and then only if
both are off the clock divider is disabled.

[1]: https://lore.kernel.org/all/20260917212019.4ECE61F00893@smtp.kernel.org/

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This patch is unchanged since v4 because, as I mentioned in my reply [2],
based on my understanding the race condition should not happen. In case
I missed some corner case please let me know and I'll be glad to fix it.

[2]: https://lore.kernel.org/all/d90324be-c43d-4d28-9f1a-e28e437031e8@baylibre.com/
---
 sound/soc/meson/aiu-encoder-i2s.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/aiu-encoder-i2s.c b/sound/soc/meson/aiu-encoder-i2s.c
index 58dce9f08c9d..70ea39c77b32 100644
--- a/sound/soc/meson/aiu-encoder-i2s.c
+++ b/sound/soc/meson/aiu-encoder-i2s.c
@@ -219,16 +219,14 @@ static int aiu_encoder_i2s_hw_free(struct snd_pcm_substream *substream,
 				   struct snd_soc_dai *dai)
 {
 	struct gx_stream *ts = snd_soc_dai_get_dma_data(dai, substream);
+	struct gx_stream *other = snd_soc_dai_dma_data_get(dai, !substream->stream);
 	struct snd_soc_component *component = dai->component;
 
-	/*
-	 * If this is the last substream being closed then disable the i2s
-	 * clock divider.
-	 */
-	if (snd_soc_dai_active(dai) <= 1)
-		aiu_encoder_i2s_divider_enable(component, 0);
-
 	if (ts->clk_enabled) {
+		/* Disable the clk divider only if also the other stream is not using it */
+		if (!other || !other->clk_enabled)
+			aiu_encoder_i2s_divider_enable(component, false);
+
 		clk_disable_unprepare(ts->iface->mclk);
 		ts->clk_enabled = false;
 	}

-- 
2.47.3

