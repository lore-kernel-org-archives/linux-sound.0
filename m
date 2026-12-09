Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823423;
	b=j4lSsvedoceGRVNPCmMtbl5DPl9bl2s4ZsmmiyBgC1NLs6ZflfX05qxESEp41uKSC9bo
	 7qouQTIDQ7keR3W2Q5F7LUVxkk8ln+DJWNJwgzHx2GMiQGJAFNlF2GwAdCSaz6EAKl4T7
	 Z6lJd1cKNjYa6TKaXeDWyOUx1W5cE551XWd3xLR5fgImTfHOReSdTz7SefD/m8NDhE83V
	 lUgIygMTDRX0D2KhBgK0KnbwwT9LUF0XZdHRgR2uBMil2eLO5wpOclkjLpUZ14dF5mTZ4
	 bQ7TIISSZAnYlc2q5veXqtaizqoVj0BKjbk7FEHoCY6GDMtTuEO/z/QmWLNCf72U4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
	b=p2KzaTVP8fL4DmGkg09cCLmAjT93IB73R0oxTaEqqh//eowOm8FB5al7pP/Ka57d3OTf
	 u+7pCUFEzLwB1eH6SjNBAGaXEamkU8TTTN6uq99KGZmX1iRGjjS+kW7xEG/dPtTvv7e51
	 WmUrgERRUWAm85Wt1gGBw/SRXrE94x4yyXtlw39JXB0NmldlHwN0r39N4MY9/tK7GMl08
	 nPPMKPULcKWLeMkHSdnd2zkrn6max6ntW2Q+z9mIXEAvKKwq4maiBw4Dtpxc93zyE+AvG
	 n50tdzbyphEUOfSxYwDaWE+YM1Ydlvp1GAfFOl3khcqDmN6QBuEf90xmCPObLWSviGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1Mc9zZZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814E0606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1Mc9zZZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so1416582eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823423; x=1797428223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
        b=b1Mc9zZZp0MrWODvCHJ2dL38ogMcnE1weyeH/hzUGvtupCAk3bxTo7qeARwNWyUvpo
         QrrbRSEqO3Yoy2sZgbV0gjhjlxdSkM8TKvKm4IK+x8e3y36BRGmKycAQpFe2VV8bX4+e
         A9PbFm2LqMRXM4vWxG99eEuYCUM2IuoLuQ2dXDL7oQnd2yaLD2/RQ/KXMSMB+SqjPEd2
         dTzIgEDYbf6GqEw5LCdqzjt2JoKlNd7k6S5KPPt9SU14ye268/Vcv0Yslu72IdHzrZsG
         6Vz1pCGutbOTLT4o+bSCrB2BctQYXVySkS6E9CLHrcHAHg+p0vRWEn5ZVGTYaNrNqEBT
         yrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823423; x=1797428223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
        b=lKjC+tqncbWy5mIjVKA7uV2FBeeTiEDDsOEs87aZnLQKkj7vJuXbm1EI7r9qR+/vD4
         hq0wghgW/VWxWTn7iBirIMYRHGEKQM7GSmAcDb2CR7jbKWQU22ssnAhM4PwGKO7wH6BE
         S1apUiEOA8B2YFdp2Z//tmAjJB3OOyJ156Qw7KWDUGu4mLKrqlI+/S6FxOLKbnAKiQjT
         uWmPoiXLzyKZs6bAQHe6DSaRDromCxJYK17yaroU7TVGOPxkA7+YYFgBS8ukMcEAy1yO
         peKcyzCKv/MIQuueGy7lB+HdLn+QxRQNYLxUJRAhdqDX9x9FqXh/1dIMxndYNY7fhTre
         1kkQ==
X-Forwarded-Encrypted: i=1; AL+hErG+bJJEbOvv/4ugf4kKmFEavLrd+ChzWXkgbpTe9xQcr30XMoogWLPNiwSisbypzJKCwtcHQ11IMSg0hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hZpbTjkoOIrbYRJDfPxEXGOXpkRX+FaZDOvLbuikYpuTUXUH
	xc3KyoqjDTL150oueec8LWSeCnngwXj7VT651srArdJLUqJOmzjVPlX4
X-Gm-Gg: AZFdTZd2j3NnWg3M73lCpDZjeosGslKdIIn5LUMurBRQbOkTh7gg9hL1i90cGMIUEHH
	2QUdXV4vNsL+tSuKq4IkqXiACQGaj50ZOmZu7+uhppkI+DjfePQ3n39wfVQ5I2GHTTkXdTv1tLK
	w7mjyqjTYG+SPgmQpk62MnBHTRKoBuIncMHGbMJ1dEthhUtmIzV1b2YjwMQO0uFRzUZviNc5xzb
	zXOeIMaBue29o9SDVKXv3q1m7Zb6oox6ubf5J8vnRpfx6lOJFMsPa6YLifPMpCIwJ3VycT5tL4r
	PABqXt564eRC3Lk57OCzO05wfOyEhqZql2OyMgwvZX4qH8iaQNF5AK7j3QYYKWBVGo5v/Og04G4
	C9HkQxePU7eUSgjtN0QDAyURWDzQpIA/OUlqBK5SA/xTgKcfp/e4a+KLnM1o++HHueCkiqKIG32
	SsiJ+Ulwq3+HjJ57qspfe4WNYULcrPbQILmEORHJpDZWaQAKNfU7NNQcEnmQoXG2Cwf0ffBz8Dc
	/0jK6WZMssfIDUf+aKpOoMonjvADbt8LF+EXe9o4KEg+g3E0lx8NZu1nw7+8twLa9K64Xs1O8jZ
	3NquklUd+15WnT2EFCiHOjSQKi2ew3BU3VAqq00MKedWfGDyig4BRDbpml92OGN/qYdJvXw0Oam
	fKPMgdn0IUDtfqT3VHV15az5zIWKQ8kqAFfHMzIeB9e/Wgs/BKksJA1too1pDsOvkwDWoJJlNsY
	Dk
X-Received: by 2002:a05:693c:87da:20b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389bc3de51bmr2600226eec.33.1796823422626;
        Wed, 09 Dec 2026 05:37:02 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:02 -0800 (PST)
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
Subject: [PATCH v4 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:12 +0700
Message-Id: <20261209133619.1215-4-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear mmACP_EXTERNAL_INTR_ENB. Set it again
before pm_runtime_set_active().

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v3:
 - Move the mmACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..8000506c9698 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,6 +408,17 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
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
@@ -422,19 +433,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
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
@@ -517,7 +518,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

