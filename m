Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383029;
	b=nYwEa8M7G9ftNY+GVPQ6OJSHUpJvqiRjaRCpSNZYuz0WOTD4j8JHgPxddOQ5xs9n7AmV
	 dN+X+IfmNz7T09TNyu0oZiyGlmY4UJqOi6qrXZn3eU/Zx48yIudt6mCVRM5FF+yBAunBw
	 iGJCKHisASEE5AHc6+uJbbOirZYfqcG5NTCaX9DGbDQCI2JNbdf9+hTnZbjp43cHMjC9Q
	 RMnZ3ZE5RGxjXFBGm2mGEElp2XjYHBj9/NmJ9NPSwKMwZC8PtsogPDOVrqKHsu8JZvqGi
	 fpDOhbUlInvvzWf1i0Ld+ak51JNNXxYxkhjL8coJr/iXgfcEhSdhiFpSEbAHrQ9p+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pfXsqAbtHi4wljtAUBcE4uzUw+NrKt85Qbziz1C77a0=;
	b=acC5ckXK1qxL53uICDo5dBx5grxkULWMYJnnNE24vvV+vmfpeMGabHwg0F0P5FbXnPlp
	 V8nkyyW9ZWGFcANNjw1KMigfcQlh7LXZoBOeo4NXApo8pLZ8dgcw+QuUghAOSxthRWtIK
	 /jBAaks73npcp2MUuvDieoYTVoRfGA+1ecM9SCh15BgI3+Y8t0z+Lzcp6y5Xjgx3Lco74
	 ROfNFzz2Fsugnu8jeJDKUscIPiaIrWJk4RfHKRglrIUYRGB+03W9FZL6l9lmIwbukHHM0
	 hkw28V+/1QTG4c9rF+2yKWstnCNCV7ZLnQsFya9uLtKkm4nevWYxmHF+bMd120gtIdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxlo2Z8y;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8575606A33C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8575606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxlo2Z8y
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-89d6bd67045so467918b3a.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383028; x=1796987828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfXsqAbtHi4wljtAUBcE4uzUw+NrKt85Qbziz1C77a0=;
        b=oxlo2Z8yewVk9nJ8lSKcfoY5cVv67Dk7+VMjxrRCb2zUsnLgNms29d+vBW28rgZMZQ
         5jguBEfEi2SFyx3901vuy2tgvq3e6ngoHM1Eynygu/MadwtDOkb2gKvahNhtnJBzqT8s
         Dxa6w6b2HxAmafQd1E6PYNc6alOuQeo985HGys5de2LDJ9CK9GVfGX5VxkeDd6FFdqCC
         nflaXync+5nnHPrnhklAOFoUQxb0X0KAJnn97rSaBYEBPDlUgGDLvL/GQ8ixVyOlzLvG
         njSl0//xYYloU5o/+P2rD3QaMncOKKDsl+bVyj8WuaQWBZgd9MM2o97+4l1M6btJFacN
         Vvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383028; x=1796987828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfXsqAbtHi4wljtAUBcE4uzUw+NrKt85Qbziz1C77a0=;
        b=gsEZVPZoInvoQfIS2bT3nk7jY7gB1gx4OxYEDEpiRVhiy6cUK7V8HYkz1dOTxocYHb
         jK4QoZgu1ngikz8GYxaXbfuB3TlBhhuFkVu1tkf3qqQP0EsI9htX2OkRm+6//hTeNVNE
         y7lOUMh638TFfH0+xffGXSqF0hCYtijLvwNqa+lrjeIx83/JKyJjMkgdu8dWYzDkdMkY
         c0lRDnb9zkVwKOMS65+JvFkKjLBA54F9rBoXdKBdNUW/D0uI3IzfelBo/uKcPuEm6bpd
         V6MYrf+cv9MaBjt3n9/Ia5UF6UgwocmWd65koWHAUIlZL08QJDAg5sS2LfiZoMyzv4Az
         QbGg==
X-Forwarded-Encrypted: i=1; AL+hErFm08gkaUOqDBgKihYfyNBcyBGhYqCgwS+IVFH7bNv6dA9uGnB1eBQgZT4frE/Xl+SQVj9kJBC4jXUq1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UD4g1gLBVE3riAc9gVHu62LjA3cRrsP+h3cf7NHcfvYYXM/Re
	gTd3WcwmKhEPxkthqjB3w7ueGvnlCRYXl5ntGwcvWc5hB4NnI8bfla2D
X-Gm-Gg: AZFdTZdTcN7FnLcOLUf++otWrztrofdJnCnoVKpcl1Dxkp2WRT1T1ONc3myg0fEXp0e
	GsntiBybChSvB41liUC1TKDQlekmBA2HaI5wQ2F0ShtBQQvJ2XuEIbX/JYSD4n8eYpk0slvyD+a
	SOocBBphr10cWBLgffmBZp23xqAVkSpYwJsmtvYi//4n+/GWpjdlN160l9nkDwPwxVDNq56XgyE
	GVq1ypgrNhwsuIymI3xLXXCMRlOikXCebVH6fZ/QNL0dH+1eQb9AsCVNGQb0xmzCE9YOM5WNEj8
	7rFaRgDe2RhW9dDQlrnCIpOiKpvZ05esInNSOAyiI83IIHOJpjW0IuqrVH6kWhaR9zI4+Ng9UUg
	RYaoc/kIFyBEGfxbaUPXKK9dEvC5gPG5S1czyFQ6djgMmoDyRlDlTAi+gLXzjzr8/EUAQnRdK5Q
	McWpyb1fbEX4o0BiGDeaOpQoCv82+tG6i+SZofrEnii1+m6TBCWRx2X7ltKE4QEgviOVf3Y8KHP
	gFCXCBgfACE1GbDE0ZH7KnbHdICggs+b3XvlrpfgoDOvY1mxJCJkbN77a4kh7hKZnO/iq5Iw1HI
	0ue82N5FbqslHHSevhxmJL/QEoAZMS9D8HbQ9GCss9czEfZb8xA42FjNZQyPezfpHtF6d7LrgH7
	MLE6qkEgv1749oQ4YN4+/v9lfY1/j4CebPhdjP8N1eMlIzg==
X-Received: by 2002:a05:6a00:3e16:b0:89f:526f:d6cf with SMTP id d2e1a72fcca58-8dcce0745c0mr3344329b3a.42.1796383027974;
        Fri, 04 Dec 2026 03:17:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:07 -0800 (PST)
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
Subject: [PATCH v2 1/9] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:36 +0700
Message-ID: <20261204111644.63432-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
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

