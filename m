Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903343;
	b=ZVJaoYUYNKUjFeRjZCuA+zoPHPn1trks2RskgJVPEC4O/uFk3QL5uM7WWlNs+9IJi+l2
	 ucuC3kZ9D/KG2SwQT22VATiXTbPN6xoyka/Iz+nzIxO4ZK793Zca2uSkuXmf02sPtMMQN
	 mQwlCmziYjFqb/NjnJYrHbzPV+kOSa8iJFJ82/B6Afc0dd+Ynn9kug7GAlkiFcEohLEpO
	 R5bGTedAh+O1AUNHxlWApvNzN8O5eUiDe6pc+pY+RA4sBUCK+RyvMP1mVuDwuZyIoJYbI
	 rRDPVIN065V3x/3XbP5/Z6RiJbHPcU/X1v62TMJGPQQC8K64BDc4KiyPC8cPOaQUNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IGEU9mXpNVD1s3lOn830tYCaNbeu+m6NjO8rrhArPEY=;
	b=yhjZax+59EawcvW+EdZuLLL0559U/pK5pejnEdTlBeFiYKSLURjMZpZMWI3rij9nGKgC
	 rfgmuWk+zBGmP9imN750JXFAIAEcMLAAgjahWrwOehDj/JTVG8g7CSTAqysH1xsvrAr+D
	 RrZfEtH06rtcWdyeHw6kzeY73eKUbubqsjxTZc5KYfxzpw7DtgPoqlbFR11RydTbfwuaD
	 NxWBlEfoc7jbjX2vij4HvTvQeygMAmXCSDSjAXeCsQkhdfZ3gYyFVWA8hPNjA52EPP6Un
	 rx1uY7VKvpjouRqV+YniKVaNoZ6RrEQc55QimhS4g4RCkLZPK3VdBSd0hrWq7EYv6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJpfzvGl;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B6A606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJpfzvGl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5698755ad.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903343; x=1797508143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGEU9mXpNVD1s3lOn830tYCaNbeu+m6NjO8rrhArPEY=;
        b=kJpfzvGlvACRFri4LJWjD3n1bCxqx5UC4D4haqK4/7Hiafwtz/31D7FmcHehgKVSJV
         2jtK1XvaCRgIu1YGk9W4c2ZgsQxJBWuhguRUAD0Ue2sHEyLNOLEuo7gQLg/7D/Dy6Jmq
         VoSIs83F7cZxCHWvz4ANCTPoz05Gfg0y2CIRjddXMXnDeKbxOcx8rzz1dAcyGrAf2cJe
         qxpmfoCZftcHeUPcSEk4jzFM5/zhZQVZwyFargg6WhBhe2nz051NI5YoO1qV7Jy/CvsT
         cdCB4ffz7x7/P0wlck+hGect9gpaoyu7DdYKiRcQjbe8lkki+GjmxpQ1o+kN/llZTVeq
         EG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903343; x=1797508143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IGEU9mXpNVD1s3lOn830tYCaNbeu+m6NjO8rrhArPEY=;
        b=RTCStK5GXJ70l30kKhEwIX/sy5ZzVIIkT9T/zZ32FUkoSXxLFNC6RxLybNQMoBVw+h
         j0EJ5vTHy7/cvyvjYLv+5Ddw5hgKKAEMuwnV0ZFWGScyfjPfEH6As7kAtfSwiCRpICqu
         FpQmCtc25diUEOVlRpEk+zFFBFzhYmR73+WwGZ4CrtVN6uMxY/l9bt19bWV9i7E+YPbI
         ntaU6THI2yWty0Ag8KTGFhJq6uDX2gVxg1XdGepTtGdfnqo6SnowPAvTRkGbIs6XBIvQ
         evIOzSCi8mWNgSOh2erlmiMBbDozcsAJbxz2vemmB58zeZKy7q6/RbeluvKLoJhY8jm0
         q8/A==
X-Forwarded-Encrypted: i=1; AL+hErG5vdSdPi1cL9zjjyEY8f4cK/BxE886olgmiVkOzz0bUq6nh53S0uLgvsFEixsgIJzAQawzlLM6WP/Jig==@vger.kernel.org
X-Gm-Message-State: AB4q+uESltC2CHKQyJED3daPqzQFrzcXEk7yD8xUdqmmR748J5BBuLTa
	OjLAk633mpkG/j8AMaNIYy1bAJw3KfY/qWes92aGYeD2rffXw0OcZ3KB
X-Gm-Gg: AZFdTZdLm4EFyZy7wHg40E3xNOq2MwWLDKqSYDXVNUtpH7/SvZwTlWjS58GvWn0jRrd
	B5yfGSinbDHEjhlQNUD7LUJezyQfnB2M4ajf4W+12U8ChAh0PM+HG7KgbfWYH6+4xScDdR+WpJP
	Z7xvNu7AvWHue/drI+mjR8T+gIsUIBvYwdj4tW0UtHxBQ6k6Ywvw1C5vBM9M0J2rkGXgOT3AscC
	MphldZlxZeMTYk/2Vtgenap1I0SkW1NtfpPDOrpv3+z39pFjDZ/9tU3aOPexHOn4G06bX947GSp
	vVApjjokQsWLqEuVFMabW5lDf5784BRi5KmZsbmRkM2uIV8rYD6XXmZydKzxXz9dzRo9IOetZDN
	8b/UWYHdas1JzkJ8fSC325dMm9TPJ6ZXp/T+fmBtDAwWf8BYyMFtNuGcr62hAYyyHIdPE4zBDsi
	OzH1e7ENb7BONgMdBCVrd5/TriEuKxy0Mdoaa1LZOYy7hvTvHaij/sSh5HIsHn2QOfzMXWbR9M2
	8Kb9YiPHeWvORMnUzED31+02AyAwle89SOU9ny3SsnLDkOTSCthmVB8pYI4EM7m1E/YLVi+ujyV
	vh2rAYoFcl/IpawaQ8Upkkm8jbQ5Z8IyyPDdZEqkWJr8hJEAS01SbsTxMODYSaUW77xEWGNlKkp
	uZTZ37szZ/8CpJw3/DPjvLVghxoaNkfgW5ybNEABQPwxF
X-Received: by 2002:a17:903:354b:b0:2e9:528c:b9ea with SMTP id d9443c01a7336-2f45733c81bmr19887425ad.11.1796903342883;
        Thu, 10 Dec 2026 03:49:02 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:02 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:48:02 +0700
Message-ID: <20261210114805.355101-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v4:
 - Remove the register write function following 
   Vijendar Mukunda's review.
Changes since v3:
 - Move the ACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().
Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..f9b67fa9259a 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,6 +400,15 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
@@ -413,17 +422,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp5x_pcm_resume(struct device *dev)
@@ -504,7 +504,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

