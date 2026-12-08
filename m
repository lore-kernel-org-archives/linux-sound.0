Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728620;
	b=VqFOp59UWXmUaLksfUC8RVRn9Izc6e2Do7lGW8O5DEkQW1ziReSI+N1cUXMO+hQNE7GM
	 kYSDQS8gDPxAVl16ThaGgtcNK0I1iVjOvqLd1NVvl/XFJ2riMY8rTRjUYPJnFDqEsrZ++
	 FDUjdy87ICn24kvZb3QlJSBcVCX2kD4D/7zDjo16aRUJWFt8Wk1JHXBcV8U2saUpCC710
	 rT4NMilsUlUKRA013JuUIHANaV+2y17/MUefpXjENG5d8hJ7iRGynTLSo0ZxLxYn5TS62
	 tDJMa7/t4rdSaBjHUImLUVxd0EbVJjNgNs9BX+hClGF8nOGdCQVXS4f+NA/w02h7Tnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sa+okhuSEA9XZS+q41CYoI9KPPqyw4Iwmtrys+btcHg=;
	b=OAt8Z/OySOyXg8sj2ZECAf/MNkaf+AdQQ8cpqJydEXiIMwkq5wTBASpb1a1EgWVAZxX2
	 rE6Q5uX1lUkt+5CoM230N/boErpo3fvemYr0q1Gl8nIXgIC++/5pYqXAiLU7DUcEfJhUY
	 JNdrra2CIkuxjRJpUbVUp9GqrGC0eH+tOw80uEt/UumxAreM7WTfnDHRxGnzgkB6ZcX6m
	 X+TaciFk9WPSTxMiQ3Eg5mrUxD2F5iRLVdgupNuRZ5UQZ1P7zxYU/WOU2bUqMLfw9NlWA
	 sg0VSyAlyPL1yKXWpZ1le7wpDdHPUJNHKlqyGYoMvh5qaxF6ngBTlQo0ucC78gIjXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtpgxmCr;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D341D606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D341D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtpgxmCr
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f041f88577so3960135ad.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728619; x=1797333419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sa+okhuSEA9XZS+q41CYoI9KPPqyw4Iwmtrys+btcHg=;
        b=UtpgxmCr/K3n8WK5vAhvyA8UJtLP/ei43DCcubcb61mImohHcKUG+If4bQ2Fft8TVE
         5EIqtFg7RxrdklvJjycmGI9APfS/5V3l0ScOoXpuInZEnfB/Eto3pWqNU3ZXCM7j+OEp
         tUvQMOlEVr0v3rSS9uFnWoPYmPkw2AHuj1D4B85CHdTcuaHxgAaaHhOLdAXGDh82GtC1
         qoZ9xjHiYgMNaljYUuGxNGLtEWi1vAk0m/d/D8vQTBiSRLmt7kMjAsvv7ncXLuvglU0u
         trwTRA5VI2rGguY+6EUdA8iGI93LLo8frsz1RQDtXjhtNsBbeJKqF9PLIqkugvdGZCE0
         5/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728619; x=1797333419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sa+okhuSEA9XZS+q41CYoI9KPPqyw4Iwmtrys+btcHg=;
        b=wmZANgMdZlZ3jvgKHYxiSdpirtmWHz0b25yhDgANezbtdX8CGgoP4n+s7lQQ8hhTR+
         cVofAHERh9/o0/B36Ehxkdj4qf90mE7opnupYIgPzKriC8OYr5sqkJlPuE+TJildg0u7
         TXJdDkTGXWM0Akrh7LjSOovL3TAiRzaO/klYly/F6WRmI+RTkPdTaSJBew+ys7WInvCk
         FBeJgzgjhEYx6vgFu7b3AWsOXJsP1oCnwY5QMOhcDSy57a+vbLWBeTssUIjd3M0xbPQo
         f3RlTnus/5Ci7DZdD36V2eck0CKxSVej6JUMj0MG7XTLifNVE9vmegOcQpDRpONmJyVj
         fvlw==
X-Forwarded-Encrypted: i=1; AL+hErFiZZBlftWIHp1WUhgcnOCdraWCkOD1R0D78+Swt29jw301RY+Rrypem0RJB9HcEOpKLdVmy8vVMj5JyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPmo5zSFYTmzWH5m4AnndLnu1mHI/i69lZtsI/268zLiN1VbO5
	L6PhN0//zwNd62DwiudGl1J91PngaXmtW5DgGuqUGEUnsf52pG8XOCuj
