Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291194;
	b=nafuZDXN2FjpH6ctIYeWLGEQbsXSifArvu9Ffp8emf/kQDZ8Rw3czDs0GIS9U3PpZJMb
	 tRWqN2pcyT+77hhLj5G36uq1uqDWPtDw0nsyxCahve/8biKYPhRq26CQta/mdd632Tj7S
	 CJNaEuLulYO7uctKvl7Nw8csWHbD2PPp6iHi6Bim9mcCRPswbAWGDus6KJTrpj0mEb3qm
	 lKiSC0TS/otigmgLBMbqtvXk3VBAAa74nctu1KoZowaEH/592LIVIzFYyKnNPOAyuys+x
	 oUqC9wKxEmuqMn72fdr8DxN4HCvPU3nbij4IZomq1HfqINCUadgg4FHWeRDgJMDS38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
	b=ty/L4hJHKSp2G6crZ3AaVo5wJTWO2Cf8PG9wKKpjpBVt9/4o54WXo894WOQI1Of5//1b
	 AqUqwn1DS5K1zZoS7PmusnaZrolcKyefCrK3WJ2ByGV0ai5xuc68GB4wR6Go7uzQHhC/M
	 uNXfviB3xYxDuJSswS5fJqolvCc0qnrOpWgezSoO9qIZUTrxnNGBL8Z/bTZ0PP3XxEWZr
	 0J2rtniZupjq7aMrMSfoVZKwWd4B/YyPC0wRHWz/6q5spo6Q1jklvS79uUm7jcFtdZLf9
	 zAEfFiKKWPqGb3GLIdLtp+4g7+GwtTqXLeXvl//IxIeP/+A2N+JBsxxNivLzmRKGpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHPg7VSg;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5DA606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHPg7VSg
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7282456a12.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291193; x=1796895993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
        b=AHPg7VSgRMSDiF0K8LxA06UY/bti6aoqQE8QOeyAhkxsfd5F4FtCer+5UUWlZ3du8/
         5Xth4c/sVVepb6pclDkLmP/HmyPzoXPipvcN6wErjg+HO67VEW+FVO9tgpVLBRM5E4w8
         wo8PG8QoH4yCSBVWmkxdjHDVCuL97lhmSbhu4emEKY6CvPvoBpzbOZJznrWnPvMihS8/
         qcpRKG3Nd9qJ+K6krKk5vLQ3U6KxhmXbeeLuy3fJeUAVWQOF+1KsPbCPkW+1JUltApJK
         Le42k6Zzv2091ikASkWM/xRIq4EnHd6lyGlTxD+SjKEhhlrRs5RbC5XrahSkQcwhHGFF
         ngNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291193; x=1796895993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
        b=VPE7i55BQOoazaSv/RtqMHNSdndP6XsthS06HcGkYuLTVGiOcs37djrey7eQ08zd86
         vDYpY6J/DdJyhZvrCrjNGW52TfDOT6wx8KNLqlZOpemcYmWwuUTuh9tngyRAs44779Yh
         XYDHvDEDxBefIm+vpxPrSJjbfxT8IWjkR3r2G6WxrNpDRSexKdKRc1Ij+Tci/R4ameHU
         Fqhizp7Yt0ywFCdRZ3cfzojVUDhqmwO3hLE0shxUuKnQ6cbafhnc817xKNVt9M9ZGhB6
         QkTNIP9vx2O+ViTC5n8h2pVS69LWJnm/cWhyjLZZvPWr9Twd95JQx+qau3HYkp9qSvi7
         Y8MQ==
X-Forwarded-Encrypted: i=1; AL+hErHwVwJPPpGXMlHFX/YPuQ8VSJuCU5mZ0xunpqb5HSxyMU0yvxKwi5chfqLBZgWvBbwf+5UWruhzHHjH5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mC+U7/EBf/ABpKeoBSg6Znhu1MODdAgWjIOediOYUK4uOf0qC
	e5QMABBEdKkophtKcqrrHgIcXU3A4WeRKekzhZqF3eVArPUXcHzJqytt
X-Gm-Gg: AZFdTZepBUuXhWksZDXNeskBHVYCpn1FtwwemRr1wzM+5o76NqrtfLte4i4INrAhMml
	hZ9kpQLVHgbcxO8BCqVlsvgBc0P0ZWnwsStEAZ5nO6dxc/4FO7Z6h+t1y0q6VvTUv19Vyfxi1QU
	kooEb8ZD+wSeQdQ3bT6PnZWYqfw8D9+EGdMK0HhZkqFosvHMqdmn3997mGrHr0R+EsiL22CcVbG
	tZo797xKDhobWyOTdn7S00Vu4xphIOeBZw1MYIe0tEepwqToxO+gq2TI3BfaHGyTMP72V0UV/3P
	y99AAFuBpQXFboJ/BSIg1fqCbq6BsDAwZxeqrhJr+P5aAIsT7fteBEKlLUp8LDrzMDYwiTcTpBx
	K/Fw+HvWGglQIzqQgKo/b5auNfQRS2uZ5Kv9POvHH/n0MrQrthpN+uLY78Yd1gKcJeUP0KESXTO
	LEgIOX4Mhl7t5LRwXxFdFMcfeu92Gh83z+6nBine/aoZVARYA2lpmjjsG/jyndhAABktbE7loQf
	ZlGLlsnG4ECoAC9Mv2YYEZ1HOyLhykjoXiLvnUbG1NzAnkrBLNrbv2B1iOgEcVaLbfMWIUbbOTV
	RFcG89wSXOF8Ikrlxe/QCzMvrlqY545u/aDxi/J/6VY09WMM18PE+L2Z/slcKx4p88F7OZj9w5+
	JEVJbHlRyYG7wDGoipsIaj1UGZVaaHH17H/j0q7jbxsfg
X-Received: by 2002:a17:90b:2683:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5348b9341mr21175418a91.30.1796291193504;
        Thu, 03 Dec 2026 01:46:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:33 -0800 (PST)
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
Subject: [PATCH 4/5] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:57 +0700
Message-ID: <20261203094558.26423-5-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP5x PCM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..c52288c4c9a8 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -417,13 +417,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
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

