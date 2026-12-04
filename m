Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383056;
	b=ifP4zfMgyv0Hlmk0fVmLLKkjmgRcEC+qbYXigTKhUxEUVwCJb806i5PpdNKcpgqQXuP4
	 EU1RtC9gb866k8hJTJTU2ZUXIzMiTn7DE578UNIn5zj0Q2F0elAR5WwC16GiUUeWbmFuw
	 YZtXLIEViaON1Jvy8CqvBcxOxN/IpqjemOouBJRpq957SdKiYPR8WSDfTTvHUje7C2isy
	 H8sjLHLhtRhpK+RNIEz0ldwAzJ6hFRuxCpggDPufJJKzh3E22d9tKZn6abyH8sZ+exGPR
	 GvZ73fQHqADKaO8jAzHVei9azjGbjtXCr3hVv345wG6oPs/00a2L7DGZa1icwipnDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
	b=QdUR7x5RKEDCvoHUb+gJ0soi6bq0RU7UeE+1+ZAqcuDHfj7FPM50RTGN47yVliLRvb9/
	 17zIHlWj2HzRTk9F6/66NCjw2a1bq6Mvxvf2YMlrQC4KnKXuzWZ8j5zLor/24bgBOnK3A
	 ztuwiVlfbbBowCznHFC/gComoSC95iYmS8oHIP30hJARw3l+zR3OtAXRb2epfD1XojhC2
	 OPh8qmxdzPO4JXDE2x6iiGaWBUuMQapoLYAVSiQrzLaitYVyUYUmwUAv9jHmHJGMeMJuX
	 LbuzqGkmIwjUJwtJBuu+LRg7StIGW6l7TpbBw2UhpUXpcyVfIJyZFBMJseJIHTgeyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfqYSq2a;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8598606A33B
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8598606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfqYSq2a
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d1aec63541so394098b3a.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383055; x=1796987855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
        b=OfqYSq2aXRvexBuMoVVuMXvdvD5Z/U9OZCr2mSPrjJEej2p/LK3/ZTwbWZxF3hO3my
         HlelN7yOe9wPsNTRW73kkC93vOxJBXUKGr1huDMqRKFEDE84ri50/r3mrOSaiZupggw9
         VmSDwYiGmKJIV+0VvXOln2hG3wpvcj3GiEa9iZzWwGM01RGDyOCI9CgwC22rJij1+CWX
         pR9hgP12U9hJ4oEQ9LniyQ53rYNJWcQj9d7BUpEIo3KGp4n+1aHbQ1BzSpLkSPN0SVJX
         fBBPzA7BSOrVQCvjXokdxfhuUOiAHxqaDTbjgi6Mw1ncNdZ+jWT8VYWotNXHT3hQI0JM
         fhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383055; x=1796987855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
        b=WRbTfvlzCPjIOulL6+Bin54WvAVLHxlmO74fYEnPJAZ0xeMYQEhh04BUSsKw6U830D
         1jQn2siYAS/rTc9DFd7Wfod565CzqWN09Orkr9hBAnMQtD5gzub2wzXPvFeNnvFvb+zB
         JfTPsFjLbMdlwnhr3y7h2t5dNcgBf6smB75tnzt6uHp8ucYONvZ9Hxq95euTUUMPBJB1
         EhMHNXUBvoxl+LlFr0o0RDgyoT9o0oFMrAi6HDN8Qvx6bOfTq3Thv0PmuCMrSWdz3+JR
         UcAxH6DtsKN3VkM8SjsE38+Dnq+m8qKZTDIwua7dOozmIf5iUPOHTpIkghAKm3O61ukM
         XyZg==
X-Forwarded-Encrypted: i=1; AL+hErH4qcVZ8LiRjbgN0kg5aZkw3rYYY9MdVxY7tje+A/hLPgMV5k1B6raxDB/OsFjU0HzuXaiRc0ZsHIBi2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9N50P7C+9pE6dwFbOhg42GudkKYgkJ1UclraP/GeeHtGWCfNnx
	peODGYggrdTuLmMJDB+XFPiePDR7dRI2jptTTx/2m6eyUv4rMOsgBhel
X-Gm-Gg: AZFdTZfGRM62DAn2rZx3WlsQWJVmBCG9qIxrPaxGnf7UL5lKCKjFehwm757sWNEIdte
	/i/R0aXOZ0s7KjnE3xcQ4xKeWqB2JwB3azClWDyGK9Jxxikj31e3o3RK8Wha4Itp/Y7DYNmuytq
	yeYFlrAWgxRS9LxV4XBVBcoM32S7Ky/k27NiHuVgYJZ3hiQhHGSTvG4AYgbp8KdMxI2m8JV4y3r
	NnPx4moxqM/iqI1KAuNx53VoBPfk1JcApj2m50LRAq8lhhJ1vmb3u/vCe+QIjqMEmYfUN7m7G7K
	SvjeQrrrY74GkvqM2ICC5venJvaTbweUrwdHVgzQsax0q4uv3LA7i0rm3uV1AMDF86CLT0aaw1b
	BgcAJ0k/O5i26DOyVvfAumLqXGxcQzvyd93Py39ccIr0mBtuzk0Pd220f6U4ugThCTnC+z2R1gt
	i1JX53+G5IRqv1g/4d446xFjgfCMAQTdQU3NdG3j6ZA1aCip3QGuQVOSe3L0rlGftpXs2O2J3Y7
	rQtpPxlKJIL3bD7KO4OCh7IRnKWnaJyJg1NnSrsVjH5Y9x1gMzmBe9xhpcwgj1ceFLzlyBUf3gM
	6paNa0pc4rQTGQo/RoupynW+P/Q789ozeB8rioGgtCEBhyjJGCkpKxRSdqb6HSA52zMaUuEXgJl
	nhKMsoW2O9o5HF+aLZMpbo/jFUekdNWHU7xqPKnzJnh7q
X-Received: by 2002:a05:6a00:e0e:b0:8dc:e532:d65c with SMTP id d2e1a72fcca58-8de2ca51acfmr1740461b3a.17.1796383055022;
        Fri, 04 Dec 2026 03:17:35 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:34 -0800 (PST)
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
Subject: [PATCH v2 8/9] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:43 +0700
Message-ID: <20261204111644.63432-9-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering components.


 sound/soc/amd/yc/acp6x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..99977b44bc9e 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -381,6 +381,15 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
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
 						 &acp6x_pdm_component,
 						 &acp6x_pdm_dai_driver, 1);
@@ -389,17 +398,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +448,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

