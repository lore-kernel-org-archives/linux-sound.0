Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728469;
	b=x2cBn3kbqWSwajd7jF7mBhiK11yLqa7nUx6D3/OKOy0W4YPdblCKdiSNfGT1115ELqH6
	 2PMKHmYk2zjmko2IUN26NYk4D/2/aFaJuO/8HCkYgavifA91iqf/QFLlp0dOwFFmMiXx7
	 MUnZnlS7/rk0JLdbV3i9xyC+sE50Js3mA3MtE2Enl2/JoygiSLF9NjJqhQ7CRcgMYwJ0I
	 3odC9Ap5aWwu9OlM+mW5ubwN4xrefdo1jYmXqKxW4dhNvvYhpJFeeAFZ66uyVhNFWLQi/
	 9nFSgdng7MWYPGztrUzjPNoXY7N7s7cHcKXTewPmx7X7BMHPmWMs+jbbYV85lG/qxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
	b=a5eJ2ZMH3mnv06tQ3Dfe3quxx8QHvnO8gsEfqWqXCznmu8fEeyObwzWMzpviTqpFLvnz
	 4xXnLqI4crnMVjuOUGaAC9aRngJhIs+Md27AIvBbON+LhCPueOyoTljduEmgJ/2FP8mT6
	 wYcEChI/5NTRmKGh4lsWvOn4OVlevbQZ3Liq4TewQll8ct/bP5nYPTzVUazj/33vqCgjn
	 z/psPSSIramJJi8LQ/5GzX37t3e6WVRI/PZc00zykmiz1YsrOw0xdKf5pNSuLmoJU/X/X
	 LXBv2xSKw/5BwxTLXfS5wG1MG6ywK8GJtc1r0NiwW/obd8kgZalAm+Aite+QPv9pFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nNYY/zy6";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E574606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E574606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNYY/zy6
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so28553355ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728468; x=1797333268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=nNYY/zy6CGHhLJKmRVWozn0ay8//6nYgbERxbxSQooPXIpS24W0prrsXTPx/AOcmbf
         eNPPLMWITGYd3MnXladUJez6V+3RzjijqND6KKaBw5wo4PZA72n+sCmK0WLH/dVMni2/
         2XPnRhuDDTggUidviNsfNPFdWSwqYOeUCqPfZcgXnJj6PtKE8nbaukhDgXyO7dm4cGov
         cCC1Ywyzgoi2O/2H68ydeypSYQ7ppYz1MC7g/iGs+fyWKfaQlNf2r4axBsyWhFDqC/yU
         J847Ymp/1u4UOP+4Lb8sC4rEX903pMVVUsJg9HoJ8Xrh4ete2C7pn1E1wydBIR8v5s/f
         19xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728468; x=1797333268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=PUfDOaDsaiT0kKfkONKPi0Fi1rbz2LWDvbjkPnl7MWXQkZvDJmd9jaAKzqe5mqWg3X
         BFC+zsxapfgU3A1L1WFLNFtrkB3u1WlWx/zq6EhYCvvGcCr2jYs/Pyofa4PanWkSHN5h
         Z1nuxZPq4kHMM2vvUbxjNE8VkGaNMs681qH7I8Uj9VP+x9I0rEWK2p0F3vZONykTgr2f
         GVXGpiHL0rx6oFxahZ19jeQ14TFzDx1rYn0VVil9c5d2Y9K6ksUROeN/sZFwQXFXL7sE
         GxCM2vk/PRiCHJduZA6cL7Bi774mSki2Cs/ycm6pfOYd2Dioh4q4nQwVPh+4PbTejTsT
         IYMQ==
X-Forwarded-Encrypted: i=1; AL+hErFkezpzy4Qy6k3EhHkeLH0pxx526npknMxTs/R9eu4iUW7neP6G6bszKyc2/e7lpS5oAAs0ePlT1zktFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFntd+7zgZe0YXIUL39dca3yb9FqI4SM1eJP+17KljfrMrWoU//
	07//I0Ibyo83pBN6tWD+clng+r3a7D8pmpsc4UZ8rRkdfihAH6hVc3u4
X-Gm-Gg: AZFdTZebL0B0koApIuLAjddY7Pt/ze/AhCmhFIAKjj2AfsC6YXEnxkFWGUEnoB7Lf3E
	vtHuw59GpwGgAcTMVB7l9rKkiYf6zf0E6eH3bKc5nL6LelClNVbKHgC+1D3gI/zZF/EFwNJkBjh
	sGf9skMc3bW77Ubzhcy23wwiUhNrsfdGI9J7FPV0879YCpGu5DvkKYFqL5Gl1i2IrkPsL1oHh/H
	QXJ5hpdlK4MyrJOT+mw6puZOgO+OF/YlEavNpRDCfpV42bTSHh7EnMqcp9l77RXy/5ZTQ1b9Iv5
	8eokKXL+yA9xnRCR37NasMj9EKFB2EYpwggGVdU3JXxzbDhLThIqEQyxVKA+OglXQCq2gtjXUHa
	X3GUT1eH5h6o/vmW+80lScE5DEOizOwMPrP31GixO2UM8WYOSmQ6ZPrxItkRFrxcV7G55WSRMkX
	38QnCiA3wHpGUKxvLnww83L969Au4WPBR2MfgWY2DZhLXBJpgmYKfiAro9fuW1Lm9crBRPvxmAY
	L0vKM0TrPgM1SW2fB1lAstaarGqYSpBY38G6SssESbN0d812UFiD05hdP+tWbyRdkF1nXExPr6q
	GGXnYNJcf2oGnUeQ8lBGZbkaMpY0TGGg+SAuspISYRtxGH2Yl6Sj0yNoYQ6zeJ95fv1ERwcn9IU
	48hxhGTGvSvH8pEM8l4NVSGZVP55pFkrH1tIAkWAjEbAs
X-Received: by 2002:a17:902:ced2:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f1b9eab4c0mr141847975ad.5.1796728468494;
        Tue, 08 Dec 2026 03:14:28 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:28 -0800 (PST)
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
Subject: [PATCH v3 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:00 +0700
Message-ID: <20261208111409.59054-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

