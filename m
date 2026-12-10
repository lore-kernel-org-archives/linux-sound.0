Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903312;
	b=FqM1FN9zJS46Y7uebcep3L2udjTo5ucFtfbuHqVEFLhIwaSWiOerK2zWaGZPgektPwYb
	 B4Ndul3pNw0B7rE301MmCUvRtYBv8Witkq+7dR4PKg9bzSm7U6hf/yZNh1yo6EOdMxO0t
	 3X/Q3cpETKJ6MTzM1vcHGnx8+14PLYEBIIMu7QIQCDeTKuYdEBVY2xLo6aEd2p8rEntCg
	 w1T0MyagbuFrfq4XA1YYcKrCnjAnb7vPqGu2b/yKrqBx1P+syLI7Zsl8YUKAzxnJDwQff
	 3grGijLwm6BxV6jtO66+KfAuWXN/GRPXAAAYmnxf0EZHyfvExC0XYTMpUW16gAHy3SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
	b=4tlR7oRDzyzTFxiDDeL+Y+aG9xvZDAEaAfEz6O92MNbVJzrMvUzoY8jgVX/QUpmCBP3f
	 h+GZc7JqLDmhN6Nkyv8eMuaF//EYnLPUrgTOcBlNjs51LI8rT+oIz1A9eG4RV5Ndd0J8z
	 +gaGPN0EyugTQZJx3a7iVAXtGa1w+4Th6eUScN4MFXeLonfJunOodqI3WBFfLbHULebi6
	 B/VxUjwZ5zKq6GufxPjzSuQLDuuceAlc2APUOsXLqO395Lh/7a/uNvkl+GFleMGeFrt4l
	 zMZFvnQE2uLSJx9vyayKrgcVyDp9/9bPW8tWphoo/Q5GLcFa6jrMbjM3xZnqMHNOxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbPgMcqB;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2372606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2372606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbPgMcqB
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5190565ad.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903311; x=1797508111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
        b=SbPgMcqBSIkyv14GKw1DeOg46ziRFMp/cZ2nZiB+FVJZdYnIIWgBj3c+kuK+cmQjck
         ASvyAw1hYsgkA8Y6hKMyukGfE6U0r7tWCoKudh1SpgR9ZEbrVzeCp8xssXw7s6VHgcCP
         HyBw6KPi1vI/2FT6XxUHed/n7lPl8dcfqn6o0X3P+uM388FNDR9J8wQ8+ekB3hRgtblY
         /Y/hqsEpsYG7ncbkMjwstL86XGrJvCToY+N7kQ5pI2HENrG9vchaHisSSSUr0XMGKkgJ
         FV3bukXEYoUKSoaBBbiAsXLaubsj+6Z5GRRtbyYnvV2vR9hHJLGPu/Nx7JDX3yVquYg5
         ojKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903311; x=1797508111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
        b=Ij1vGBD0ndgR5c18EPo09FK6/bEdH79bQsnznoFbD81mvuKIOQ9sF9D3j/3nlXGF88
         I/i0ksMtd9MPLryYBNrM6Mh1cXLdJeh0eVmNzsdO+QLeh8DehhzZq+Zffd+I9FD5rbXj
         ZfAoMK0Xp6qixFIf2ppzlUHu1FNYCqrOh2A+NZHEtGIGmoUtl6yexz/KQEPcsonsVMMv
         kJqRdJ4NaqFbxPr9ipqc5hI5GT2wOfOb+YVtodU5D6ci2zyiXFjTp82KCLJ8ID5zETHY
         Yvpt+WTVGj6Hvry+GJadsiXLDxSBXuVHYIhemhvwa0MX5t8XbjPcDSYMo3vd75Sk74Zd
         +UIA==
X-Forwarded-Encrypted: i=1; AL+hErGdi9xKEQ0lgky5VMyGzVTF29l+Yzug2wQDSUzUy/Ks47B2n4JCDcpQCnEyl2EEdZeOMV4nfe6Fy+lJNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZm4LO7spPLdM88TLP3kaMFIo7MOzlzHlLMUxKtBOYUGWMaoYe
	nFUinZv+F7S6lrP/xAkYRxseOCbx/G+69rc5LWyJHiq7VQ0vnrAYmj/l
