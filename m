Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728474;
	b=eilm+quJJSM+N0i6HJc7abJeTuXHJybhkGvmZ3F2KWnI0Y3vlc7K8/+N0PjWb0W1K+BD
	 BOTE2pql8imZlx8GFHZ2G1cXhQqW4rcI/Z70rKDOuOVzThNW9v1Jnn/u75bEJofstzt7F
	 dqn5d96zznbdVdQS76kcdP8gNLvYLOz76binM9A4J25DNsWOy2Op9o5AX6SL8vmlSqC3L
	 97Gr7wUUHIK0mm/XlEgGM2wiMINEFOS7MSkeYaxAY6jqYSS/H8UMdOZCE4zHyu+J7vzzf
	 tnfhIUMd+tqJB32bbs5zbvU6YBfNun3YZ0wUVI4ir3pXuYI4DYtuFeie2oQ3GdC304g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=itlktUDz+Tcy7igJmcltBAhXy6bT4/2iGQg6tLKRL44uK1T0oHzIl23hNFJBkqfHjqvQ
	 E1zeUyGaCOFYbmTCk51qPo6oM1btNopDO2amk1P6uTCIBlmJ/BBFpZRR78lIGn0VXzCWV
	 K156X9HzYpvGHwlqOAOgyJRoJTw9AYJB0SfLHbkNAksQrNTEfggLVDA2GK55fp4FmVu2L
	 AaAcUH8PckUBXOHE+AssEsIAD+JfCVOt/4uj1S1Fw+Epfd2s+GGev1C9wU0YlO4zBoYkX
	 /fDSCqSQFdcoldeWVCAxX6S9j2oQkZwodiWc11ShLwd11kRvKrXhLclfEEycfdBhZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VapgdKV8;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55B0606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VapgdKV8
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02ee04378so38758845ad.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728473; x=1797333273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=VapgdKV8YSdlRxcwQCfUh0raZuMBjSiXBoZ1GLpBY01RvpzwenAmsHSiAx5u/M2psb
         7ToeOEPxmltg1mnx5Pr4pJiOVVcFLrSKsMkyUAy7Rb5uPKhn6rLYGF+PwDGprcEZH0RJ
         lApj5l9GzHUOKfzqzvrirDVAieCEAISf48F/hoOkT+Sk7KTrFbh+T9cisyOFVeTxgQX9
         q3K9asn92zwSwGther5or+vJCCsKxtSKt57DFVlh3dGEyiov7PF/DfWQ35EFDCbwFHcI
         w0oznXVCEKHIgEsotnaU2OYoVYbsva8cmYMyh8r1J93c44OCzmpa/7qRu0LkLCJ/FABm
         Zaxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728473; x=1797333273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=fLLy8zGcDu2xLBrbEVkRpEB2B8PJ/R5lhkVVvMQXt2TGkFSp4a7PsgpuFcv+wifJ5V
         bd5UCiV/8ZNn9ypUxEFmxS6dBXw334EO/ZTo+FiTIXdZqqG2mO2aDbz3RJjC6yzjeu/6
         QMUOuXqS1/BllKbujr2zSD3VgvcmSFnh91UpfZapLwOd5gIKj4fvNwHQrXVRGYFERXFm
         ECuLqtneFEGGPG24Xv+WdlSHRj1fAjKSEPffOjUxUEPqYt6y2E3PWQgfeZUW4cUEfTFN
         HKMno/qphSAthxhWppUXtHZUg1kspZ9bslX3dVvX2LTcWrfFGGBPy+6oZ0KpBKWqAnkt
         Mv5A==
X-Forwarded-Encrypted: i=1; AL+hErEzKRPQoItZIQA59ii4HnAGDDrhYw9GKRRPf/GptuM78DAISgP4XUrw5Wco0rz95/3PgJi6WZOOZiW0Tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF27PaSqieQ55lgN0ZU/ZFMLVgvhxrsz7KT6nevBvirnWcNw3hh
	EWp/IbVsqYFeWSvodZ5r/dZW2xkZ6mLql9hGQIkhbvqJx4iWk6ytsDQX
X-Gm-Gg: AZFdTZdfvcFiKCPtxTxQ+yplnuFIh0RVDtVk9cmD3RkcExH9v+DzOzr4YmW4ErxvYVL
	kUiZzX1n7Scb6WWqNiPEDm5/tznjryylIfHO6ZU16oWrjtguWtB4kelRPknb/zGwKjHBexKNvOj
	KjavDeG45Lth9nz8MQv1nSC9sr61GCB7mdm9WbNsgccQiUskGieQZOFhccUgmfrjExaKtNdGvO8
	pw6GBSuLxXWHbKUq725WFAlqd74BjwqtvV0N7JHXLEdEWDQWJlhvOcetn/77E44qPgaH1vAeH6g
	8C5fFayEnlcdqdQ6m3WDmnREFbC4v3vUJIL5z+qwMNtyIHsEFTKON7EvNd0tuzXhwtpms8sM3/w
	C+WShlmwAIfy8C+AvJ1A72EFcDurQ2OJi6S79YunAXDfyrqNKP8te4eisEdSxXNIUXJ6+QM8qq2
	nfebBHqfS+aHP2i+r/rxqAJZeV52R4y8niirl6/6Kt6Ez577Ep/tD4E3vYPkDckACruFY9lFjHg
	0Ex1Fpxm8K8iyGVuqTj3b1ApSO5eOo1QTl1k0YwaZWlBGhJZtVRVrud4707L8P6pmEVtQ0c7vnb
	l5gZNdleRK24Iun1uo3Is44aR1esQtjTYOg5h8URZNcRujUI2EPU6DzhJtIXN4DOfTsrDhlsFbI
	6cFiqmDS7J9ljJO86fRz87kiAdoRgBzIsIq/z/k7P2dh7
X-Received: by 2002:a17:902:d510:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f1b9bef823mr140108085ad.0.1796728473027;
        Tue, 08 Dec 2026 03:14:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:32 -0800 (PST)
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
Subject: [PATCH v3 02/10] ASoC: amd: ps: Simplify component registration
Date: Tue,  8 Dec 2026 18:14:01 +0700
Message-ID: <20261208111409.59054-3-phucduc.bui@gmail.com>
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
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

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

