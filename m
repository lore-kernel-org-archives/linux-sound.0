Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118292;
	b=BcckyQq0BJu4lVCHmSYBmNBEMH0pg5WLTS44CQm1VHIPIf8vebbmzvWaHB/N0jmIRV6+
	 7c8AXDSD70aCNepqhDmAO7rlmzqGfhwbvx1omShXfE/yuWU8gsmQuVUQBXPAmYhFfl1o5
	 113RhHAAXR5av93mzyfe+VC4bPN8cMS2mcD38VoR+GSVXHvO37uhJys0k8j5xwbbo1Jvm
	 /BsQBzpVZi4vTXLZoP8SADqLwG0iejOcPbsA9U3W1w/L31rVwt7pkRKACEl8UzSxuv7xF
	 ubp+RCYwLwbnruTuVOta9GS56wfctCtvXBYf8i4TvNe1Cz62ca3pFciGZuI2kF0HnaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
	b=2kaLBFRslBd7PjLYL+W/jzLCxsRTucT63ycOfUgBFKmZCgo/yvr3TrdnVyGa801SVp6a
	 zg1a5tf/13EUlySlR523gVm4NO+IbL7zYpN/nSQ2Pk1/7TMHl/LzB21XRpShudUlnoFQb
	 w/SW4tg81WfVkGPkuJddtrlr/4hWHaal5QtIC7Hh/VWfykPZLV+UW0bqFJWQyxujwnFbB
	 e9L88nuibRl5pV3Y1bPmRce4+iYFkO3r9QrXWzi40+9p/w0Qw5FoulXIJnx/lXDqZuM6R
	 euuWS6m8/PKRNOOsS2pyS/5wTTv+bKB8B25P95IdhHQYJQf+733i5Uv7IxxnWLSnnzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDsL2yjV;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F723606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F723606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDsL2yjV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6517861a91.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 01:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118291; x=1796723091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=qDsL2yjVfvPP8PWm5TUfSm1fWqyq+Z6sqyrm7T+7rUGC4O0EDdBVYkl2u0Uh2bzT8s
         mpIBsfJLWw70didUkZqBc+exDDqi6CgH77ZNJEBqI2tCo+3MQeQUGvNbwdpb55VnEJeq
         mq4lkOo+LSiYrX5BMcZPTMUA7ckRXDynXg408uDkAzKWio1IhtFoWlpsPyYhaitnIhG+
         uC4HmJ3Nj8OUG27s5HBx5mAQXOCHI+/zPQZBwKaccntyOs3lt+FGoYjx7d98Een/zIKs
         gqSWZa4jjhlJQ2FcLnuYieMFw6blkeMljG9naoHFpYiXoZkQj+CdBB3s2sk5THxb7BJP
         5BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118291; x=1796723091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=ozrF7TXrVazY091ZLel7Zq+AAn2OBZ+H5Y1dEHdyp3Zn0uhMtdSeRSkkuxbCAPipzO
         gkGL9DYR2jrKMj9Qhli3i2MLT0SS50hGdP7dvW4tYpFSQ37PqjdM+c+jW9pEjE/Aby39
         t8YIvvftHPlpB7vIe7WDcHVP9dQaTMYOr127gOAVOECE4FpgGfYvwy5SUnRawBJgLjFY
         05+uzXwwNA/1zh4FXBpy+xZw04j65cIxO47C+xEZ/mMyN+SfZZ5p9PhsfEhh2nzhaiPJ
         Vj05HQZZQzKWozsS5NJ48mUQriAwkt5jOF6ZzJar07pIzNqDcoQu7xQXafcQ7JWO2sI1
         vWIQ==
X-Forwarded-Encrypted: i=1; AL+hErH+MD7sDLBBfnTyswi8MO99cB5ClzM59zwLBTG/n2qRx1AXcftNcLxBjIpProct9/FmZsaOVvl4dd7j9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WEvrRk2czuKNIszL6DisQR5dN7pj/GQ7o+AGgYE1x5ORbC5pD
	9axCH7Tf/HNdMIk7lNcp0bba3chO1n8La4GBpMPVS7XAScb446GlQubl
X-Gm-Gg: AZFdTZcU5v/70UbTVYjjHr2Ro/Tb8viSCGj8Qx0/veRhDj3/zPY+HJcujeiUcxfQOqe
	fsvRUAbmkJOQ0SPp+vBd7vws0Iw0fomzs8ObUQk5DUvhtJ0GUS8I22DAh6Vhf/bUZiZA0uwvU6r
	B7qj8+7mNaJBdBbT7z3oNmfQJRh1f6AKfu9B4R4nBEIZf87sIycwxjumITsUyhbDKYFnfkajo+6
	8DCz0cBTKQSX6AhLPnU6ZYLtAzyzJlhoYZCVrbZAoEJ0VzLlY20k60xumDrSsP4+B8Ek+E+DocZ
	xM1XOr/m+Pa2fT5f8pspKLhUOqIhk7xV8zWYpaJ9S9tEVU16XJvSGi6hCEoAJAi6524gBTUho2j
	oxFwAcbP11DiaFt/ugA1bkyd+gxRMk/ayrHDxYzp/xYpz6odD21YcgRgUpP+7lAKsiCQ6glWYKa
	rvcgqTv2RXed8gvrtuhTACUlNH67tNZm06XmgoijSQ+7dY1WRqybCaNJJe4YCXEsrzxyfTHH6ni
	VHyjNJEA1oDLVN/AtWaDzyBgF9/trH+GFPT5snhG1QiOjEUpeTgYhjgDgm/dCkFhxsUk+rylIhA
	hfGEFWxRF4cYhBX0XwNBzFPwbEZNUfigZ2wu/x4bWzmxeFAVNAi5t8bwwEYqtCucoq349ifrqDq
	XVyAXWuLHo8HGEmZR1fl4ALIlNGyjz88MPDNtRsHLr9I4
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr71525a91.49.1796118291338;
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
Date: Tue,  1 Dec 2026 16:43:42 +0700
Message-ID: <20261201094343.26675-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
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

Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
PCM and component registration.