X-Gm-Gg: AZFdTZdl7ghylAAQQbDFa1Ybj8o8UjpoTboikHUWZfpAfwWAww5yAQh3Aif1qJYh5eN
	2Iq8J0vV3DzCl1KCI4iqIJyXXdx5h3y9MTtO3uasffyI75QA3pDvC9wRpwckHVdRoV29zghuwU5
	DTFAxrV9RoVPZAfrK7bWEndHKxaaKiI+Sk3Zr0j14NfMAcv8bLG8svhidb6eXtChUlXgbnc1ht8
	rimsgZiuR1jMfjBP0OEal2eN+Ni8y6tKIxsm0fwOkj5IjscmO2ied4l08Ere22PVXlTLrUHgVC0
	jw5bG9ktmQUvgZ5DYoAiRcypeEs1pl2Id5rKsLya5WpU31W6wa0aa/oM4xfZpQ2W4r3+h1LjNBk
	0sEYlkCl4ny45w0hni7RHcnc4aJ9+txrw+6rwW0Zz/WuXYGOoZefFKbtvUSQuoLZ8jkcxR2SaH7
	lmQXbHbnqpk6I320N0G76fQRan5zsO/jUcKNnYNN4W0aNnlc9eLKqba4wTuRXqP8A4ey1DvysX3
	V0hPG/BQGsSIx0qW5rpA/z+21V4BE3m8vqTA1p+vTkii40As1uGxsFpzV5tCMC4OmmxdVXv4f0q
	8/x0qsa+lHpTxz54W4BOAwsS+cJVp4UiegQCjSux4xx64XeiB1PFnj0rNH3sUyrOweDdbA6zZkR
	PcPxIR5oYjfJv5QfQf++Asobqyj6H67DFTxVLilUJ5mZWytABiVcxOcJiRzoRQw==
X-Received: by 2002:a17:902:f70c:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f1ba159c00mr132869115ad.26.1796728618919;
        Tue, 08 Dec 2026 03:16:58 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:57 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/5] ASoC: arizona-jack: Put the micd-pol GPIO only after the component is gone
Date: Tue,  8 Dec 2026 19:16:21 +0800
Message-ID: <20261208111622.1453-5-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

The wm5102, wm5110, wm8997 and wm8998 codec drivers register their
component with devm, but put the micd-pol GPIO in their platform remove
callback through arizona_jack_codec_dev_remove(). On codec unbind the
remove callback runs first, and the component is only unregistered
afterwards by devres. Unregistering the component unbinds the card,
which is where the machine driver disables jack detection again. Until
then the jack interrupts and works are still active, and
arizona_extcon_set_mode() can use the GPIO that was already put.

Put the GPIO through a devres action on the codec device instead,
registered in arizona_jack_codec_dev_probe(). That runs before the
component is registered, so devres puts the GPIO after the component is
gone. arizona_jack_codec_dev_remove() has nothing left to do, so remove
it.

Sashiko pointed this out while reviewing v1.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 26 ++++++++++++++------------
 sound/soc/codecs/arizona.h      |  1 -
 sound/soc/codecs/wm5102.c       |  3 ---
 sound/soc/codecs/wm5110.c       |  3 ---
 sound/soc/codecs/wm8997.c       |  3 ---
 sound/soc/codecs/wm8998.c       |  3 ---
 6 files changed, 14 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 72eb8b448194..d94a0879e2cc 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1077,6 +1077,11 @@ static int arizona_extcon_device_get_pdata(struct device *dev,
 	return 0;
 }
 
+static void arizona_jack_put_gpio(void *data)
+{
+	gpiod_put(data);
+}
+
 int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 {
 	struct arizona *arizona = info->arizona;
@@ -1149,10 +1154,13 @@ int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 	else
 		mode = GPIOD_OUT_LOW;
 
-	/* We can't use devm here because we need to do the get
-	 * against the MFD device, as that is where the of_node
-	 * will reside, but if we devm against that the GPIO
-	 * will not be freed if the extcon driver is unloaded.
+	/*
+	 * The GPIO has to be looked up on the MFD device, as that is where
+	 * the of_node resides, so devm_gpiod_get_optional() can't be used.
+	 * Put it through devres of the codec device instead. The codec
+	 * registers its component with devm after this, so on unbind the
+	 * component is unregistered, and jack detection is stopped, before
+	 * the GPIO is put.
 	 */
 	info->micd_pol_gpio = gpiod_get_optional(arizona->dev, "wlf,micd-pol", mode);
 	if (IS_ERR(info->micd_pol_gpio)) {
@@ -1161,17 +1169,11 @@ int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev)
 		return ret;
 	}
 
