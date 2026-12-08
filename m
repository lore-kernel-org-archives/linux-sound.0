Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728500;
	b=20v51EcXznBMupQWEpoG4IMISkHMoucE4dtJp5XsC66hVGRrAyOGNqOr77QksFQA1uBL
	 heAF/BrABS4gqqzwzAM2PARZO+bS0M9DeMsmL50GqiVSmiqbaIx/ON6Ctl0IRBXC+FdDo
	 OqypxQ0bvNBrFr7tLCQThJSU/tVIPc7HIVFzWxxgKBAhlpEczH+DO/YbJvlAQZdk1+fh5
	 kEx0LGRadLqW0I/4jMbTCvOWTLrsmbgdO2w/ARux33ACJT3B8Wl9auWhu9OY3Lma3pxpP
	 z0gFRXrIQTMdHhG/4oLzZvppj57ECcruc/7CQKbZsRtw/me7GRYMlIo212jYInshzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
	b=jvJ50NhSpzE8HUYZHt4N3t0oTQaZGyOviZpvPS4q+sl+r5Hcc39dLmMzXlMsgUb3t45U
	 i3UpCd6Xju/aPf62rc3LYn8SrqkrnqrKZf6cFs8cx30kP8VrYACMkdqIG0MSfk/7eBQOF
	 ntTZyZYRtavxrCNTeF49QV/iHET2udOofXdtCgwwxvmmLarBjhvwTTLIQm2QJBFReWK90
	 yNUkL7x6hNT9t8l2NHzCLUq9f9NplP2zAQR8vzWq3tYDUklyq30U4YEQZ2GGDAJKejwx1
	 YLnyhAoXde9N63clqRhTNW7/sKp9gXi40stZLSYg41S0nTWoPuXIiJF2uY5QD+TVk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSzBVsSv;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E98606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E98606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSzBVsSv
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso32898995ad.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728499; x=1797333299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
        b=VSzBVsSvBiN+GciXbymjhlkpJFK7FW8rpIAi/KL/v1ihLim1/dMCR1EOoygoHuh7RV
         SODSHiV6tgOK0mQPN8yAluCIHe7JdPNtW5BK84GOErS8anvoX6Rh9/ce6LXDTQSKnlPT
         cDkYfe9Swa7ROKbIrsWs6/QwZF+HCAWYK+Qq9fL1KX2vDweU9/OoKLkAbp8NiEYVr/Ux
         ciUbfpZW4fLm6mU8w1vOaUXmoW1BJxMINFpfMR79GaybONtzJeMRoDw2hoTUikoBM2u3
         swV8Yy3Ag9F9N2mLJJUkaILXqe/ykXWHi15LmDX866jioCefTdFO0kVypfs2lPxwV+e5
         TjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728499; x=1797333299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
        b=eG43JtCyoBErAU0i6tILW+2U+CgR6QiAeTMOaXGz2vIPfHKSqiA9OP1tGS9N9hWCHq
         Nhhfme8FzTZr6Ba5WXv2ZNfRRVKhzLUD30LaU8bG4IOvzmWWTVEyZCzU6P+Br+7+JQYB
         x8kJXhgHx7VesyYFZJFrbmOD5/YGgts8hFSRG1qycx2XS9lpZAEj61Qpq7Ovx11G9DTh
         coos6ltU1HCa3uAy2QR9xDSIgFlUyyg0xRn+hpZnJilXaxcIr+4BK04CJas7O6cyYT97
         w3LPePoZBYXOk9r6ATryIr7vFOtJb7eADpccluM99rL5FulHrdCSAtD2aMnGs+s/tCPC
         tKjQ==
X-Forwarded-Encrypted: i=1; AL+hErFkJVTUNptDwkHMrIzO959Bfx3l5ca1nQ8rwCXetbeSDHM/W8e1vtaaj84rnhd37Ppxm+tHaP/21WNyYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGphrL31sLB+8i/7djUXVBoVardkR6tzT6JbI4yA8ryk08UdbBE
	KH8BzuzHJni9FPPXuDRXwsjEk3dlnH5IHqUwaDbDpnWL9gtmRQoYFgxm
X-Gm-Gg: AZFdTZcRIcdcAO+B/Zz0Kae8eIQ85TFqPhvTmhbPQAevPiiDi2+ujuUI+nFUJbqxa7H
	hNslTYr7ck1sP4PnOZHxm925IF5NzNz/+6FgVlHuyaL9Bqdqd1tM4KShBD/nlfRE9dRzGEM/3Ky
	ug+CGbAJC9t7YIdxB4jpZNmAwL246vFddoi2xfEml94IHWf9RcSa6f0CwA1UcVIjApYUQE/KeZ6
	FuoppfX1x3VZztFWCXlsUgiC1xSI2p8f3pdxFGLCNEp6JfqhXyqYINxnXJ3dggnzWgjSUTmIlNt
	MPurCsy2F87LGCQg4HlH4UqhAoQ7ZKxFgw4ItypylXX2s/OTqxm6OFyGrCM86wlMnO0EaJNASfo
	eA2vEYypdrd/63uFccQOUFuJfnR76SgRmVr1aKwu/2AoxrTTIWQSH7Hb7JolxPhVmtqzZRF90Ap
	FF605+l8vYCqWO6gz5cpJLLS85cRLTDD6jpF6KNYKYUL+HyszwiCrudIaAvXaqT5LvR2Y6iecNx
	IUtYnAQzIouQhYl6MLB29xr/zpUh/Ooeo69MrqyqI9UrqIcgzIQSY9IOr61XFvIKTz2w6jAvE2w
	W0jJEYijYbnf3UWEockOanjrPsQsFnj7IQ80jVgQEhOfKDPKl7uKnU68ZBGE/dA7HtnSrw7GbD4
	RiDJUGfCaxXyWDsWaZegWVyBZ0f+obL5yxgb8aZCDN9P7
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr122674455ad.55.1796728499339;
        Tue, 08 Dec 2026 03:14:59 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:59 -0800 (PST)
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
Subject: [PATCH v3 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Tue,  8 Dec 2026 18:14:07 +0700
Message-ID: <20261208111409.59054-9-phucduc.bui@gmail.com>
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

The errors are already reported deeper in the call chain,
so additional dev_err() calls are unnecessary.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 01c1e8c8c18d..acbc9248e50e 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -412,16 +412,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+	if (status)
 		return status;
-	}
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
+	if (status)
 		return status;
-	}
 
 	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
 
-- 
2.43.0

