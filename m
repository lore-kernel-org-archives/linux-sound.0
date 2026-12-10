Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903360;
	b=R5lMX4oj42RPfaLuPs1gy9pXlbaXoLZkHb2LiSKHO9K6bFdwdB8/ZOT+Aqzf9h4tlkCC
	 hs5ysxvhSMtPksHuz4TvatLipzHGzWLpcI9AxR1/RXzDcKumYtYvbU59MWf24UUl2RPxZ
	 egN4qXbwWfa1Sm3GMXt6d4F4whtHonFvCBsrcKq0MBqECsJeyi1kMwUpB3ThyMnhteyD2
	 7VkX7t9MgLl+y0ECEe5bkT2uPf4hhcAKGLf77D0m01HxnVQfHW0dfNmH8qErfE58kbRzC
	 C2W9JnXge7oFzY6DSTWQ+ZheEii4FMjS/3TJUY1wqTcLO2NhQLtyDYMeykcA+kFGnPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
	b=MAMstFOedB8i7Wi6N7esyaCG/pQGKqyfoLz7VwHHEjGQaN2Q7FoKL4hqqIK9pVkvN/no
	 ShTXimG2Cvs2+UQA6U5gE61XobEMjb6qmgu+OdeYupSD2HbWys0aeEclLeQI6ldlpiZWR
	 qnerHBDtJNtlpis/lzBeRVDsrN3DVJUG/tWWAzrxZFMFLcrYkoL9OzDiPZ6j4avJZQpxk
	 v1qU5zhFu5ygSvY+IuoMeU9xmjSW2sde0Yw71PjoTbeDDNUcrnDx1e+rGkeCDuIz69imR
	 onYrW1l8e7LKXo/DAgAy7hk2x/+V69CViAgTHKQ8LMvMdPtvR0Di0i6kqkPIfPuQeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXLjOT2;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF5E606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlXLjOT2
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so490661a12.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903360; x=1797508160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
        b=HlXLjOT2gXjo6G0aPyQ0E41WTxXQbHvngoMjjUMOVm8R8QbFS16VBekB62w6rO1W59
         O4TvB5ECRJmNvnywmnfCCNCnh2V9NPxs61CWn28gDtf1m7zcy1ZmwNUZ3f2KGGgPP3I1
         1uQz5ixP+dsJuVK+wSWSV2IaL65RatIdVEJr/inveo+CDFpe74TjPcHeNmz1J2hSFmNZ
         B3yyui1t4joydqvSpYBDC2NcDNpTcbfR7T5trjATRK1Nzg+ZLfJ80VwVj0H+xwRsVlQZ
         lchLrNn8PnfGFbbd9da2G7GehVSwjoKWG8r3J6deZUNaf8Cwkww8kUIkmSvyn56mH264
         K+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903360; x=1797508160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1whN8ZRbW3v5ODOoQofuNl1VrZ6t2N2q52iXVg17Zg8=;
        b=uQt0zlH9Km0Take+sZiVEuWdyJW7u5UhIOnOPp5t1WHHvCdkpO+/akrI10E6lZxM7L
         sKPoC/5SDddnSmU6KKoGou6QWMz58PD0aU4h7vdp/b1L6jU6Ln8WN8hqQgn73Ji3NioC
         j014sIdk+SeHVzk5SmsoTbeaTK4uD7WbE5sl4zTKj4NmIqf31b+qpih+u23im0mKmDJF
         vJJ45bEUtDUFTTgz4xRWy/5dTuDkKkcZyB9J5iRcvDpO6IRXKfFPV6SP/X3yXIlslvl5
         PwOt7EuwOeT58kWFy+URpOwX3EORdrJLerGcbUKQ1odS9aqfF6fYIJLr02SzgnPSvTjt
         8AyQ==
X-Forwarded-Encrypted: i=1; AL+hErFJz09d+zFavE5763+HQVNLwfQ7WlgLUsWBwGDmfWzlx43gVFqvvH/I3oey+VoXYs0x8dR3P8glh7AMNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgts6IybF+9f8gheeMLNdMaZvBGThpEaTbnOc8fkT7pwGWdImF
	UUSpyNxbifnvTv2yZgNuEeIienD6FbDoeyMqNR6ngKK7clzH2Z49EHDI
X-Gm-Gg: AZFdTZe62i30WlCQ1/goUZgQF+MeCDanHi0zM7tAAkKgcAxkFuu/5/9Zk7M4IxIXkH7
	vUd8+g3C0x1qa/efrl+cAeejjpVt10f7PJX73qi8pEp1i5MJpjuVG+x4YLtg71DC+UuH1xyiRvj
	uR7BNzoFfCbuRVYTJFIUQXsNm6P8ZqAe5PPzLUGiOTv91KgD0R9mBnxikIybbVNw7Ip9mkxMzoV
	AJOGff0FXCOYQx7YTkuZeSRXtyIvDbTo1gcV2p51eTn9PMlpgLwt+sZEyz6vIano5sP4ifuRVuR
	J+/SXPEVeLn8zrF0uKDQROr7t89VEp1DnIPSonlXvY1SBfRobfNsFPLqD4ofFJKGqZfcnVo/y3r
	PUE6ZZARUlr02NR/3cDrvXmsnigt9J93XhFVfdyTkL1yj6ZWcCX4nZG8ml/XxS46VfvCFFFWLJx
	v/BHeLTqEFBTGPna1TkEp5DVG/vS9ZnC2aXCL/kAM0PQFIPr7E9NBTrrc6KjOwjImGXbvs3Chp2
	ehHiHJvP4ZRzeHfXo1rO4j9bTFX4rpSKohw5AjLScsqpDBHfRDAFN/cGy6aWwCv2sAyI9aPP7pd
	bZQV4w3WqRR9hbOMt4gmSzZFCkJvCbI6CMyVv42e5ZqCN/hMARbsnQDZKxtgJKlOtk2ShhdEBRh
	PecjkD6z02rghSWWKPwRreWRCn+oPvIoD5MvDuDZlE9hMo/uwzMr2lYeZqPuwEhKC0Q==
X-Received: by 2002:a17:90a:e188:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b89cf87d0emr1446997a91.17.1796903359746;
        Thu, 10 Dec 2026 03:49:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:19 -0800 (PST)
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
Subject: [PATCH v5 10/10] ASoC: amd: yc: Simplify component registration
Date: Thu, 10 Dec 2026 18:48:05 +0700
Message-ID: <20261210114805.355101-11-phucduc.bui@gmail.com>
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
instead of checking and converting the error to -ENODEV.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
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

