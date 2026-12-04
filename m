Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383040;
	b=jihr6DAtz0v93bUpNL1PWaEYsIzam8QYY81u+mzeHUTFelsJtIglPlUaH/QAOCjiSLKo
	 9ZTzCW4y6rXoPtmP5FdoxgNG5Inrntdtka/Bo9QBcTf3MT579zRrrdsQeE5Ov7UbJ8YOQ
	 y3CU9y59nbBEDQzFt5sa4z+FsnDgutaV0X3o4DOzfqETuLTMzUB/ORSUJhaordPUnqt3V
	 UBXFm1CxMEnDxFMANpv7+U7mWHshi/fBQmcw4PLoaxPnmtP5L9cCU8/ifAf8bK5D0TvKC
	 rdVcHfcX2gnvHpVUAtsvdh6C3bhhSKfwa5DyMiAjcoq9oCRvtnrBzj0DKdAiRRBMKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
	b=hwXq2isDxg77yhQE6y+ocTGSmAaRsoyLl3yUfdE4l5foHjkwbMdC9Gz2EdiKKw0L0nnr
	 /et3pnoZwf4Cuyf8uL9yF9dGrbIXbpY0B9Q+kAMo9EAYENYetg4d9mivzWwqq7pSfJXaR
	 D75d0q8h7EMviMgocr54dWpJJvYkfpcLBIlqU2A09IzRUjskt7JucoGbUngKpdt1mULUO
	 SVN5s0B/DFCao1lVrOyBPT7Ul8RS1tdW1Okk8niPZZp21xh703aav3lb7iYvbUx799Wmr
	 uwP+aenjz25UPccNEIx/QwcIrspHApGXrXV6ExMYfTs2Z1y0f8rlJtVfw0pAXqUgUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8h0PWkL;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFFA606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFFA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8h0PWkL
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so385431b3a.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383040; x=1796987840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
        b=F8h0PWkLH5z3ilKgRFIqNrTAUY6CURoxFYnW7xinoVqaXb51W3KAnpttdBQcnlJ6YL
         M8X/OterWpT0ssPMBmZWA8yBfNGt8JXtDdsqoDsO01MkTnfFWJbEnkMNF7wgxgdDDfzh
         NehR7+gYnQYXllyvPpomrRrK9o3tn/cj+BC5KmWlrFByQOBBXnpCZdOZHjPFAX62iJuK
         AiZda92zVKqonqXCqMHIrf7GuUCcP6i0s2PB2B/y8tueeYbGVUDtZhM9UKZAkKlbH4dy
         cDmm+a8oUcYZXLOTpg2Z6NvcMobv9hCbgzB1OE8vGHCp7VnqzknCDNWyf4NT8lEHyGBV
         QAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383040; x=1796987840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tBADrGaPUL2JcdVgl8Yybq3ILgWzwWsgAeNnov1xzoY=;
        b=S80j+oiL5cv7cKUiSYWINrT2+4DBki1jUQGFUqGBqSEbRTcbBTcjLLeVzUHI1jkMGa
         0n3z6bquphaduQRRuqTja85QAmkHL1ZMQPD3rZlKEZYl9RqZZAH9c9HBji0Lk/Ssa09o
         bqVbGUUrNgRftbsDNOXbi0EfIiHgfRqSYgDccFAXf9FqIus3U3OGYOFEJBIgKeBozuDZ
         HkLFgF/SE6kPSxZfEzFbOOpkAGSe2PxlIzQ9tjUhCkmuYhaAntI0qYpScOO6rITCQWnI
         J+5lLYst4zWDUEXTCaBgjMUnkQLignP41LYpsjNQ27oG8HKXEqt45BJR9btHtVeVUhur
         FSzA==
X-Forwarded-Encrypted: i=1; AL+hErHVq9JuOrHMoFsSc766mUiLL2z9GM8hTTGGBKqPyhBdYUyk5yPodOm4Pi5gSbgWynyADEHflqvI/tzUzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9aWsVmbR6mOHnP5i1d+fHFDltt+AayrWhDIbk1eId7VZnUdZEB
	2e+dy/2Z00yK2j7y2S3PP4Ea0V93hSbLt57mxALJUEV3kkhfGVq7mf3U
X-Gm-Gg: AZFdTZceNC26fpsNUI8agxrpQiqg9NUzkbcxig2sUmBV0T3YLV2FhjOLYqfNJe4EheD
	rYpEC+0Cd0kPWzuH23rbe8hoyXsIbYu3c0exOhq1ikoKjPCHsmI8MOycewl926B6wzNdCxt2hIh
	ZXk9aU5IjqPQrIpY9Pgp1VbFRpIQpSiARWBAideLkgSNsRYKNrkT8mVtQR3H46rsPz+RLuj96E5
	i0ZRnzdZ1R1J2yRJk3UtcrzM/X8EPQSjH0eEb6c8QKXXQhFWCi/e9N9AafPACI6KkDRf4Oq+gwQ
	x6K7Tx62wn+weJi6rZ/XuyVdQn7Ol2tEJ1skMV2W7gdONTvUvEB0aoBqh1T+arhi5/ppyhDnOai
	e+dLJiqh+mDSQP7QVbOJJhJ9jpm9qKC5jnXdZ+qmmMwPxGR61sUFI1N6Mg5XgS33DkjkJbTcitM
	ZXZxQ9kn/Pr2YXiTKTsPX5oCkO7CnQsAeD2yBvzsh0qGlcy5o4/dWqGrCuCvwgRN+hTQnlBGuRq
	kzK9ROHScnxqikPjK7eH2swTuW3WbbFD0xF4GrOFJcBklR1fOOxciwanx2L7SFb8LBYHJg9E+No
	2zjS7TGPHpuQa0362H70K7j0WgMB9gHxLptTkT0MT3+/+6xx7ab2H8q3P02FtRTpwMAsDH8Vz0A
	a7FZatSfe9MycYrFN/36AcmvYeBNl97u2s2DDS2IDiqJx
X-Received: by 2002:a05:6a00:a87:b0:89f:521:8089 with SMTP id d2e1a72fcca58-8de2ca4f854mr1574064b3a.19.1796383039865;
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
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
Subject: [PATCH v2 4/9] ASoC: amd: raven: Preserve probe error codes
Date: Fri,  4 Dec 2026 18:16:39 +0700
Message-ID: <20261204111644.63432-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 1555157d8316..6842b7cd22ef 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -419,20 +419,16 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	return 0;
 }
-- 
2.43.0

