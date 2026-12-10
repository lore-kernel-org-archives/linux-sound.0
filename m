Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913588;
	b=DAH92H+QktBIb17wI3bucokUK7ggF5anqDjqPh1uBwALQOUPJEaVYyUwdD6MXiTCE4Wo
	 uTEcSZWXzeZAD2kWgqtOqJxIzkaS5bvHhYg0KCkLnAkw/HYmjC6CfuPjgCaqx09JcxZ58
	 JflA/JGXIcv9sHitmjaEHad5cPZjgmH3xdevhxkOsdWvCef/ugd3nhfVJST708G6Rn4DM
	 Ul9wtzWJOEU0u8MEq0aNLu0Lu8CGxs6wA5MU+OfOw8EUVAH/IApsFMbBEa64eyP40gTCZ
	 Q0AS6GPnbTKY2INXVRXOax1xU7thbtcI6rGrA3YtZ+uru/SS/NuizTc07M2sV/k+UKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
	b=nDv+3ISfbaF+EH6kUorz8B7SASulkLRK0JveVF7Ug99DiGNp76kJjzz2pfFQCq1L3tE0
	 IWm7pTC0eEkxQiiCNXRF195hPczzzdhN6gOsn4sk2PY3k9FQHCgRgWQ5FSRQbcv6R4JVD
	 10by3RDPOfCRNat4eDL7gyihReWf6P1+VCmXxpod8N2qA+cBpgMVgXP5HzI1QnmR8uzDN
	 b1g8nOjJNI8PTeZSSpKRKs8moytI4HrnExQiCgox907vWruZ/Q5IN5LOp9Y1xo04OdsXH
	 /aqM4giXgS2mWoeMbHp2gENnfH3jEyHAHwpZoZa4PHMReS8sNmt2qZ30H+C0IsYTsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="BD/WtaoL";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AF3606A695
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AF3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BD/WtaoL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so9616965e9.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913586; x=1797518386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=BD/WtaoLHKWnnk/3nEa0yGpfFzsAAoB0mQQ2GYyCtrdtxgh+23VFllcavYh2YUpxwc
         jRvAdRH1f9KUOpNBd1znnPWID1RpnrwVsoL7dTq0ESzpSDWNHjmOcyUlamyWuJ34Tjxd
         v2mpEP7XWcPgeavN3CLWApaOYvFkbqZcIXwlZIh7Lw7nv86HwuKm4a1pVUcqX4XSdcmr
         whQqM5+pZX2ugDCQ6iF44cFPbbrOUZGg2+h1PHZMsjSLRsapK1SPAn6oLbEk0oYIPB4U
         JE0ADtsl8JXlZBITxvkARigQS6TNVF4/zkcKvILbFNVHCqwcbwv2CN3WMf265Qiu+7D+
         g34A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913586; x=1797518386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=tw32R4LyrqTrvaUlfkPmtuTxWZen0S3De6OgfjIcw1yND3/Nv15LyGt4d2VsroH88x
         a14Yu5HLNXv+sLGSI2WOSLoKFAnd0+nhvBySF9buLdeIQyfATXK7NkDFgSsk8gFUrYwi
         1JT9NbHvhRcGOXXw2Kwe8rTLQOQ1OIno7yhFkILcfp/d4aOLkQahU8INKTMmBR1NHyt5
         A+2WQ1hO8xyDwem0x/XXWaMQDkvHQOUlbMCBHPiGL7CffQOiVcgKfVh5JTc8YJ7ZaS+9
         9Dz4HbOpKZOToeaKub+iayxnL+7ewxsbMpH+ZRFs1l9u4XT4NShgp6MURYiFB2CyjXeM
         LxtA==
X-Gm-Message-State: APuU4Z/HtBa9UzUkE7IUsMxIf09CS+L/DVV+bP70zFQazSRmhlDTKTHv
	2i2ZvIyfqFynzxeTe0QbVqtkLjZWWFUYMbKk0+yFWcg3o+01VskP4wUGp4t1Wg+B3NA=
