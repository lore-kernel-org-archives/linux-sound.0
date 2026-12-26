Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298461;
	b=yaRJCZs+2R6rMF1RqstkYjBrfPqIlH4uDn4UYRp2UFjLU47A2Y8SK8gDI6QmNkI8GJgo
	 ZAbLEDZtwAYG5Vye1WPTn41Y1f+v8mgrOq4NmPyFkRTc6gD6Zjn7lzZ0HSSto0J+lf5Ro
	 UWAKxGT2C+mxwlxlKbCrt5ydxP4gel7AHwFPJeY4vgAQGo8PTd10aXcah3Coedieo2dn5
	 ZsalOl06GlyXprs9ih/7OojRNADvgPIjnIepoBs4p5kOz9ssr+iHGtPYgeettQHYyEDue
	 MD62A3fs847g6J/AOqPm+nkyjYjyqL25SeGOrbvPru2c51kFuAlVybAKN4qXXjaLxiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
	b=GdIeEbEuilPFz1f0cTbGpf1+bKJKVIH2MVZ24efdhoaQUE/Otywgq6UCH4f/UG/a+8Zu
	 lX6M1dPKYizEra+iBiTSwrLb6soDD5Whha6xOFzknOYl176jnmSfIp5TlPOQ+lr159c7g
	 gU+eDW0hMUj2JzO2uHd5D3ELzWoSbBHVMTZ51sm6aXkHeimlG3AiupDLDNf7ivhyA8eef
	 YMIxtqJqwaSXi/yUGl1Gp3YYvo6/sVuuthmTbFeJrW5dSuXQm11unUjLGtMfWTotysHOp
	 +mYeqWbUx731ssqJmXjshyOdc2EGygnIXW63d+MvMyHZ4QXrc7Q06JmFTfwYsvxQf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCSLQM+J;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAF9606A324
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAF9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCSLQM+J
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2569860f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298459; x=1798903259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
        b=VCSLQM+JhPGqd+HUcgJSSY4TuIBOuHcoJDxAWTjgbYYYYx4osX1WBJc/LyFeQmWkAB
         SWLPNpqrXPLcqKNr8MM8hyFZl9JSlIuWzACQ2mRUmqf9PLGWn8ypMCg8PBSw0619En+U
         aeNroEhV/P5+3PMfvFo3/noJXrrCAXGvy14SQnhQVI1rPCI0iaf4OBq/QB+G6CdkAc13
         0ZaFslvCVg8roFwHvibtk6SsAxpI73gvIPgY5JIxYWITSzD2PCzkR81xeSXyEYXX0x3f
         pqAD84S+/XHKcplm/49Q6g7KUZi8ib0Hez3rbQcHOzAAlGhzjl0R0CFdt5HFJpC8lKfp
         ET7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298459; x=1798903259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bdjDWmJiFZD9S4B6o3855e1Wj6Aep1khtQzTT4g0nHI=;
        b=USDj+6GD+Nd7XrVB7OUBO8oeK+S/gLr1n1d7zOdjh9q9uN63OK4cQuOS2URIF1oiaJ
         dPUVAm6yS2+NFVcMOzx5MyyGHbAJaUWIkM/JEg9W5Vz+Ft2PlNjvb9eRyhqlbyDDa4G7
         YZ4J1JvaIKuHPYC0pyZ3y0paNjV/X6lhFxLGVPPRXSIHrO8/rTcI/7hy31gWyNIvdEHx
         s+49hvpOgD+aYIlBoqKvw1kmB6iieqrUFqyBeXX0mV24oekxleNxWfg1xcD4Th8YZa1Z
         gjcSXA7wJtpLdpKNKcPrHLs75kzymCxq4LC9Vjkx21+GG65g2QYz9ihjxJX8OQ5Popf9
         RC3A==
X-Forwarded-Encrypted: i=1; AL+hErEv5MPqkbzfIX8I6rqXok7F3wY2BhDYVnQS2Nk1cEwUXpfzyKwjAOeIpJU8+FihlNHCweZZUpF91Aat6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDlOQoldAdSdaLq/8XhEX0bk5pDBH8KlCSEV4Fk1JyDijPIDDP
	OT/JlAG6cyg/4ADVK/hGuF9HuMGp9nXS3F9bkrwjGpuyj+vIldpdYnvK
X-Gm-Gg: AZFdTZftsBv9dqoyS5g7YGPS52CsoUpWwSgHpscH2whrmTwt9FBNf32QGUO4BIgj8Ye
	YEo+nE+VhrWSAADfRnISThYFN+50ewZu6mOQeZ2BGVxXfJXB6cH8DWOFlMbZwRImjse6esZzmI4
	bS038L5gTrsPNrvZ/xa+6/1Ll2fMAiChhjUuXDyTrBqdkwdn8dY318Lce+41nHz+TI+hpD5N3Or
	btgZrp6lao4+kpgy/OFCjvjIx9L8AUpmfuXkDzKL+V1Rr6WTrWZkTOF/AKEXYVbydk0PnQvW8Mb
	BUkcN/p1OpmlP4tXoxF2/pab65J/xNeC1cj8Vs7f+wjJARBg1fx87b9pHmtKEnS2DAjB2TN8M9m
	nVGH73rxRDjI2irgPocza4g21F8mSyC+qSImVe6RTtxYxEUCwQcdpUGXvikj06RQ/GqSWI7WMOP
	HQZsqXSgNO3iHOnWwVQjsVlghrETrPinSB/ZcaLJiuWBHulKZZnELVFCUJ4CrcMaiZyp2LzJoGg
	CwOJ64VKp5mo8TN7Ja7dU3jcsWkZGkuQT7iD5+PwjuayUoBRclrPrnmXhIKcCm+hKWO4EtbWMRO
	ZOBo318NqHYEgHKQDpWuGVNrGyoFbedtlDZDOhI6jqZLe/j7qk/3s+M9iL+UOYceymPzV4sbIVx
	LprynlMvEGyQ1W+mI/N3lM5Raz16pLElcZQ==
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr258079075e9.13.1798298459333;
        Sat, 26 Dec 2026 07:20:59 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:58 -0800 (PST)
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
Subject: [PATCH v16 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 16:20:27 +0100
Message-ID: <20261226152027.1039334-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
index 824bbcb06a6d5c218d76284e0666f60793bf03e0..4317b23e1916972b2dc0d5d6b59f5ef8919a95c3 100644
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
 
