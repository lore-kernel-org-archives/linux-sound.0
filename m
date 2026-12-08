Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728509;
	b=II6wEe2tS0z1Lz8vMTVRYqtDlzBKXfbt147HVhPMdjY33cSkzYIbC56Vnlt1GCLXCCRX
	 oYAH3t+cZQCnj8SZOof4dDR3Kt2S3dLFvP8Nhm0fy/InaQKBfz7olNAguv0qsH7vTmFi3
	 CZC0iGDsVujuOoDxzVjuJGcPRoeINz59JV9/Atpf85OpXTSXPBHCI0BzoLLWWih/NBTFF
	 4JCBCHMtwhPwIOZgmEW4twAonQeZM0Kd1+XbBoPG0SbCiibatPN10/BHeO79v61wKvyQ4
	 EVfN9zcTQeRKLLj+rxgDu2PfTJyR8pUntBYJ2XiyGEk35X9hYGoJMGSpXIswbRc+6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=xQVTb9NC2Vo7f/xUniTjxIYJJVlqrl0Hb/dD2F49Z2IwdZhUNx5S3mqm4Y1FBmAC89A3
	 67P/EMOtap5ICHvpHtvXDQ2lGIAU1jSNsyx2KOSHIy9p78ATq0FLtXQSBsjXG+/WpM1at
	 YkpbS+eSHJEI5UlcxQs2gD2j/q+R2orwW99yV+yWv4wBzs7Vrg2AjRbawu/eijWNN2uQ1
	 naY2WjLKONsSHmbk3tdCVi8IhgVqxdhztKbS5DfAHBkJIr4Hcs0N4ht1vz2MZMyCDo04L
	 XJf0Et/qds/lglLFgmtuQT6hJE2KPXgDA5Z4l7SNKcqRionkoRhrT6/uNyuimkdbGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1gXjP6H;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4411606A68D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4411606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1gXjP6H
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so38780095ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728508; x=1797333308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=p1gXjP6H+MX7ExW1+ZCw/UHuoZLDi/VSpdYRExcgeJuqh8GAxGqcivTXk/A9uzxzBp
         A1EinVrhsIYuaS0RadWf7+e41ifl+zbyK/IQLHotwXlS3OhZRY+CPcSYZ0GkaE2WI/WW
         8xy2LfIch+OGJHu2rK4sitJ43wmjweqQVt2CYY575grjzdsbj99JOaEEFv/X9153FYxU
         xtykqCvjoTsAo3sRdfI1x7V0JSek2MpS/G0ke8hIs6ZSdw5duZehvGaYVMhVGA+jwIzo
         9EBFrXbuVIGNif1omkROTtJHiLZDSL5tiUy0ASDawIktcAptl+EEJG6LdckC98qXNxOV
         /tzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728508; x=1797333308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=2CW4rhimbYvJAQXqdKUgFom/Rk44H+bGJsaANZTg0UIh5cMhkfZCm5IvhOPnwBnWua
         HjE7oMaoLg5SjWf85Mha5FHHyCxHSIo3FhnoG99l6Cau7YFX3gryXaZ9KWsOmLSdTc4c
         WKKK3voCEWhvV2hX0H2SQfiskrb9pEEyTTB3HUTqgjSpXAv+D+Q3WOfbMmB4KjY4SlDL
         OxC2J2SXZrww91rxpDai8oKT92sFP6jsIPWqbyrW0NYqJrY215NVisKgk6zXIJvgTl2v
         2MFATgxC6cNsKwpmsoOCcaKEy4jS22yHhVlWLnWSaTfb0HWN8imY0O/TOBZX4+CXVrmN
         +UtA==
X-Forwarded-Encrypted: i=1; AL+hErGVAHGS1ciw89u0niJHoqxJwcUvMP3ASNjYlgAiqOGXA4ishObqsEy/R42wBbmBBKUkmth12/J5/94E/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7G8POLF/GsJFF/tMxazlNVmYKzV26kEZHHQrvSCe19rdofOBC
	DITTfSJFavLFcJQ9lqpKYhAH+paPHQ2AWsw+H8KVOxv+Zle3U1R2EvvJ
X-Gm-Gg: AZFdTZc0gNprj/uxRSVc9zrOxFRLDQ7UheYJbXNnKBTxRI40qUiyQjLYZZkcuodLN4a
	Bf4nwVRM8XheJ4zrQdE05/97fPueMSiblgaK3tT6fFqRuVpW3p4HJdYyeNlpedL6kPrBJSgMGEQ
	bcDQPiwnRLJBBSeVNLZF7W37+zp0HqAUWo+MygFC56521br0xLT7LGCDL9oLgLSLilpyLtCLhsi
	CtVDJrHUrjV3UknhQ7IEjVTv26T4LwhPWSf2ogy2sZpKOD55jd+g6SD4wA0XNsWul/1bSqE7Twg
	eGpYnCFcNia0tqOLn7OhSaB/lRucyjVBHRl+gccOEhe6LL7qEMrtjdPXwtEkaeYTPeLOF0DypXs
	pCxnJbri04pDIiP7aEJBlUql8x3m23T2BlI7I7tE9hUz4sMXBT3TvJTL79kRBaAxcyfXbBkK1rf
	RtjgT6SE0F2UR5F/WAkSCR7UXmec1NXmplBbu81lflyDHcNk4aMPTrHRHvCkbYeMN9O4IvDM61U
	DYcZ3nI29FbjRtjIpHrvyOrCrFOZUw+T7ARwEUXsQ/0EeNbf5DlyiC0TQzQUwnocajwjjyjX2NG
	LVYR2XHz8S/aqdeto9FmUNTva5lEnVTbsOPiQRXzYsvnxI7DGwh9Ezw/oxs6+BTKiizvi609gqe
	h6DAF88zTQF5WYz1Gm8/9JzlXD+pZgoyMl4IV4xTEHnk4
X-Received: by 2002:a17:902:ced2:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f1b9eab4c0mr141868255ad.5.1796728508068;
        Tue, 08 Dec 2026 03:15:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:07 -0800 (PST)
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
Subject: [PATCH v3 10/10] ASoC: amd: yc: Simplify component registration
Date: Tue,  8 Dec 2026 18:14:09 +0700
Message-ID: <20261208111409.59054-11-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
instead of checking and converting the error to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/yc/acp6x-pdm-dma.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 99977b44bc9e..057ac5b35894 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -390,16 +390,9 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp6x_pdm_component,
-						 &acp6x_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp6x_pdm_component,
+					       &acp6x_pdm_dai_driver, 1);
 }
 
 static int acp6x_pdm_resume(struct device *dev)
-- 
2.43.0