-	return 0;
+	return devm_add_action_or_reset(dev, arizona_jack_put_gpio,
+					info->micd_pol_gpio);
 }
 EXPORT_SYMBOL_GPL(arizona_jack_codec_dev_probe);
 
-int arizona_jack_codec_dev_remove(struct arizona_priv *info)
-{
-	gpiod_put(info->micd_pol_gpio);
-	return 0;
-}
-EXPORT_SYMBOL_GPL(arizona_jack_codec_dev_remove);
-
 static int arizona_jack_enable_jack_detect(struct arizona_priv *info,
 					   struct snd_soc_jack *jack)
 {
diff --git a/sound/soc/codecs/arizona.h b/sound/soc/codecs/arizona.h
index 766a29a23893..2e283748a1e0 100644
--- a/sound/soc/codecs/arizona.h
+++ b/sound/soc/codecs/arizona.h
@@ -385,7 +385,6 @@ static inline int arizona_unregister_notifier(struct snd_soc_component *componen
 void arizona_get_audio_pdata(struct arizona *arizona);
 
 int arizona_jack_codec_dev_probe(struct arizona_priv *info, struct device *dev);
-int arizona_jack_codec_dev_remove(struct arizona_priv *info);
 
 int arizona_jack_set_jack(struct snd_soc_component *component,
 			  struct snd_soc_jack *jack, void *data);
diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
index b52f1d30c3c0..e19d1c219d93 100644
--- a/sound/soc/codecs/wm5102.c
+++ b/sound/soc/codecs/wm5102.c
@@ -2135,7 +2135,6 @@ err_dsp_irq:
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5102);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm5102->core);
 
 	return ret;
 }
@@ -2153,8 +2152,6 @@ static void wm5102_remove(struct platform_device *pdev)
 
 	arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5102);
-
-	arizona_jack_codec_dev_remove(&wm5102->core);
 }
 
 static struct platform_driver wm5102_codec_driver = {
diff --git a/sound/soc/codecs/wm5110.c b/sound/soc/codecs/wm5110.c
index 34a6ef555530..0767411f7e86 100644
--- a/sound/soc/codecs/wm5110.c
+++ b/sound/soc/codecs/wm5110.c
@@ -2498,7 +2498,6 @@ err_dsp_irq:
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5110);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm5110->core);
 
 	return ret;
 }
@@ -2518,8 +2517,6 @@ static void wm5110_remove(struct platform_device *pdev)
 
 	arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, wm5110);
-
-	arizona_jack_codec_dev_remove(&wm5110->core);
 }
 
 static struct platform_driver wm5110_codec_driver = {
diff --git a/sound/soc/codecs/wm8997.c b/sound/soc/codecs/wm8997.c
index f4608c1f16bb..0bfd167c61d3 100644
--- a/sound/soc/codecs/wm8997.c
+++ b/sound/soc/codecs/wm8997.c
@@ -1181,7 +1181,6 @@ err_spk_irqs:
 	arizona_free_spk_irqs(arizona);
 err_jack_codec_dev:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm8997->core);
 
 	return ret;
 }
@@ -1194,8 +1193,6 @@ static void wm8997_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	arizona_free_spk_irqs(arizona);
-
-	arizona_jack_codec_dev_remove(&wm8997->core);
 }
 
 static struct platform_driver wm8997_codec_driver = {
diff --git a/sound/soc/codecs/wm8998.c b/sound/soc/codecs/wm8998.c
index 9eb82d46346c..68c49e465fd5 100644
--- a/sound/soc/codecs/wm8998.c
+++ b/sound/soc/codecs/wm8998.c
@@ -1397,7 +1397,6 @@ err_spk_irqs:
 	arizona_free_spk_irqs(arizona);
 err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
-	arizona_jack_codec_dev_remove(&wm8998->core);
 
 	return ret;
 }
@@ -1410,8 +1409,6 @@ static void wm8998_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	arizona_free_spk_irqs(arizona);
-
-	arizona_jack_codec_dev_remove(&wm8998->core);
 }
 
 static struct platform_driver wm8998_codec_driver = {
-- 
2.55.0.windows.5

