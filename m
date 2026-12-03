Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291184;
	b=joMvcXovj4lGGmHjn9CeYtg/zw8xfbiKIX1BWRbJ0ET1jMrxBIund5fFL0BhcNGe7P3e
	 Md1mYuftBvBgCp2Flut5yVIDPlhD8nB9LcxGGnISLBEGtXzyq5GEgfADve56Al7kJb/G7
	 PH4e6WcZBz2dgTQCt6jCA1HmMfwsfG0zxQHM3dVjHUjxfyAM4EjtstYtkO55H9GmDGcZt
	 E4oLGwRPM5L9Cdt3LQc6yQGFy+julEMa5uhigPLisQuJ1qtQawni3jiV/2LnNvj0OZ2t3
	 iZnq2uiZmdGETSzJ6VOIUy6oPsuI+HYNC+lOTVnHXShynlygbWpitd4sckc5zWiMoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
	b=gCL+7YWOHzLJ6Rzk62Jn7gP5xKBiKSFS4BsDoDkElVlKlBABbuTuTHzW5q9OKnHXJiQW
	 teqTNVtAj2OT46AlzgG29mLPkg1vtcMA5MUxNCa5LQyyMJ/QhyKGdsdJrg2ksuNNBZbRd
	 MgK8nzM/DVWYKowiJxvtkoAKB9jZaffnOvDW1anGZjNayZWtL2XAyjiFvj/zSH0jsYoN/
	 eudKEpVyhHIxkWgaRi0vfES7B/2dDzna97wn5V3tIIk9CsBGdwAcTxTch6FnE0cGEjRwu
	 Kc2TDzJ018k7JdnZSwdqAN1lr40GnBdekdpKUP/lo2FjuE3Sb9NVTSks7oysOSlhZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvN8ElAO;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98A0606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvN8ElAO
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7546452a12.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291183; x=1796895983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
        b=fvN8ElAOtud0AGq275xKp0tMSjjdsZv2KQ6vbCmsczou1hwxU3m2V7FVZ5U1P255lk
         HZjQ6xmvhbwGhci6y6/Mcd8+5/oIhOt2nkWrBETAUHC4SPwkZxuhdIs+JQ0pS5xNUM7L
         IMoNyBU64Rfzv9b9tTWscTVE7rGnGZ/nxdzGsx7g+HIKneis/i6GDl29a52DI4h8m5hu
         l+EwONKB+mR/VRTTbRQmxDPCkLab1hMzppI/IcJYG6bBqp57lSAAPuQAQoDjKurE/3bd
         n/cZgg1Qi/8o0Hd4PnLK9uxHYSO3NJ7APiNdFsXnnGydcEltZVizvngQK9ruJyWdTdTM
         PP5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291183; x=1796895983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
        b=q8MT9Dt8gBhtRx39d1gM3cxMWv5WK/Yvg133o87Vwi32CicoVYewszucbEHtIdMqT9
         d/jCEVxcKNe4hUSt1GyY1QJ7zZ20bvk66HRmr6SYdqxclwNHxNGtV7gnRUcoeYMBdnqh
         FpkzRuWdz5ge1z0jJJWIiMI2QSIZaikTsH0Q1WSRSwWhYwX+7nmfjPjvNtvQsWqt3/uS
         4OlwE+UX4kRuiy2LWrJX3SMA91jRbPNr7+99nSuJmxTs+Kplt7UsJnD+vlIEbfWt2HaB
         2qSLtapxUC4crAWwp+kpjQNMrpituKcXxfo9XwA0o0gkrWa2ZvdkabOj+d2I6UJmEt8D
         sMhg==
X-Forwarded-Encrypted: i=1; AL+hErEDAsj4d3e0OjyX1vzIrmVcAYiBSk4IlyD1h5HDaM9Ai2gMru+7oWNb5QEiCL5pCJPhbvJhBE9MUV985A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QZfz+duEoANuOhlGSLHi3z97wngfrv6y0A2fRrnCPf9yL8nGR
	TyxyGiJXqxiayyEC4o8LEdwqOmvIuCXcEdO/w0P3D6VlUhB/du4UCNhj
X-Gm-Gg: AZFdTZfBedGdbJnIZszWjXz/PdVH/xXlAtOLbRRxV/FoK2qTN/oHtr8A6y0CjtSkHL0
	xiDUZVzz//WfdqjdYvO/+kYaqWmHx4AsRBQhdYhvg5vXdEVwp0X9HHvxkUQs76u6sLRm9BfJb1m
	bSbmhCYMFp1v2tynW1R/LV+FBQA/xViYsMK4mwDxI1AUlXlefgNzEhVpWKSKHCpAfHtB+X0Yn3w
	ZT/7p5q4gL7m63l2/dnFsOTzwNbQD9G7F1jY96yOHi4hhBOlsvJ+RTi4CfQbM39u47lWQ6tFuFa
	Oob7HbEVF8s7Rs8uN0qh3m1Js3Gn/sp7V7bg44CgKzJkYL1Gqtmahlqxv/qR6nbtcCXyv1/VZFR
	WbfE1kW+UMifb7TwvtOgec3VeGpHKSauOvwCW8o+/571l+w0u3GHDLoGDdgxHLRkhltjd42ugkS
	FMVvII44d7/9rPsj+C5Pa8G94ImOKpfdcMWPee2GkvpnwFbtKoH6/T1fvYA251BEJeP7w2ENp6u
	rZ3o2IchDj2Iau7K2+cJcvMeWOSeA4LBmKrlJgSLz4NBUqXM2dWsxSIa0RG4nNLU95HofT1x0P+
	/ZlmFVFGqloR1nztEgpTGblvtjPGuK7mk9YKsPXXusn2cxlcl7QqDh/yGl32AKzd28trfxeUeNJ
	Vf9QttV1CshfPICQHCByqy7OpdyThYxR7YHkLtZwJrOC5
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr43616161a91.50.1796291183000;
        Thu, 03 Dec 2026 01:46:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:22 -0800 (PST)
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
Subject: [PATCH 2/5] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:55 +0700
Message-ID: <20261203094558.26423-3-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to automatically disable runtime PM
when the device is removed, allowing the remove callback to be
removed.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..da8ae707a04d 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -426,13 +426,8 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp3x_resume(struct device *dev)
@@ -517,7 +512,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

