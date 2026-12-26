Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286722;
	b=DgC3f1XJLRrmGGXlmy6CqzVz5jISTWYKLBsYrpuCl2SGd83eazfBWEUUnK8ozdGUG5MM
	 +umUQ+9uq7nbg3XZCPkuXlmS8tfYvpu4YLMF8U5GLe04GVq+uolFWV/6EEd5rewh4I2v7
	 tIASJovT7doerG6QWzk/nfTAHJ7fyvWBGnpsRBUmIPz0+viVSSQyjuncWHaj9M06M6Tyb
	 cg3J6H2WfSDXWOdXjMYOZW/t4ZQNiqz10ItQiBbjee6SL7rMBjvPZhOXdO1XFid3WtWb5
	 T1yZWmqqxUkeHjhZmeCKElilfsA3UUHBLfJm9cTppI8B20sD4FGemqhq4BmUnPM1Ujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
	b=kx23/CYHIFuh2d3vpje18OEVDDldIvK+s3lvTSukHQfTxIkVIySDZKCCg5eFtboW5qg6
	 9HEYdHWQOFQUfAIPbbnnYUiTL8BsHrCwh1rRP/47I0NBD7OMY2M+Y0QmlmrXBtH/h12/4
	 YU1KCbZUVgmNtW25nMg3ru1mdp1Yw4+NIrZfi2Hm9jgV5XLDJxT8Kd15SjPLr+j8QTMmK
	 +Io5D4ADEN4T994ZYG4QvUC6kkj/kZoMXjAP3Tny94odzVtLdzKEOdOjSi935xjwFUa8T
	 4uw05sU+K5/1FoMMmyA7wsCXpedf7XFMwm+cKrVRwsCpW9Dk4CZsmNB2qjCmRkILlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlyUfzcx;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870EE606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlyUfzcx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so29164195e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286721; x=1798891521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=WlyUfzcxFx4fAy+r5FfXNJv0RpiNXN9J8hieshkI6XIT/fxed1SJrEcvxYHRRP5DLL
         q0V2KX70EimtyxoDKwJaBekOh3Dy7EvJhhxxdooCE6DHwui5glMrRz0o97SCoxiiMA3d
         UjO75CKx5HbmaBuBL88k0cJNyQkqkMJBQlYg1jeFAIvmDyPcQDZl6I+qeGgI/N+J6tp4
         MbAc1ELKM3/G94p7YHMNyCN7eeuXX4smuLtuxSmEPOlO5XFvgCuFjafjRo30ZdhotjPU
         8KHPrVTtpF9E/KOq/iBlkaKfvmPFN2+wofZ2IWsflhA6pb0tjG6QYSrqjYk+WmNgGq+5
         /3GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286721; x=1798891521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBujfVxlAnZpJ9GBAyGDV1rCAETq+DBfvLatjEtrdbc=;
        b=1g8ZgWGI0sxU1Qj0fP8U33Q6ow8SOqcHNg7fm655hc9zjxkGutUcBb3bt3bnqSKF8Z
         uaWeDIqcWFtYdWy6DJuSouSe/DMFUIivBQL+LQDXsIbrqMNySTP0FaY9QRRLhFoYnt9t
         nhK1paVpT9VXIZOFyInHM35CSdpxkT8RKZ0CU41LnSZioMWq2RVbZAb+Ab1s0V/62fCm
         RIrpmi6MuZvrpXO7/lVrfshDLAkwBrbr64n/rxiXbolhHjkwwdLqZrBKpXjfx9EmjIyM
         Lz4Bn/QVRisI5RtYuaFMzlZDeYYjBZ+TAWFfyFlQOPjJTXge5bdUg4cxP836049IynVJ
         QrnA==
X-Forwarded-Encrypted: i=1; AL+hErHko6M8k8+qkLjLYlDG+g250L/Ey/qSh7dQWZQAJvUANHJDB3CYkI2ruKorDI6pXsaBaKD1/bxWpSWHOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGXKV+0Eg3ubWIFrVl2arW1sDcPuXJOMxCIP9FXY1tIElt9In
	Jj4VwZAulsLo9puo2OoRwjl7AKxmpThq1vFGkNnMEAH7HhlBf+53HrJF
X-Gm-Gg: AZFdTZfCpnr8kBqeugOeYtBKhLRb9fH/OB+K0AcWqJ1S81PxuX3Hp4CCposXzPgLGx2
	d1dVnpkU2Ualiy3pkTyXJ+oUAmiJ8jMlwaIFVdt/SeN5tPQAPHjGBlXXogZM03R5wKdL6fFphRj
	GJIdrSAWw044mpH4ksY+CKltlKqomrF52aayZeSnqV3LGBuxw8SAz4Ck+Jwhd8Xf0NCoN6anAE1
	mDj9q+/cOfofPDbyL0qKqRopJYkeQ7444Mv5VCPFbQvAWlT0kUTMsiJBHzrJm183mDdRHdWpSg3
	N/ZA9Oy/8FD3VJ7JwWutQqSD0JFk/VhDsX/jCbptPgvRhfhI5wYE3yRZ86LC5OsJXSlIcEgvrnq
	U2a2gan5oIhTdrkC3zRLB9wsl1gZR32IygdkIwduiSIiqaaTgdZ3u4bVnMke/sofl87VfkITC7j
	bjbDCMw9NkBEj/aw6r5EjA2Klm+7pbk/qCipyFSW9JxX057M05ykZJp0Rad3/ZY/Wj0uT/r/iwi
	ZAGD9Diivmyu0WD+RzycYrOdMTwbU6yrdHS6UsPbk1doRFc34v3CoH3DTiUhJpr9MBw8Za/yEr0
	D/rzne+A7LMpwen+LgV0Vr+lT/j6uVWmz+sP/OW0uJhmgbDXbMNhrz4N25glSWHKs0BZ+VIlaXr
	gDDXm+en4kdkJiTbirILCrdVuj3+Iw99ZgQ==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr247906655e9.7.1798286721009;
        Sat, 26 Dec 2026 04:05:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:20 -0800 (PST)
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
Subject: [PATCH v14 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 13:04:10 +0100
Message-ID: <20261226120410.773986-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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
 
