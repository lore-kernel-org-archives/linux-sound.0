Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728492;
	b=0HfN37tAOjcJQrGxaKhkfKfqVRVF1VRJLP9SERwotJMTCuNgN4UT9BDn2N7RAvSdhw6J
	 wdTi9odhqhtF7bT+VN6CalZAK/vnBFbjeWTYFNUy5EboRaYF7Udm4Stac5l0shn3wcqN8
	 QUteiAR84jXHO0wQEs/i5WYaI2vGAiwOW3iacDxL4omoiCBmYhbJ16o7g2aDXHhmEA83Q
	 aURA74vZo9u3LhfZFO/Rj3G6JqyTel+EXWCsx+NjEhEBWH0nhPNMI8t2XoPdeY1P3NSHi
	 qmz7wD/sZTd9n7J8oyfhEnLNaSxz37ur5N9zUljYLwF05/dUuiWTTJerIkpBRfet64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
	b=tV609pfcCcDAGtSGlAExe9rSRogf7q8Pj+q5nBOT5dic6K4CEEIhAtn2gu4ujigWxECR
	 Wq7E/6RxFF4aY95OVB9ETBfBu+Yi1WBM5LJFTHrswRh/5WcNTyBK/Y7V0BFaRrYREY0HL
	 hvOY8N3QPzwskiomPDrqb8GLEZDt40rHNFpow0wfN6RSx5GQaTLtGQao21ClRQdFrTGaW
	 qIJbY2IBwS2CBIUj6+7VlsnPk4oQHM4RTuzFWDQsiHEKk6MEiRtcFQ6nyaYPaGD9LhImT
	 Ry+3BAzyPvcksYbEIHmtuN71Kp0/N4gtMqx5oqInNkGZmuUJId2ymB6C6OKz3atwUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6iw+E1;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE9E606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MP6iw+E1
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so27384615ad.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728490; x=1797333290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=MP6iw+E1/w4I7GeiCWhLhO9kvfBoBcoRB1ySNO/eRhD1ByfPnw9AP/QX0Lrn0ClJJP
         70hYdvRO59tV7E44B17OxCuioyjyU1s41x1PVxMiDpKxtKlrX8+0RXS2WbR3uPntbt2p
         0y9W6qTceQOFGnrR8G3cWl+VAmb96dDSMyGzlMlbZ2aMA8AltjWEFpvQozbD7NwTCLi9
         3JV7oQQ1aZrR/82fVH+5M1o/x5aN3B4sprk5pchQGufcQP7S8HjDBZEleUvb2KSff5wD
         ddWkdbFb7ek7M0y/ebnztZydU4ySE65LaqajodWrvFoKUVRIcniH1NcuTZICB3MkxRIo
         IJ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728490; x=1797333290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=o7pu6Ly67KVZOXFlStybZKd4dw8zzZIcSZ5+HdmCTh4Y9Bmm90AF8+KZ/aFywbyorl
         bBc9Xvw2PMThCSfr77EGafWlyHMFTMP3VqlGdb1TF/yFD2oWq6VPt/h1v54X4MWSly24
         T7+3aESPdVcR/aDpPujpU8Lf9JxkX452/HngYHxd77HFqAEr0KfDAr6jUP9p5NZNc66n
         jK+DoHJjd0bEXxH1Fmu8ulgK+E6GiXRYXuhCk8RebNlxX60z7vQTl6xXdk0LEVKO+Tql
         pZ+i+HxM7ToXbrpP0LS5FLsbAeGVUJJuIYU/mvwH5s/MfV+7+ftpCw1RtKJwF9ddK98g
         NnRw==
X-Forwarded-Encrypted: i=1; AL+hErHIPVcaAHTlmz74QusPizbmXwTW+Pam0CEXpwRE26XnJH7hKckrSvOM0+kjIgHlpUHmF2yH72Iu1m6G0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsapP4vVo971k8kXqjWKoPro2HbLatOqE8FMHRz3ZbT0ap/eQF
	hvoyi3KSug2+RU5iIJzjNTGWlO4p76Lh2dTQPW6NRNObATeBk31GEm+A
X-Gm-Gg: AZFdTZcqw8PYjr3TXcydJeFRjBg0XReeTMP4rw/HaYWXAI+Ym8Qfdu+CQNBzF2tLHeA
	ytEyaSMWlBMGXcf36gcIF/bIm6t7wu2ATXUdMc+3XHR3+joxeFUqzOGfiaQmzjmVEyUR8uGfg9j
	TRwqk+hPggRocwVZ9hbqMVJziOO7y9hcsGRuPIkmTPNk+lF133LbHJpKe2TFTGNdVyKJNEJrH4r
	741eqyMaj+jDREEQJFCRXdsvbgEEWblkVz4Bm1HAulVkWk2za090nkkxLRjDyyImM5va+mV50eo
	GyvlTKPETg9teqgqED1NmTVPBJxe6jhIC2fDZlWWVx7njTaZyPwlffk2xhpZZ+QiuQcTpQhohul
	0AVqv1nfzXz2hhUvTc8Z3ksNfMNaOXdvqxBLnNcZp3WUu7GTMR/X7DSwyp9ygS8wXPj/JGwyhR4
	mRa/DUBgX+kR/vneMgOa5X3AwTRfra9jeKyqmVKYY58at032qw4N2CeOsBLLnkSSZbGObqbSTzG
	WEdWsXK7ThDB+pinZZniMC9nuLnLnR5iys03AOUqQ365E36EUeWeATqmgKj80uTje4qEyqpMPro
	YInlIm/iGdG389KWNJLhLhPsamqIYbEkKgbszHgBuJlcM4CpTbD5CUof5uAAENyMx3BMGkN8iFb
	FMaKmyxvgZFfCdp235QIcwcfxWpD0CGxXUfO6XsxEQk6J
X-Received: by 2002:a17:902:e849:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f1ba1a329cmr143983685ad.35.1796728490613;
        Tue, 08 Dec 2026 03:14:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:50 -0800 (PST)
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
Subject: [PATCH v3 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Tue,  8 Dec 2026 18:14:05 +0700
Message-ID: <20261208111409.59054-7-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Also remove redundant error messages and simplify the probe
function's return path.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 7a3e8fa3c191..24601a34467a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -434,19 +434,11 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+	if (status)
+		return status;
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				irqflags, "ACP_PDM_IRQ", adata);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