X-Gm-Gg: AZFdTZc5gA5Scm7/k4x7dUREHdaEKaEXl1ayXRWyRmxtWzJ1Q+kr0Jh7ZhEh01rq7yg
	iRFCmYi3g3CeU/BTt5kSqmW6k+LUItIFl3cB55OhAg17ruyg+A9Ij7tQoslaXCqHMDe5r8+WCnb
	PwvB7P9lGsZyfZc2lnEx4PLu3JqbfOtVL27kn6HyS3K1UFN/BO36bUfvLWYlJCFdXHyU8078WgB
	HSQG835wQfSI+1iLP5VvHLMbpgFo1kgUlZIAiu626NfXu2nUyhX4WfWfTdkdrbmwCkub2bVqMb0
	myddq9fnXOlXki6jeoRLEb17ubWDNhvGS7ZfilxWtHDzUq2aMbebb3y+FlVdX7MVXCtiuc3lpU4
	Oju8gvQM1im2cLyMkhXQnX30tVHBWefbGaGd0sPVhZzR43hD4urwXc+A7rUqQ7zBcIxhnUw20XS
	H5A6duD2Gze1rZ1YL+g4JPa+sePTLXBuWtstipOMSXVuS7+KrzX5q80mZdESBBV/hHQI/nqext/
	MjGUXkyJnIGdhOvVbPCTNOm6IyxDYaiP9r920o9F0Ny18jj3OlA/9fCNyNfI0RzUjQlTQUQEcSi
	bAmuPcFFQnRUm+4AoNJhvLlsBZV5ntsb2v7tKI52MlA8BeCM2cLEkvDX10sr0izW+4jnKvCPGec
	WjeX8ZFvy1KYGrETS2Pw2cDj0UB2U/rSgmjAnZBM1EqNy
X-Received: by 2002:a17:902:e54e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f42c55432cmr67317075ad.56.1796903311253;
        Thu, 10 Dec 2026 03:48:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:30 -0800 (PST)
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
Subject: [PATCH v5 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:56 +0700
Message-ID: <20261210114805.355101-2-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM and SoundWire DMA drivers
to automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Enable runtime PM before registering components.

 sound/soc/amd/ps/ps-pdm-dma.c | 21 ++++++++++-----------
 sound/soc/amd/ps/ps-sdw-dma.c | 21 ++++++++++-----------
 2 files changed, 20 insertions(+), 22 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 359ca10b9ba4..6e2e08c097a0 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -388,6 +388,15 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 	adata->acp_lock = &acp_data->acp_lock;
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp63_pdm_component,
 						 &acp63_pdm_dai_driver, 1);
@@ -396,17 +405,8 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp63_pdm_resume(struct device *dev)
@@ -455,7 +455,6 @@ static const struct dev_pm_ops acp63_pdm_pm_ops = {
 
 static struct platform_driver acp63_pdm_dma_driver = {
 	.probe = acp63_pdm_audio_probe,
-	.remove = acp63_pdm_audio_remove,
 	.driver = {
 		.name = "acp_ps_pdm_dma",
 		.pm = pm_ptr(&acp63_pdm_pm_ops),
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6c510e6d9a18..6b78b2d49b12 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -672,6 +672,15 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	sdw_data->acp_lock = &acp_data->acp_lock;
 	sdw_data->acp_rev = acp_data->acp_rev;
 	dev_set_drvdata(&pdev->dev, sdw_data);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp63_sdw_component,
 						 NULL, 0);
@@ -679,17 +688,8 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_sdw_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
@@ -795,7 +795,6 @@ static const struct dev_pm_ops acp63_pm_ops = {
 
 static struct platform_driver acp63_sdw_dma_driver = {
 	.probe = acp63_sdw_platform_probe,
-	.remove = acp63_sdw_platform_remove,
 	.driver = {
 		.name = "amd_ps_sdw_dma",
 		.pm = pm_ptr(&acp63_pm_ops),
-- 
2.43.0

