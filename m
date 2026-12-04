Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383037;
	b=Ho8qNKC3tNVJhhklex0ROkajJv18YCg6rVvyxqDfuGlnYD+TvWLnogQOD1JwUM0nfaUH
	 Pf4yAxvKMQFcSvrHKyB0aWpgsKFze0tpZ1SzWIDExvWPC4o8BZgu2DG9qDVUa6JdDqnXj
	 rSNteyPFzFwxMZGpTWVv7yWeu/eVdmHh1wVB20qLdth+srBDQ8XoAbKtVQ7dKhuqlXpSX
	 PDIGRM0ElVRVl+b/9LXbYCKUrQnF7GjQY+Hd6Byw0fW3bkD7hZb+0O9yIp2MKHCNPAchw
	 R7x0TWDU1uDlQ7SrQgNhmPVTr0qfm4n+dd/A14Ogg0r6P75StQkztCuLV2y7wFjldJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
	b=ccK4z7HHjeWtnAd2JEJdTMeC/wgSp9h+Pygy5c4u3TOm1GN/Q3x7f68E1+5CTSibmTy1
	 3ZNWa8lnQ6FFftq9wpUpwPiMR2ehCPHyduX3OLTgCsOIfc2P/wLMJT50xSt1gvjVSv1Y+
	 S3uOB34qwMZyWGxtENAqkfACtZcN6y0LQXZdvCageiKL7n/60lP5bBRfWbPHkEo7lT/v2
	 3FvmYmr3ZxHx7SgCfX2tar1BOFQxgfZSMhJEj+EEYhayqCCbTVRoKa0S8cQOCluE9bZNX
	 /zWEif4CNjC2TvgnlcDEvFwgiR5ZTw6IQWgqssE8HTEsvXvA4z/slb4+TnOF7BpOypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISWjD7xh;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E1606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISWjD7xh
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso443261a91.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383036; x=1796987836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
        b=ISWjD7xhY1iHOpU4cTzCHgMd9BTVrteGqbVhoi32ajSfl/Qj6ZlFwYwsGRLTgekvYP
         INnupfJc/Hrj63mYpRsQIHS6mYLh3r1BQYK/UKEzLRE9pwNhF//cw8ou6y0BTscZYROH
         /tTZEKsiuO3lGzxGKAN5eJf2LsSnVE0gv/i4D+3LUyhssg8kWV5wZXecnd8Pt/NjXuWq
         712G6xp9BC6TnZFZNUs1CRcQA/nFUQyF3gerPyPKJw/QIv8bZzZW9D679tJkspRv3PNu
         l/XhxpyaRA8pgnRGGK4KIaLlh5+zgRQ6Zhdvdq/VSlYgVw4MXT43I1Q+ZUrCME8fBGWG
         cANw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383036; x=1796987836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iDe9EHlT619/ngKmE+Zm/he2lVdZadxXy+F7/fTUu2M=;
        b=YsC/Z2VKbanOtFFSo6a/TMnHJYEJTTRGzc8DZYrn9CBrW1XyGJ02qc/YjxFzSZK2JJ
         YK0sk9HLn/K30rFTYiS6jII1lyeTByvYTD1SPebhVtCJ5wqfpUdSBTMHjl5QSO193kgs
         n5EthAf9DWXB/2YJBMO9Gd96sYDZl/aETJirqmbjt7GAh8gG3rlGU5sNRRcCHUXIGdyK
         dr9TxYrlf/7YN6M0C6tLKWyDR9qiTWcdDbUrfM4qdvK3L0EOuPufFqX8je0T9RuxkbRM
         FoXJeq5JmQkBKVe9jiiyG/aiGy/tECU+Ke9LK+kc8gEKSPv0HIVrwK7O7v8QNHaXAmmx
         W2lg==
X-Forwarded-Encrypted: i=1; AL+hErFDN62Jchg5Ro6xEpXUuavng52FUw7XkFlmkAMZBUJKd592W780APb05f+TiYO77VB6PBAKz2lX3Avacw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbs2KZvUmGK4c/YdzpB0FYqcpUKvCDRW30tRRoAOHf0C5Qp5OT
	8UkvkhTY6/hKfUB5vxVViQH5+kpjgcU6mga4/fdYTFXlRQAMrhIc/aqf
X-Gm-Gg: AZFdTZeWR/ZhHIUNvcOd+EC6hR7ufmYovGsdkkpYzjuQelM85MPUe1B21vU9YEfmSSK
	ocn/zTtrkBQoRGOqVPiBXKyIvhnSmjM/JMCKpJZ/pL0NLpmQPyJ0fIyBuYJ1cdmvAoZeXibBXZm
	daFS48jf7lup3kEDtByg9nOPnvULtBn/H1emMgKZ6OZNQW0rYqeLMTWRVdd+tQiCAk/IDSN42DW
	x+WVt+mT6eYGw/OM+UbrXlMwcLG3ACAyO4zXF59nteNE+iN3o+twDmjL3wHhO0p35UVcHABWYDe
	l3RxlYb7bsGis3p+A7O1oCHoPwu7DAWLEj/EQVOZZxZxeA3/3jv0kTQfr8klkKNsCOI7RrTbMyJ
	2SwDFwmQUi8ppknqeDnxSWxtt/eD0xrkYgkVa3q0+9LWakjPHjingOt5tR8TGeJnzIX+Yh0MBjs
	ZpvOamiiwG2SYkVq2aATsAXk2/6wxEpSlfseM+3kKipEI2S8q56Z4rryD0NI5RgG31eOk0tcOof
	mQu1X4U1rHVeGvklkjNudSrHzwZYw+Cs8tuAHnu3Fss9MzG4Sh5vCes9hVsmzm3D98ffUp8L/3h
	piy7OzCkdYwazG/O+5uPQ08G0ExkEg3BBiYHr8XuTUm6QG2RLx5UR+yKGZs0w+90tEAo6hWy4CL
	78M2z+v8qLIX+CNiHbR14kt31yQ5QqKZOql1UnSXLfgGm
X-Received: by 2002:a17:90b:37d0:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b5e06a234cmr1425297a91.25.1796383035868;
        Fri, 04 Dec 2026 03:17:15 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:15 -0800 (PST)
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
Subject: [PATCH v2 3/9] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:38 +0700
Message-ID: <20261204111644.63432-4-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to automatically disable runtime PM
when the device is removed, allowing the remove callback to be
removed.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 41 +++++++++++++++--------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..1555157d8316 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,33 +408,35 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp3x_i2s_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
-				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
 
 	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
+	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
+				  irqflags, "ACP3x_I2S_IRQ", adata);
+	if (status) {
+		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
+		return -ENODEV;
+	}
+
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
+
+	status = devm_snd_soc_register_component(&pdev->dev,
+						 &acp3x_i2s_component,
+						 NULL, 0);
+	if (status) {
+		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+		return -ENODEV;
+	}
+
 	return 0;
 }
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp3x_resume(struct device *dev)
 {
 	struct i2s_dev_data *adata;
@@ -517,7 +519,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

