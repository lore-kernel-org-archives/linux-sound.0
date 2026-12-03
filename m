Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291189;
	b=V9gNV/65f7xFlwKfrV8qCCPkGBLnlMJy63IGEIiDHucXjPKCNnVDLjkSxmB6JuTLOr0t
	 pD6+kx0YcmWCFaqLFxG5BtHrl6D1L46XCUjcw9s4N7ukcLuuxvBO8l/X5VfxXZf0XRgGU
	 8DeHD9QzDx4yiSWIJfr7gRQJX0VGeFlz4oL8Ikg+uNia1plysoMgteeygviefqxKhXGx8
	 zfMKzAvWgNoOvyuWdo5KnqsBE417MOpBfjFEdGt8VLpjdj+tX+iSy4UkYkVXBzggvp6Im
	 4vhcQSN/sHFwb8uLBE6UE/D8tBUchTZFwkcOH2cwkg55sUGBTbJVLGDuCSaJzqh2k/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
	b=yHF6NYyGt+2Ea+FSJt7lDXCxcdr6RbazR+5kdKsXOEwqA0ptTnPL9EE9hJ79HimCv/7N
	 aIpHXAdfhaxdP+/fcSYU3DDbIVUfizqC+YiEwEr/+FOOepnqzC//wgDdMrRBvzjB0kaD8
	 ZauTPp3fUIrJMxhyPrDkTyaO5rgTnIgUXgLeuhisfuHNwMvqRfVzuwUhYzRP7FfFS0D01
	 vXgCB3ZmlLIoAnsg2N1KoKDM2DteG4q0DJMXB9o5xsoZMQB774alw2sU8m7Qu6hkx4DiY
	 UpBCtceYwO/w+JUNrqTmtJXqQW265Ny+/fZnQPFK4Y0lrVkAApeQEUXyCqXhrFjTy/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+H6q0Il;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF25606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+H6q0Il
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03f3631b2so70552485ad.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291188; x=1796895988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
        b=r+H6q0IloJ7kVgHRbnYp3iGKfmb35D93haw/zrchHPSWg2nAwoOoBT43dHThsYuQjH
         rfr8BvroPZGJrBtWU7GuyfADlBomcLEmuHiDqxa6Z4IjH5D0hDWaHXOUwH+5//YyNgrz
         KX8I1ctZfXvq98KnTg6J0Oj+89IuseXkGyKdN+Sz77Ht0nh7E9/sVpdUzDOkChstawMw
         s0coSvPuWrAlwL2GYiv7KJGaMhPUNbb2Occ05723ZP19kTgLPkoIKV83pe6SWuvJy8qD
         o7jbvNdRX40ytGoS9zBXGGUEFCj4/Ad+tsTzbPm/KcBU/p+3xoDR29sUopsz2hU8xJLa
         HcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291188; x=1796895988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pB3iNcW+15AQDGG7WkkI51qPJNJ5u3ZXjt7HvKPZRyU=;
        b=kjPHSs17OzG6gJ/fs2cGpmuR2UqyeDU88hCjEIOG95siTgS4WrvXJ57huuJDzNJb3o
         hn7G30xIlckCnXcm+WCbhfHOdhy1Ccqe4CekLHUtWwrM4vNFjd6LXfzTReSmGxGrpwrx
         saXuhbYmUfis+zqNz5s5k2d/PiVkGdxnAyuD9DL+Gw7YwmwULxd9m3pCvA+J3xm3LY83
         3LRJ+K2T4avJl9ZuSAnlRhMnL9XbJN7b2Elt4qHHubQO9m8iKFD2x0fOZFfi6D9igd0w
         PWQ0wIRxKke79sL/+shZJ8z9V88rTffkeNtXMBjEbcloDlGEGKPhQ4DatjsrZmujNhTR
         ro7Q==
X-Forwarded-Encrypted: i=1; AL+hErGNBo1p0+kMYrW2l6z2MbChTGE61BKEO2/7jPOM+iPnmgq+CAe9yUr6k8+6pykSDRKstsG3/tX+JvVj7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9G8X3Ie9zFmqC7Tw7UosMsYLKVjMxrm6MyCbg6QkA8fDqvYfU/
	/9LXnbx1mp4yJO0C1F3EK9h4DbtctA4C8KNERomMynWERk+fTB62ACTa
X-Gm-Gg: AZFdTZd+H16Jb3lDTU7kABq36jmBdZZ7m5q1zje4WKJWizMgl6TIGjNnc8aE+ZmpUVZ
	LLI2xH0pFJ1qBLCEh41dNyRebfiN1K/RAwy1AmHamLlnvSQ7JA1OVUgmjHcbvXt2Pk4s6620vNF
	La0RTUn/HcevkA2I+jybmSh5CQPGCeKJD+Gkok3zylKflUyR9hk180skJksfFL8ghbvwMSueW50
	XYsC93Mv9hk6TVmwr+yrdScFEZAN4JzdLQIve1g1v8W0IXm+S1F/Ham1nicfSicQ2AGJfZiIU0C
	04eARvIv4/o/gou5oSUuVeq+X/8E4T9IEf+V1FCPS9p4SeQ1Nj6aHDTJUuiqpl59LQ9mpJ56w1g
	iUE01LDjywZHMc6naz4B4rnInRt1jjnRMhFl3VhzDVmbYYKY9x1LEeUw0Lcow7a2E4HP3nI3G9S
	7y2o1BMP+upCmXx2i7pxaJ3UKqG1LD9qiC729+6MqY3QfOqEs3XShi5ogipuKDV61jXJHbvYSAg
	dAjLVRKYOdu3rFz4wcKcmlpNiUGiW7LWQPyB7n2uCbqKdkAIMnzxriNO2ViToV6IwRvpWnD2fz+
	E3Bf9QMuU5vESU3UYDsoaRN2XqnFqZxFD/giSzghKcIkuZ3UPsrXOy2fznuI2h4SMa1RVaO/XRG
	YUSFrvE4E2TEB9sT/DPS07rIarTPKYChUoOvzNTaGs2g6
X-Received: by 2002:a17:903:b4b:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f03f270ac4mr414056905ad.68.1796291188440;
        Thu, 03 Dec 2026 01:46:28 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:28 -0800 (PST)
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
Subject: [PATCH 3/5] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:56 +0700
Message-ID: <20261203094558.26423-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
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
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..f6e9335d238a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -440,13 +440,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +492,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