X-Gm-Gg: AZFdTZdHmu4OESMPD2U3wXWFZCD8dyTARhTzL2XXCIGf/scF3caU/3qjvkfC6htMBuP
	WPnFzKVvC3se7iKUZUM2nJttetdP6CuhveMxK2dC4WkN7M0nyOeMmA6io/QEm2ata47GaA+91pH
	fbWK/M3XLwbxw4ubQtVscmv38Mjo5NPt3cDXapMBastmkOD1DnK3MiXdCWOCSrgVtWPlUV2GTBC
	mXJHq6c7n1hfn/1IUI01pPcaf45aM1/hC3yzjJVS1K7ucnEOul4Yk85JaYdxNJdCwCuworopoWq
	3K0Wk79sH5O3aqWMxPTTymTkBTgP3zqrMP6pzaIglYJ3GOLJskj04YiKhVyzk/kdiZWPB6Mlw4F
	fctS74qNtx2rfqD32GoT28ennhjVZ+Fz0SJhkKAalv2E00LaOiqEN1fRuKZ9KeKEis5MymeqaRp
	6pc2phUhzC7fk8wdY5ApMRBIiqfhyGpmi4FeOPzgb0uCCljcn80mbApsxGEitW9K14AG5ZJiDsq
	GVuEpSaegUx8XFs8Uscs8zHIUobkwaftp0qKU3o55PDTJYEB4cn/r6yKCbjTH8fRgwuQVqnsRW7
	f1AhEHSB2Get761KgSlFJQV9bmd4C90jVEB7LD20NIlo0rdgGQ==
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr34496915e9.15.1796913586067;
        Thu, 10 Dec 2026 06:39:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:35 +0100
Subject: [PATCH 12/14] ASoC: qcom: lpass-platform: restore the codec DMA
 registers on resume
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-12-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2548;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=PcwRd81kgRCuDlF73JfcBOPK2j2hFi1ax7PczNCWyNQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmludokFFMl+d1MRYIU2sLp0LYsLqNkwtNSFIcC
 xUDqtZyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pQAKCRB33NvayMhJ0ZqjD/
 4gyZBN4wZSTrG7D7VN6sW6fIdWLoz8HcJliZ25+mJ2YSmFi1Zaj5WKpT9vQFY0kRygPEgo8LZaainO
 mhq5lBqIQ0+eKPFxYMP8AjEK4OH2pDIqHSpzDJvjsz2MghVEDCEHYfqzb+j0i0YCsidkSDpbzFZPsp
 InYhIpBAokmyXNTh0F3AMrf83bcuH4/6jzhPkWvQ0GXZ31nzd9gyFSxEC+XDTXdM6OaQdxXEPQUBbt
 HENADwTPvabmQT1AO5i39bxSjveMPtMzbpz5AjRqFaL1jb0JmFev75sUAWlHRDg0r9qUm/Q9ldLlEL
 zENFz4gMERtsqH3TTiWOEL8jYK6rt/qyr4/8pXtrDtbiXYadVlx+sUDJv7XWq1NcXuXseevlZwOSSS
 XuiLhFZz5Q/Mgxg9Ods1dknWBgHjX5D7MbDTmTWvrChLcD/58z9aZ2zdlgjvWcG19qEVavOtjAu5c3
 NtvlMTBl22g3pbLp8pYY/+cyM9ayleocVPhDfbxYrfCEIFN9I+i9HCrXOa55gc5F5mtvZw3vX6OpBe
 qdzhv8WGFo7xnrnzlDhc+VKsxFmb0mWC09ESqXIdrxzrzU4IWbkxHvumG4J2uP3I2g6uldf+6aQ0Qm
 L8BIwfULM2rcNi8/OOhzDic1TQBFVsx1h634oUOZ/aESe89CUtGL5Zu18SCw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Only the HDMI and core LPAIF regmaps are switched to cache only and
synced back on suspend & resume, but the codec DMA dais also advertise
SNDRV_PCM_INFO_RESUME, so a resumed RXTX, VA or WSA stream restarts
without its DMA base, buffer and period registers if LPASS lost its
state.

Handle the RXTX, VA and WSA codec DMA regmaps like the other ones when
they are initialized.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index a4bfdb15f8bd..41eac130bddb 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1449,6 +1449,11 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i;
 
@@ -1466,12 +1471,25 @@ static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 		regcache_mark_dirty(map);
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, true);
+		regcache_mark_dirty(map);
+	}
+
 	return 0;
 }
 
 static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i, ret;
 
@@ -1493,6 +1511,16 @@ static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 			return ret;
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, false);
+		ret = regcache_sync(map);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 

-- 
2.34.1

