Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466279;
	b=iYA1r+cyV5Qjn5cc88gNsThlKtmGrDSLwwhPOrxzLS/1VE49QSFUIvxbjYkUeKvxfXIT
	 Q/1crs2i1BijwXSvrzsZAj3IPgTXNxkVB5AT1cAsHD0PsfDfpM0cuW5KXKVhIrGXS+dJB
	 FuR0wQWWO7SXLmBi6hn+2ag52irFLoRPZYp27lXd7Pl53Qa6Lj2ebxZf1WfdB6Puuulxe
	 56vjw95mn/Wks3ham6SmSh2ibZLJN5H+bD6TUo3h+cl7umbESnT1pkpWLoJEM+btoMZmA
	 u2J5UQ6m6pg3UW4JgtDfJe3qmcexvgvuK/o07InLFdEv166OIMdjtK1dTVYwm+qcgmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	b=lJzoKllopc4XRKFz2VtGKHoHxva0jQC/VR4ZQTZ/DpMxZDmfcDlIUb05kuWUue69CYlS
	 IdoTRGDyg8/pANQY55LwpObCHzGyu5KNXCcNYqMCFkh3b2IA/foDDOF+MYe9z1ksuixwl
	 Fy/Z+lTJlFQBYtGFCqMDYmEQRCHE7NlH7uOjoqa6gxK11ny/5ggffB1EFsx5HU52vLDwB
	 J5pPKjke6YmRpETw6a8M5fpAABH2g6VXjBDk+6Rezoz2mcXh6PBkA6mud2tNDYVEcnbIc
	 xTGFuRPzOnllQT14HZtPgSDZ8rNylTx6+E+5NowWJXY2o3PP6z3MyoRlfC2GNE4ro1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYnoPwho;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC9F606A324
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC9F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYnoPwho
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03920c477so1373125ad.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 16:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466278; x=1798071078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=VYnoPwhoY/6dU2yV3eOHSQ1/wsMe2cLJ+leY/BjhQoTmKh39ibyavbdIQ3cCSTPvJq
         6C9+O/87rcO+ak69qNpuYA58BGtfgvD7Lf+epLZqmYM41U5Q7w/XNHe1U3O9bOV7p8AT
         lOWKK1xR8OSEarl3pQyhAY/hCrRMHvUIW52xGKLx1vcdTBYqVoc5hDLK+TWi3qZ4Kv/R
         vdx3M+otWVEErUoi/oNtsygsfHMDg1L1LgbZuaB7bBLBDm6cFCGCLeJ6Wmchpi7WiBkq
         9FmzCwTnkcDbiGdQ2Evhtmpmk8SIW2i6ulkzlvocBqNXiv2eE0vSIJJSUmwRfQX9zqSm
         cQ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466278; x=1798071078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=B4Pibeap4gWVCFLCg8dlAD6tJOh84iZin66cRq2fFPk6D54g+cUueyck/nk77MXlfr
         MTSyB3m27vgj+tyLrN/ZdrxatbyNZgbFdkuWuFKg6ajV2hW6rvi5u3H+f3iucw1XdjBJ
         W9tj6OZjgX9Q6yAol4RYJ36gIM05uja6df+KT0hDQNjzh2xsgrqyjvnWBkxTKmqjdppX
         Kfn3tigoR4uJCYjFB7HtkTvX3rwNrpZww04XEJIADc1m7Foyg0PQQjmTEg54ofNTmQ4R
         N6wVm/q9DWI129qDt6v+LNGT1gOz3h0nVgOJQXqEmiGrzroRmGn0x13Y5QdDvQUZw4gP
         jGjA==
X-Forwarded-Encrypted: i=1; AL+hErG4YDs/Jo7kJjrI2Plc71ORQEY8A5ZHnDwkenIAkvAjsLlibGrGci8fpQi4UmObOltYUCGdafAIuTkTFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNo+BxCZHI07jFXTqxP0Gmhu8VSIugIjNCIDNsMMZDcODkKaA
	Pu1EHyJZavTgWTjKyMjSa41nBIHRnwvPsyrg1BLBHP2iDjUbEqfSoObp
X-Gm-Gg: AZFdTZerpI8i0Ot/mhjyOm+BnYUer/XdrLl2Ox+wluqRXrnk+lOBRBEQHdpWYUtyhSj
	u3B1+aoP8RfiMYvYhGJsbP6POWKruzNCDEkiMH28syf0vy2s5mGkWS9GP12OaZeAmmE/NtTbzp2
	pG5jGKPW9oJDqjHhmJQyTBoo33fpyMe54w+5xZitRdtc1i2fGAekQVtveo0od8QI2GSdiFpHd9j
	NtR/bt0OmStFIHs69z6oGbP9ia0h40hku/rBxLt0ksXvRHQYRI0Sik6H0xpYlYBURoVwq7iFUIa
	6dywwEey4EKYJnwaS+jUPtT+hMoXd5SSMqnfcyserjIU0polCX3Ujex/vlIyZnkuMfHPdZpPbFw
	w6S7IO7kyyC02bHyAJxKdvqb5evLOMHhGJTwl6LLiIW9Tsnm3ZS9yuZmTliWmYcA2F4BD8xd3dK
	k6+ClVarPRRSjmYcw/0SQOhUo4S+e9s2OCZxCsDHzaF02KRKvgLTOmP1SwW9YGrnVWwjudaayxd
	bKjSLR5PcXEjibPXH0ElnLGhSulBZ3bwMssiisH5pfyuFbSrn9z3W2v5Jbn+/EPMKxw7c/8p5JX
	tQOTtsaQXWD0Lt72wXUHPch49y5zVQ9/n65sy5mmEnUZfvl1wLFFHHzAE5I91XGdizFOdGJfqt2
	jOIgfKvaZW5d30MuwY1AMmmmpqyx8vr7pyNEJS9miZgh0Hd+3y6LG7x4hbTCty1oZb8tACjwwod
	UVhXozONG/k/lEmzXLyNQLayKKgMA=
X-Received: by 2002:a17:902:f791:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f54902677emr1183585ad.53.1797466277782;
        Wed, 16 Dec 2026 16:11:17 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:17 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 2/4] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Thu, 17 Dec 2026 07:10:47 +0700
Message-Id: <20261217001049.1309-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, the clocks enabled by the manual call to
fsl_micfil_runtime_resume() must be disabled by calling
fsl_micfil_runtime_suspend() manually if probe fails.

However, if registering the PCM or the component fails, the error
path jumps to the wrong label (err_pm_disable) and skip this step.

Jump to err_pm_get_sync instead.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 00711900b2c1..976cac4ba383 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1665,7 +1665,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1675,7 +1675,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	return ret;
-- 
2.43.0

