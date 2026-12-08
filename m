Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728487;
	b=geSU6Jh0LeWkgb97P5lJQnVnrgKVgrgToX+E1epi34Tborsu1Y+GqBROrbnjY4+omXRE
	 hWVtS9QzMNLvCcMsdSLoll9Jo1muFAz3x99Uw3zXVaR6v0aECnhoNuijVzYxQ2HwEWS2Y
	 pwpiE8BsN+aLcYIT+L2575PHkrdxYRBOVmv+aCLlXyXgVXA3qyunDScV0Xeo0wihqnUIa
	 FqtokeSn7S7JnlN0uFFDYvRykMtY1RI1r6Fx0w83QKR54Y9zIaOlXIpal685y7GvKe1fi
	 Obv+Bna9hk0v3Z6cAWIO7GyUZ5RV86pckXWyctYA6EbcT6zduoRs3a1kxBv25tFP6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
	b=MOX/09P9osgV1ecpmO+gGdqGiu+ooaNCxUumaa+mvncpawc15ylNcukLOIkVhszLcmbd
	 v/QTaek/7h+ml7FiW2XZ9bIP/AFwiKHX+KvOjBkT5vtZ5VX0SKtVhcq4x8SXItDeKxjjv
	 uHW+duCQEV9aQ10nL2H3HR0IjoTz567ZIn6mKy9RYjz/lI6jEHEZQK1E0kaoyW57VW/8a
	 KFzo7mxOER7hpe5zjKYH3B4NW/3yTw5NTKGRUWUHqL9skiH69TWrYwZXxnvRrIaB72ZlY
	 B2fuKdt6vgUt9TLDCnYU8+krjAYiobdVrKJFj7WgvKMG4rj2CYo0yEI7CvisNp37cSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjzsy6lh;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46ED606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjzsy6lh
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5462705ad.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728486; x=1797333286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=Pjzsy6lhNeAjaGvkd2rdSbNttIoK2wTDzSI7e1Y0LClGs1Aqi9/QUEg9bM9fkarEk0
         vtLciVN83fHtOm72JO477CclRSMe4nl6bk7nA5CMIMwnlSoR15px3rsiFpMFZt6TSPkL
         Qstgv2Ftd8V7kGrmMN+O2n9nOI8mVbBxRj7z4+PkhatAtboQmpbRsj20AWe/EpLi0JH/
         AAexXm3ww9DNguH4RIheuP6XIUcbKh6hbA/H2B/BaYgu0rL6cRBISG1AaqO7hp5kDRyh
         xhHBk31QgzOfNMR0ScaOOFuNkIS/wIPelp39tIPpkx24JfkDaog7LHGQRooQgN+uXSwg
         +1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728486; x=1797333286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=ohNJvYRqVHfOWrEwr+TiMxLuTJXcRUIMzOAlNqaVC55oVBRM4gxp6TJ8cJqUeZWLF3
         AlG2jAi8MQwQ1BQx7RC9YKWMISpsv+Q1w1hq6rlsuc/gSFDgJCTGf716iOMdwxM+JfMX
         6DoYIAOCRRNLreoj8rzx79e5YSri6A5eNYOkJuXko7vpd0X7V8wXWmkSXHI16tDET8yP
         +yCQ4H32dX7UnL3Qrr3HubOEpmmLLsAA1eujgact1pqPMRL6tNDKjHEleikdKasCZt3b
         CDqj2eVYfSYTa658cm4UR2YtYsEOJWhWS13wj7lVKuHgYik9ODV/Zaq8gpYQf+uKqqQd
         eE3Q==
X-Forwarded-Encrypted: i=1; AL+hErHPcu8zKa/CakpJlzotBXyF3OvXxHYM0MLWFLoC3DichxzSvzuCNZquk4YO/wUjkVppdCr8ys6Y3ZP60Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uECFzjFIcOv6+C2WpziD4dM7uFfDAMINrpcWL2dEV5h3r9H3vae
	5EruPfsKy++YOZLGxBOhcXwlSJxn0YiMnKGY1NelD0qvtWF/07Bhbm84
X-Gm-Gg: AZFdTZe4ppZ3Aglua6VTKSPWIfQ7h4h+Eiwo2YbXag100OcpgBMGKuOPHNXjkOf7IUS
	ribrspCxVrnLaOXQ31XTnw48oQi2DfXqliUg+dum6Djyev3bJMEFG785fl0EPCka5+VC+SRi6Pg
	gUOI4R3sPV8BfBRicUKL34Kv1k/jwzMc0oyI8bicEsKYelgynxThoJbVwyEOsZH/Qki0VPwY3y/
	o2j0V327thv0pmtYNoTEcfSxBhrALsODjZ8VJu7+TJxuuA/SdnLBXyZxUkqBHpT4xNPZPe74JwA
	XURtBa78N388RWQLKMwVFFsmsm9xGsoMZij329KLzVdsYq8elVym0HW2vNW+9iGei742T7uFtJd
	LxGUo/Mq1Mt0KKf1QXBt0IsmDmqKBWx8KotxgBzjkhekRV5XkDY3zrqw/SNcsY5rX/Trt4MdK1P
	6y5jRB1CproNiKizVqLcKP9MbhBXFc9NgFAgOVKQmgs2wfWCUwgRFnAhwc5FEI9icU4w5c5P9CS
	ZBsB0K0TUyqrV5w/vQ0h3Zj/yBtjwf5SloBuKlVVx4amsyKIfJ785VHtRZhmEr49VDQHNiN7GBE
	AEg7ANim/PYW3s4tnOefjA+cAlY6H/sMipn1ew3OMIJYNWs+2RSZlQx+TLlz4jvhzyl6gtCt+Fp
	328/u16uudj2+HSik1KnoPBJthVbH8HrlYzejw5y3rIUD
X-Received: by 2002:a17:902:cec2:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f3fe788819mr18976205ad.41.1796728486193;
        Tue, 08 Dec 2026 03:14:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:45 -0800 (PST)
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
Subject: [PATCH v3 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:04 +0700
Message-ID: <20261208111409.59054-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..7a3e8fa3c191 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,6 +422,15 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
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
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
@@ -436,17 +445,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +497,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

