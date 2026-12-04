Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383052;
	b=OgVK0oeDmwCCdzBngxaa1EzFFXbolSL9GxYPlEoF70HQJIR/H9XAqUZ2PG4uHPcYF3vS
	 N0HKp6NO/gOPGSzGUuaqW9zv1wakLkH7izmrxXCstv+Pfjr5Fu69NqEFpDnI7QDDqSWKE
	 IoNLFehFZuO+3BReZ6QNBmhNz/pcP5fe0twezyIAy/CIXLY6dWWRxDhQFXemuwQ2eznro
	 D63fQNa/ZEiTNeCpgJsIET9PAp84yTBL2cDDG4d0KmEAwEAIjli2z6+hdFWRVepUF+P4t
	 GFl5NNNgauCQW4wfl6L5XbbTu3ilXkqpL23dmMv9STpH9DPxpBxCWzER5lTPvtSs7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
	b=isv19zGJD5G/UWYhXrKyenn5wlDYjGLfo45xtlVjWx9VQaIXarER05mc8LQUke6hyS2A
	 54RNmMLipXRFhN3CVQckfUqMxvamkEIea9xoUDUCBrIo9b90k/O/7dcSHnjhfffw5r1M6
	 orqD39M8TJWZ9xIETDwDDi6EV2Qfj/KWF8JSnDwU1/d2lSHemsywMlti/iHf4M5NZPPVB
	 2HKNicUN9ajgr+0wqz2EmHqsVJak+l2N0bhdY8CH5yc6zrcQi1NJk7TgxCb8mCpu0obE8
	 R7udOap7he7VsBos5Fbdo5roRA8UuWDvwZGgnHA7P7pST1LqVmSPR+uqsLYgHEw9vTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1l7afcP;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB5606A337
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFB5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1l7afcP
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0634667aaso11300695ad.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383051; x=1796987851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
        b=Y1l7afcPeH5PCUzN76j7ZDG5mF//mbTpYnfBsvDfJ5kqKrUBjrxymldd3xACJ6u6mx
         qyICzCgSsDTdM69mNjlskCePPbyjANr4y6sloZMtKcWsWjM8+2oeA7Eh90b3WZrntURP
         E0yqFZZLgxXlmJsh+yXoAqI4Y9qIGSpIq5+N/GXcxCw9DzDjAK9Ojk29dUlwaoMsZrVS
         SNLmwhVoD5qPDNgbNktejuEqtZR/2QwUqyLKLjkZGvjyLRt42vMe/b5+uzJBAS1QaAft
         swNGivENpGnhegcF5ICwbiBc2hOUzMGuSc65ercC/+kEKJm/SCU2vJOT0Oqdu3wtyqaD
         NIJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383051; x=1796987851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
        b=rIRvJaGAo9O4lbM4cP0rQy+i4QHCEatZQo31xNB4W8IWShwwMPfnv2qVTE2jqLdkqS
         9pJ8mZ2LaAI5pawnX6kbM3SmLi51KwTXuLSrIi1+NUkYdh3/uBFjqrYmeG/xWmFI7/cF
         wJ+jBOuAOdfJBF/Vhyt74JLI2sxtS7X+Yg1QXoElK0ODwXqvdMAUPNJTEN0lHVLJrY6h
         ruJ9oB+g6mh7ePHeunEEzVa9o/TG5e9caUX/OxtYYe9QtXzRCXlshqXBPUDXwFdiOtPw
         PrM3pFQllYwOT0r3dc5HlW/j4sW4nVU44UksVUKl3P/PGsSfB/gAopDmDQEUQIp+8RXM
         YNkQ==
X-Forwarded-Encrypted: i=1; AL+hErGqFJx5EZ4FWeon6057dBxWCppCAbwsO4oJoPBas9IbPhpEWdGtghhL8GNQkCX2TURqAIHLl+8BfO90ww==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5vyYLZbG6hIJ9FioXay/TAU5aNnlSbk0VDR412Rxy6EUw1BeX
	1oTXnZv5y0DtF2xgkKKQAyragPIiFhxTRxuBpxocCvQq5t3GyBzW7Xit
X-Gm-Gg: AZFdTZe9KGibxu+PidAqZTmAafovZIeU4fW4gNfBfhnV7gpzN+2bfAXucN3DtNPQFcO
	uAsW/zGSEmtf9hVQW0EnUvBs6KnZ5Jct1AIGPNt1k4hd4Z8YYNMPUrWuavt764coW5IM//KN/Ca
	kKe3sIfYgJAgFkPWDWPtaHx6cbRbzryK9hTaA7YDZTQylKr8CtFx3WKaX7+EAfLxZ4AnXoSSVbu
	hJHE6puplOjVPydMdI0K1wpd+IecmUoP+8JEmEyerhdLIAPyO9iuWH2tzk+DoZ+2EWcVOZamgCx
	+OtTIrWgXLncHseXv5aXSbT2z1hNeD9gS+e4foBUC1FExW6jz1o6uZNkelXzSDo70r6eUlQaU15
	kImtM3UwCvFJdvofm+pSLRrjOzIdOh+rp3BVAF5LW5wTs9zoJfpM95gjX4mAgwO93c/DHv95vUn
	mKX8agUazpUjzgBzwWZDgwWFPcX2TRNY7CEOc96hA3JbVoZiXNevou2WG//7+WywPiVM047ybrS
	amNvxp7fWedGYFOdSRThKtBuFuh0p2KowxITG93O8uBK9N30yK67iKKziQNGTYe92v2XiJyu8Yv
	n6FPRRW8CHJqwibtr/9rdiMD6Ek8nNZNgvdLcxCGCWdAcTrJ49UP//VdS9juRJIg9SrSDIHcKrN
	a0Y36XlCrZNl3vs/79TExbf4v5ImVslIveLLWaYACrO2g
X-Received: by 2002:a17:90b:1d49:b0:3b4:4024:70ae with SMTP id 98e67ed59e1d1-3b5cbd2b4e8mr3918890a91.53.1796383051271;
        Fri, 04 Dec 2026 03:17:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:30 -0800 (PST)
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
Subject: [PATCH v2 7/9] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:42 +0700
Message-ID: <20261204111644.63432-8-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP5x PCM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 34 +++++++++++----------------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..c6a247efe8cf 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,30 +400,25 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp5x_i2s_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return status;
-	}
-	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
-				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
-		return status;
-	}
+
 	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
+				  irqflags, "ACP5x_I2S_IRQ", adata);
+	if (status)
+		return status;
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp5x_i2s_component,
+					       NULL, 0);
 }
 
 static int acp5x_pcm_resume(struct device *dev)
@@ -504,7 +499,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

