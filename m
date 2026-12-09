Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823409;
	b=Y+pBujitIC+sWUl5IjkjnMCXrMUjJcm23Pwe/ElCyp2yiYBTrx4GxHzBT+b09yubSGtF
	 T8KHoPe/dR4LeJSeJ5gDtKh1Tvmx56R7VUe2FfaYWhkygZW2F+PBk5agHvIvpqlEvrTvx
	 QNioV57qXqbU1zq7+PNQoDA0D+u9g8d/H79Z2vfmReNIT1VX2tjz3J7D9YTNsTgKNDzFm
	 Nb4ypg0ecO1Nfdty71+hLYr17Wtk2QT5aIH4+X7ILVUutgaw+XyPZMZresTVldNVd1Iet
	 TrypyeAk5toYBlC9f7wYtjF3s/23trQSdc5/s7bRWp2rm0nmgZZOBkkX/3lVGjO9a7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
	b=U2oVJTngI5BPKlmZzmjoQ322IYMcdmnLfHBeG4275iPIGKpzm8ktrLDAfTAvJZdbgbW1
	 Ryxg0eZmiolTpVL5Iz/BUNiucTCBdK/qPKkBOrJU55pN0z4XlB2CNnR35oUEiYygPjTJ8
	 LBCRitWCk2Iyfb9y66xwR5wFGlS8yJNifDp/E9qob8Zfj/sRC/DbTokbPrSkgnlP03jT3
	 5LQ0YBf7gPSGCSP2g+Z/BXnkzEKlaxXFK2lfuN94L3JFzyDZqwy+sUDBWlQhz8kO5S+c7
	 aQ/eLJbjAY/VYV7c3WQNjfN7gsQO4C0jmG2KF5TJ1GmFPyA+jb+tFlPeFLU7TvWRktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyUu3RpN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9AF606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyUu3RpN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso1228726eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823408; x=1797428208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=kyUu3RpNGQMfnmoFvxJoAuJwpyceF7hnN+CF2Ex/S67aXiqpV430oBEa0Ks4MFBQ/1
         LAoX2aO8noU8NJ8r4vYDdC+gkBsadB+RsUTidlp/9TRAWPK9Kfn8RaH9YsoQjUY0oy8w
         ijIdSEmMpk2b44VVQ6JwmemutOIvhNXv6b+cyIFhizFGsglI2A2fkifetgOwH+TtceIM
         Q2UDBr7dyxPXz1LaHLAM/MTwFibQhPWoxtwWQPXU5rLfuqtj9kJaB2tEnAPAobMaDAZ/
         08uIfBfdKrMAe5xdSX21vwSaMvGgBBunw996tEhUkV0FdcZgW8XPlq7BDnovEyxHAEKJ
         5KDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823408; x=1797428208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=Uy5QHaj61msVU9N5ifZCu5ZVW1ktS/56AnC1RkLrTw1MJaasF5+M0G7RMM13KbFAjO
         xX+Ih9l7+rP5HuajW3bdQIsCc1l67gnKQnyVqDTM9DHltdvk01RktiECGJ6s+uJb996b
         GcYeviRqqqncHEeeONouCxX1ttTLIhMg1SMRpYac0eiaAcjv5LBH4DITD/mXEF7E8jzw
         C5b/zuqsC7MUFWPWGIFyEvDmg4XslCmXKSnwNL9PJWhK8e/6z3a+CVGcPBIG5nx2GaWY
         VijMxCh5pwZWo1lAIxgIrsIPbNCt4Qg6ZCcjz0nIk8iLVCMQvDj0l2GmB3Nxh9nfvwgU
         lLIA==
X-Forwarded-Encrypted: i=1; AL+hErGbXxIdDPjTZTC22aFPNC8gxHBNYWcoFm4zURnJctujoHIbhnilLv0KZfYB0mxM3hkRBWDlwLRm981Sjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIuKp77xQS031xEcvJ3zn0+pVSR+x9jn/A5eyzhIUtOnJfhAzl
	5RNQf0OO4LTVGmKB1eOgiMxpo85TZw+BHckdlsvGIya9ocJPH5hBkGfP7RVD9g==
X-Gm-Gg: AZFdTZeLFleJXRGJfmvInzaGCsUWDiLID9dIiB/Cj11N4oqeX3PYzUFXjsCv7aXYiqm
	071jfYV636L6XYukiHMEtD8ABnoMspeA8OAh0wbnRnjNE7mcn/vvAv2+AlJaS6A2IyXYz6JDNGj
	rLtCC1nhHeFWU6Gb6/RzDweBF5LmWdVxq1f7RIc5kbd6F1atWPoincRUxS9bGF7LTzjNamKDgtf
	moHiHDFKnbNCuX2LRO7Qo20UNpfGCewAVSCLE7aWVYXCyDMaFv/TMgfX6UWtAg4/bn/XZvaBOIb
	w7DuNAsJljkeuwb7LPjmLz2xBF9Er/i9vOL4/1JJgm1VASXWkgoZN2RsDwwCOcuzkTarhpVPzRh
	42zTzYE1ZaVsVG0VXa2LuJ0aug8zEa+rRaGoE/LnA+YBZ4BSsTc3zfiOF0b2L0BoFaR8Y+f3bQ7
	3BBEtwYS8Dsplczjoo8F9+r9OVsspblChxHaFL+oH8hIXzM2zOZLJ6wUBdT6c/7IEz7YaJ5krRX
	l5u6i0UeSLJ66Efw8c1HKGovDEYRY9tEUIINzBfUOmq/SZNoxZsGYcu4xXIU+9T5fkQVXuy9/O5
	tzb+cBMzBx38DN73NKP/rEYpkIaDEEIK0hS1ikr/s6ubXFuDJCThhcKtqoTbnlXb+JGwIxaZGoe
	AInhc6DGvgNLXSrf0G4qmffpeKzWzyk+IYPdisI7mxtjqEFOUJ+P2lBz8im4anU9MWbtz1JYBy8
	Zz
X-Received: by 2002:a05:7301:1c16:b0:386:a416:6c91 with SMTP id 5a478bee46e88-389ac00eea3mr5722179eec.20.1796823408296;
        Wed, 09 Dec 2026 05:36:48 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:47 -0800 (PST)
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
Subject: [PATCH v4 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:10 +0700
Message-Id: <20261209133619.1215-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

