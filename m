Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903318;
	b=bjFUOhsDCHt9dAfvMnZ2/wpnlmOyA1gmkfAOHw96htywgO9A05AOpw8e+ECHL86rwG7j
	 cie4Gh0pFfozeqwzMTiHUqznaI0mnHlwdMgr9tmikCjLYzIfR6YYduLaIp3t89NApc38U
	 Ki5M2AJTXip5oTlHA0FWNRCYIdEtGpBkA0N3jyi8kKxsqPPa/fSJyghVxc/PVoweiXOFs
	 NBYzfmbhKijkuSeni1+Y0ePTvRH2yL0wgVD5AePS4WZCxhusJR1usJVSpj8yMCIDy4wJl
	 aRwyd6fGDFl23bfhfApoKINNY8VSQakoDlb2tgiLN3Jb1VHkP45vJ/KpgVSIbLKSB7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
	b=lCW/ATi7sIszaFh0c2eTfJ8AoNy/6+0zNCKxdw+bhqzEUMZ9eY3IOx1BfEux0LjT4URH
	 SOxRm55DogEWot5J+FGDnCeN/92iFbQg57XMGaN6oqP5QrfL6giMmwdOvtjf5R5de/M/K
	 N7jpxB88BEIceWzcGsp8cjvZ2SrfZ6DF+QGmflgtw5CxgOCiwChqwZUDIlrj+Ps1aV46U
	 9T2ZfPOMQU8zkIWxGx2IOty2iQscBvgdByT/aEEl4yN+hfgET6vAIBpSQ1qr5Ra6u3h7E
	 zGEwsGGFnOcAPQFBJnW55fjEVw1Aj1GM/LrqYYN+4pgJkJspt5dK9+06ocY3hQp6QdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVRy341+;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88805606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88805606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVRy341+
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0621eec70so17833965ad.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903317; x=1797508117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
        b=LVRy341+VsfvaOkEEnLB+TmCpRl0iv1cWT4VZMkjhC5keyb/uMJ3ZKxL0iDTx+SyEP
         OIXA3R5I2aMe4TAdSvxlGT54btzCn+C/4OvkBk7/P5r3XRiWjg04M1eFXh2krx6pF0Ce
         I38nyyaGj6NuqJRTnNSz1yOoUjCxxZuRRXTwptf/1y71RgeLxqBstSp9mMf5ZmTn8SSO
         QpMNqXi9r2wsQZRoAcIZqgfwbAyig3/kraowEMXvDXWaYLb7zweMYnybTjB0Z7chVoys
         2E0bfGaImrGzt/46vzPv54JHHQ5FUxp7FdM4Vw3hX/zqXZzsq4wntSJO7PIYl3cK+wed
         sDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903317; x=1797508117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGxDa6QMvGaBIJeYI6o/rkXhoxa+4Ahq3RPtsNH2V20=;
        b=YVffNZTExYbyDe0RxoyljPtFCRLcbGt/qeT3yCad52YrM8zS9yQfE75X6llFS+QbeE
         btQwSaOzmVmiYcHP2yMBAJqZKSqFmrDCxnGV68KoSp+FZFdgDEvjddfkLQuVEux65QXX
         M9ErT6DmCcKZ/xSpMs5s3hLg4Io4uNxEW7d5m1NMzs4rXOdhnmHkzl2Xhcy2hzYv7d5c
         ihJg+zEQ7zWWUC8SSYUv0k8zAhN/ZaoDupsImuTJbbh5bD9GgQVBiVY3GsII0RFA4w/z
         Qhccfua22e0/1Zh9CZWhJCztWrBv+hoaz9aNkYdOkjkcSzekMbCBPgCANm4L5BtK8q8U
         Xt8Q==
X-Forwarded-Encrypted: i=1; AL+hErGXecXWF/liTBESJDpMR48TPPKLrHXpo/hFpHQNY+KehVtUgIxe4CYwhUCWjpca1TkmuCoqT/MUNOd4pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOpLBpqW8DoOShja0VtE5QjeVbDJV2I+4+JutUog+aMLg8AHOX
	yk6mVL16wodShzSfTkg2UBHw4JYptyjjnX/ZcNpek4P1xZie0G9IZVZU
X-Gm-Gg: AZFdTZcSaMtx2UT62CYa3d+zca6ZlG+s3GIYsjxMaDL5TQqIi16lpbcxgFtMMDcns8D
	7HFuMg5rl9eQz8WPu2ImKd5HPcbF3fYJi5U3X8+VNNqUuiofdMaa4s8zBqrK+ghP6WfeJCw9SPM
	ILHOXF/gg7RWNWgGzkirkQdIuSlTIknTjKZblPwUmyrfpPZParJZ7CSMXwHI6rQTq8V4yFaCvSn
	+fnwHZb2m44KGKXodK4EEeemjUGfllTaxHaCG3xZZGpUM4pVBihj2qTyIZqAjudzHA8KoKqhle2
	tyEj3ocGQiNlTv68x4sli1lHN9rbxliwwC12K9RyZChrIB9AMttGeGvd+VgWVjTupSwfzk+CzUA
	F7Wbzf/PmM2lM1b8LK5ZW4X8Pm+NNhw+rDwPnE5zCbOFCqS0eHvVXyp6pMGrGVFyPCv3mg0342p
	QVW6cN3Bg0Oh28JZg4IVlKIH/BnyFybZMlmJ8YqRa6EI6KYyVsoyKBmx1QlR1/sMNGqE89Bqg5w
	IB4uyWUjWtbpoY/qiLme9z0wlSgqePXFFD/FNWm/7dI/lDtm0zfcxorwr+uSpYxFsOQBmIPL6/Z
	x3mKrjrMSgf94+nySs+0fk3FeuBqHRXoBsXw+l0q4BcIUYxh6vuzq4SckpPEO85EA6bEFspY0V3
	TBWvJKbA9OGArvGphyph083B98IOQR1ie7sB4KazpgcK1
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr62077535ad.38.1796903316915;
        Thu, 10 Dec 2026 03:48:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:36 -0800 (PST)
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
Subject: [PATCH v5 02/10] ASoC: amd: ps: Simplify component registration
Date: Thu, 10 Dec 2026 18:47:57 +0700
Message-ID: <20261210114805.355101-3-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 13 +++----------
 sound/soc/amd/ps/ps-sdw-dma.c | 12 +++---------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 6e2e08c097a0..bb5e79c6f519 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -397,16 +397,9 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_pdm_component,
-						 &acp63_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_pdm_component,
+					       &acp63_pdm_dai_driver, 1);
 }
 
 static int acp63_pdm_resume(struct device *dev)
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6b78b2d49b12..94f5264d5c89 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -681,15 +681,9 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_sdw_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
-		return status;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_sdw_component,
+					       NULL, 0);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
-- 
2.43.0