This allows removing the remove callback and simplifies error
handling in the probe function.

Reviewed-by: Olivier Moysan <olivier.moysan@foss.st.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 67 +++++++++--------------------------
 1 file changed, 16 insertions(+), 51 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f6f7d4aaa94d..467c3c583a00 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -396,24 +396,16 @@ static int stm32_spdifrx_dma_ctrl_register(struct device *dev,
 {
 	int ret;
 
-	spdifrx->ctrl_chan = dma_request_chan(dev, "rx-ctrl");
+	spdifrx->ctrl_chan = devm_dma_request_chan(dev, "rx-ctrl");
 	if (IS_ERR(spdifrx->ctrl_chan))
 		return dev_err_probe(dev, PTR_ERR(spdifrx->ctrl_chan),
 				     "dma_request_chan error\n");
 
-	spdifrx->dmab = devm_kzalloc_obj(dev, struct snd_dma_buffer);
+	spdifrx->dmab = snd_devm_alloc_pages(dev, SNDRV_DMA_TYPE_DEV_IRAM,
+					     SPDIFRX_CSR_BUF_LENGTH);
 	if (!spdifrx->dmab)
 		return -ENOMEM;
 
-	spdifrx->dmab->dev.type = SNDRV_DMA_TYPE_DEV_IRAM;
-	spdifrx->dmab->dev.dev = dev;
-	ret = snd_dma_alloc_pages(spdifrx->dmab->dev.type, dev,
-				  SPDIFRX_CSR_BUF_LENGTH, spdifrx->dmab);
-	if (ret < 0) {
-		dev_err(dev, "snd_dma_alloc_pages returned error %d\n", ret);
-		return ret;
-	}
-
 	spdifrx->slave_config.direction = DMA_DEV_TO_MEM;
 	spdifrx->slave_config.src_addr = (dma_addr_t)(spdifrx->phys_addr +
 					 STM32_SPDIFRX_CSR);
@@ -919,26 +911,10 @@ static int stm32_spdifrx_parse_of(struct platform_device *pdev,
 	return 0;
 }
 
-static void stm32_spdifrx_remove(struct platform_device *pdev)
-{
-	struct stm32_spdifrx_data *spdifrx = platform_get_drvdata(pdev);
-
-	if (!IS_ERR(spdifrx->ctrl_chan))
-		dma_release_channel(spdifrx->ctrl_chan);
-
-	if (spdifrx->dmab)
-		snd_dma_free_pages(spdifrx->dmab);
-
-	snd_dmaengine_pcm_unregister(&pdev->dev);
-	snd_soc_unregister_component(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_spdifrx_probe(struct platform_device *pdev)
 {
 	struct stm32_spdifrx_data *spdifrx;
 	struct reset_control *rst;
-	const struct snd_dmaengine_pcm_config *pcm_config = NULL;
 	u32 ver, idr;
 	int ret;
 
@@ -978,46 +954,36 @@ static int stm32_spdifrx_probe(struct platform_device *pdev)
 	udelay(2);
 	reset_control_deassert(rst);
 
-	pcm_config = &stm32_spdifrx_pcm_config;
-	ret = snd_dmaengine_pcm_register(&pdev->dev, pcm_config, 0);
-	if (ret)
-		return ret;
-
-	ret = snd_soc_register_component(&pdev->dev,
-					 &stm32_spdifrx_component,
-					 stm32_spdifrx_dai,
-					 ARRAY_SIZE(stm32_spdifrx_dai));
-	if (ret) {
-		snd_dmaengine_pcm_unregister(&pdev->dev);
-		return ret;
-	}
-
 	ret = stm32_spdifrx_dma_ctrl_register(&pdev->dev, spdifrx);
 	if (ret)
-		goto error;
+		return ret;
 
 	ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_IDR, &idr);
 	if (ret)
-		goto error;
+		return ret;
 
 	if (idr == SPDIFRX_IPIDR_NUMBER) {
 		ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_VERR, &ver);
 		if (ret)
-			goto error;
+			return ret;
 
 		dev_dbg(&pdev->dev, "SPDIFRX version: %lu.%lu registered\n",
 			FIELD_GET(SPDIFRX_VERR_MAJ_MASK, ver),
 			FIELD_GET(SPDIFRX_VERR_MIN_MASK, ver));
 	}
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 
-	return ret;
+	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, &stm32_spdifrx_pcm_config, 0);
+	if (ret)
+		return ret;
 
-error:
-	stm32_spdifrx_remove(pdev);
-
-	return ret;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &stm32_spdifrx_component,
+					       stm32_spdifrx_dai,
+					       ARRAY_SIZE(stm32_spdifrx_dai));
 }
 
 MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
@@ -1052,7 +1018,6 @@ static struct platform_driver stm32_spdifrx_driver = {
 		.pm = pm_ptr(&stm32_spdifrx_pm_ops),
 	},
 	.probe = stm32_spdifrx_probe,
-	.remove = stm32_spdifrx_remove,
 };
 
 module_platform_driver(stm32_spdifrx_driver);
-- 
2.43.0

