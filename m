Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903323;
	b=kGFsJwkwYchqKOuQQ0MRbSdmJwt14HS6UCiiUuXcF6RBgdJpZD3L3WZPoQThErwqrT6I
	 tosD5HV5cYjbT9pJAtR/m5xDGDXzUh26FqFN3o5cmAzhJcgGKFBrXOEzdoVNuE4e+P4Zx
	 LO9OYs4ApAm+bQdzJTiwjlnR6kJsg3Aw8Lb1NNn0vn+jx9mzKkumI5OaLjK89B/JWxubg
	 +i1m6jUMsouQfeYXEtw5ueOg4eM5ZW1UsT5yQ84u6MFE+Kem4zIZ9HEUPx/y+6U8uIIWn
	 Z4Q2+WN4zOrPG34dlLqawpZu4PS8V4WF7xElbJojywf6zYGXwvNA9ga76jVFbONe52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
	b=CTBFFaKt+oS5xoSU4tZlSRz/83T6fw71IOTmggBxCgj3VKCULcQC0I7tfQnRlhHMtMXQ
	 JQz/ThJBFQR0gv3dPPjyf8ZLk3zR4k9/3uu5v/MQO1DEnvWymrObaVAiGm6RS+XxBVKSp
	 ROSjrYsnXgCwxClFIcOeZ7qJ0DVOvS9CjsHfLBMOTlqudRA21bmbT5qdh4FitqDiaG+7L
	 2mJ/jhCtr8S6J77q9juqFZW2XfJRXGzykCtK/ycFPBKg1tirRmDf0zcAC2H6gPIWcyZ0s
	 qP2k4U1jgjfJDO+FnfcZpthp9CITkVhud9pTQi5AT/OV/WPzg5K/J80xTrIwMw5u4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIJRwVYO;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68A3606A33C
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68A3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIJRwVYO
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0426a65e0so12435975ad.3
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903322; x=1797508122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
        b=wIJRwVYOBr5bHt6tNTbEYBg8EAmXhzoZhhgjO4OgNSJrmDmsotlUSsV5035DVxwZp7
         94XHRf9YwZ564wKuLgg2sifYadf2qR8UeozJ4BxRfAGNv4vvmKAJLUMMKhBX3dGYEDIJ
         D6xzTaR4GXQc8XKYkf3W9WynwnEFJnZEyVKCJQxRuujuZIIFbuM9qe4sZbajLpBjGVCH
         lt33KshXHYGOXdwuyNR8gMtZTSfUSdW0kZrLe16oyr4Ce21IGhtbXWmtKoEoPALlQQg7
         Wnyb2LymuCQZ0zc+SHlXyAyodjL6Q/zPiYuIDas0Gl1McM2Mu93hBJ2M/2+mMZzjJ6Q+
         +Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903322; x=1797508122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
        b=GU2lkdsUcAbpvwqkGqNtn03SE9D+qGEI0oDmuCq7uYPi2lBxlBme9AylXQVYiYn6Hc
         wMOtiSA2HM0v5jr3zAIF8fO/KXG8ZE7hKSVkT02nOVozC0zh3Z8mEf1d+6tCEwmP5Kfg
         nnTogFeZFJwAXXfZQ8CYamIni7JuQ+CrVNtJvpdisxYpUoasjO4PxvgMF32sS2TVHN5b
         JY/Qx7yXHoXBS0gikI1qM+AUmz2SuCjtBSLm/WgDDiKct3wSpjTfb8ksmAPuwl4g9HP5
         N8np4tUZQsKwZpWDopmlxdrc/BqQ9OEtLDU23EoWuV3jjWM7yY0vL+K/ez3OQm4BS1fO
         2A8A==
X-Forwarded-Encrypted: i=1; AL+hErGwsFyIue7tUtE/Y1mxbyd4Vc93hLIoVDeYOv97VpMJHYnAw9IqDbgFeiMugiyxhc4JRt8dOhVm63f59w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9iYm5fJBXnwT2nOAEmlhBUPLRCXOb7CeEecRztN5+bgkYKZGh
	nO+IobUmfApIu5L0CsGis/K+eGwn23JLFShikuItqsWc2ggsNzMvYrWJ
X-Gm-Gg: AZFdTZeNs12dBSKRZo24aHzOGir815LSWxsR5CK063A9jCNImzxyZePui7kbVyIz/RS
	7dj4364T/mb6SvVZH9uimFYWa1/GiNbfOcRxFAV2XkPvNxtB9kc1OQegTAvFcrxsQaw/Rm+RN6S
	3LYxRxBg2xUk8tg7p4YAbTDgBg4Ub7CaPpP45ioWDV9lUCEqLoCtG10CBcZKL/KBWghr/ojl+Ce
	E/PtIESO5a1mC1BX46GlUdjTy4JxQMnx/sSL+QZU0eK1TsJg1YwJ1ilgry3mtfzkCQ0wA9jN2hR
	n0/qEhAzzle6RK7nEz7YBl161ts4WOMkRByMu+RPmilI0pjZzJULefWSFmghE4X5AQz7yBmkh15
	iuiL8HYYhVHuon0U1cdw5OcJuGa7iRV3CWAB+0qR+IUd+CQT50mJUuT2EVv3SgiQeJ9+/AK76b0
	klJRLK9zhTJmpYUJJMvhSdGk74fLzt4i+/1ytGcD7E1mODhbn8n5680SuFRdIld2SI3FSrYbWpY
	KfQ0FXR5MD46agKjqYrarLoCTFfBRpJCNTvPaq/5J95+Dzd1BX92Qjdip/sIjmFUlogHkc30q/5
	VMCOkYf9DK5orAAYV+cuVPV+x9Xg14sDL/sYSutSvp4SnFAKNIPEW+ZMw8e03SDnuEXTGFWQj/9
	2TkENFDP9feRIKKicZCp3p9GXrWbTCEIlOavFak/TQHJ4
X-Received: by 2002:a17:902:e884:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f42c5b8246mr56466295ad.30.1796903322013;
        Thu, 10 Dec 2026 03:48:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:41 -0800 (PST)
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
Subject: [PATCH v5 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:58 +0700
Message-ID: <20261210114805.355101-4-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v4:
 - Remove the register write function following 
   Vijendar Mukunda's review.

Changes since v3:
 - Move the mmACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..879c7b456fa9 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,6 +408,15 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
@@ -422,19 +431,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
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
@@ -517,7 +516,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

