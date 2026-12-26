Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294660;
	b=uh1HHnTbulGXg5zAwl0LCpmR2VozIzvwvzDDFP2Er4lW6lukFsyysmoXuAhu4UVrlUJW
	 qV2tyfcfpj9bfvKSGuNwmKITYTRFXInhsGyTsmYYbf9NMGl0+jm/vglSkFRlYmCoXlvlC
	 iJNyA3YYSVPtoceK8FYNmpHKK9EtfsDm1hQY141v+T7HDOFnbCVySuOjxSvN5Z1yUrzcV
	 b3A7osCUePR03h+G3n+sQGPyOZmH/JQ8SZuK5RZ4wZFi21+dfmOHVP3EHjLb4zAn6+huV
	 a/oKYEjl2jkM2KaIql/gFp3potCut9LmQPNovg1T7i7nSR+DlzrKPnF72NarRsFRM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
	b=2lHRZyBOHhv+nFpL4PDhH1EUbkBaSv4sOqgdahbU01+WN7gCui4dezMykTNaYcH123hR
	 /bXcEkucmjZj5536KboDTAzjY1o98PkOZVkVT/HJCXwXYgZ2rVqPJW5cD4cngnRz9z0fd
	 GrnmSB3Yt1MnsOdfEXx04PmXE9jo60vqiWEb4cJsI+YAsPvOC5lwIYeQMnbP03sIR0J7r
	 j2yniugC0EyYi3rLYbSZR6A6a9x7WA+p84VbOhr+PkJDcqvAemag/Wrq4DYcEwLPy5aqJ
	 jFOxHIVY2yGGHcl4k1MtY2AI6mZbvVP4S4dVWhbB7RIZ3Wsk346freKWyPq8s+ShmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCpmkqs5;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556CE606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCpmkqs5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1264776f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294659; x=1798899459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=eCpmkqs5PSWIvyTte+fu2OFALnt3d3qIdC6iF24TFfYl008/1B/JlvMQN005mkcHgu
         igRasxIdmXZCITalxPCbBAa+aMN2/nLCi0vNaBLAwg2yP6/xzrfFx8b/R3KdHx5pPeRn
         PTbjSbO7Jwre+24y+EoFHtUfOcxbN44Aht/Js2N2ifFLazJ9FEEZm3OuaqFPmpDgND20
         YJAiuW8wbfD2KkqN2pu3Qji39VZg8GjcLi8elngW5zWqupRtfnVLVutwU0y6Gy912P++
         W5Diql7n1SHfbyShbJ7pCdeq++yLZPisNHaLjK5Q0d6eIZZVJQZJDr3ssxjMNOlSe4B1
         m54Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294659; x=1798899459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=jhs0mvJhm92GK+DEanFoijboEuVQYlbLnNRp25DRs0ZdSk4OXgKcSbM1YkNwPGTNO6
         lqu/cuHCWDUggv40mn0ydSHxK9fRiALdvOmDf/JfX7XeeDTR0YabQoG60qCNiOKdso4L
         RCQdoK8unPe6BO7URRTuRn4bXfx2UrNMQroHvWvmYiHLpRR60BsHX7yz5DsrP5H/hSOn
         TL15orDK0JE7Ywq2XDriJPhnitHJuj5dlHrcMdjIE8zJe8YX1rpi7gSBB6X8kLvdzL15
         nHWph2yzfZhHmOo9jwEcdPBa2IAjiu6/K1jl3QbA7uUZ9EopOQQylQqBSoV7jfEAcZDi
         qnwg==
X-Forwarded-Encrypted: i=1; AL+hErED7h69MHalwwYptBVh2iOho6UzT2WjwFoi6uhGs9N2rhe/hE38h5PZUMgk7kg3lQ6xoOiKSv69gtY4yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5kKC1wAilVYs/1eBd22tfBR7yJKHIHdnpMvD9qhxRCEbTlXff
	u/H+8WCPcfwL59JU4XPfuFA7hgd5EGsni0IalgaDYZDWoR+bMfvdJ25V
X-Gm-Gg: AZFdTZeQi0E2c5bVI2PkFjzONqMF4hLG1mcaPtl+YiU8X/kRtjj8zjU16PzpsCAEl1g
	eW0E0Pen2t3bvVoR1RBDt2G/56UrkwfvkP8KI7xyvcd64C5VJ+5YIFHPtwy+NIl5aQB1qwE2gXY
	2clLhwvftPKA+Shd7QLss2FRbxc2inGp9C0OcN2XqPMCBuzbniXqt+yqT8mb9P2UQy/Y325jXXn
	Qp1Su9wkNI0mTDvlNqVZn2B7tGSXSb4WQwHgoCjdaOaxoQg2GFITzquHTX8BPHBz8mV4IZwXaC/
	m2cD9UMUJTc6CRz3apRme37m6R64vvtYWTRezjmxXdQC38M4VqB8avprRRg1Bfv5n/jgRQQH6Qn
	ATiOJaq/sLxql5NnhO8iC120X0LMwIqUnVOIXHj6jbBTRtiw+72usMveKOx/RqKoUy+HQAxm9LZ
	iVmzZhpaconXR+OSqitO/LmE0vHYdhnwW+rmgEo7Zp4A6NReFkxR4EA3rEKIHlhoxZ8dTkpQ3Ah
	pr9cTZ0qI4NdkCJl+cw6RXlCy04RFcW3lnaHSU/SzWdwWmrfSj7pJEnfMBo1v+wt65zDv1mrqvg
	/mED1N5d6ZrjDshPBbHVnWJ+lHw2beUjCT/Maovk+OvfPj5AbIv7hvR6SiW8k8aINJAXuANhxDe
	p+xp3w0+yPf3+TVZq1wvwNLd/JvRTJNRN8g==
X-Received: by 2002:a05:6000:2f89:b0:4f1:5817:ae2b with SMTP id ffacd0b85a97d-4f15817af3fmr6653323f8f.2.1798294658687;
        Sat, 26 Dec 2026 06:17:38 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:38 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v15 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 15:17:04 +0100
Message-ID: <20261226141704.961205-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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

The codec may apply a GPIO write even when the bus reports an
error. The headphone path then leaves the amplifier enabled.
The speaker path turns off the boost but can leave the second
enable asserted.

Drive the affected enable low after an ambiguous error. Preserve
the original error and warn if cleanup fails. Always attempt to
disable the boost even if the second GPIO cannot be cleared.

Fault injection in the DAPM callbacks reproduced both cases and
checked recovery on the next power cycle. OpenAI Codex assisted
with the change, testing and description.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 1b1ba41e16edffe738017a60bddf14064a08eefc..a374f1394e772ed7df77d27c1bc253c84d835835 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_direction_output(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_direction_output(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_direction_output(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
