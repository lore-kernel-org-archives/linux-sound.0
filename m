Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903338;
	b=ivS84ISoKdQfExwhegd74yMbFrGbiIYYsIMMCr3XwqUQfR8mNSTrG5d5NtWRHbAydNa1
	 BVZhP3QudUbKhK/D+Zy7beOrIeleJIe84LGTD0Jti9269aiv+CtBaCgxP73fVBGQAZ/XA
	 o7TDacjDOulaUGa7Fe0P5TWrMnfj3KMQNxO9ILoZ8twHYqlYhDRnmpeA+xAyDezndikCK
	 DJRF/BOvvJmN0HC7TKmd/g+lAnc5/pO3XML8Ysjkfk57M8tffazvotUAndiSYlYiYJimI
	 3gLCVUK613qhyPoyY7VOMReEKzkAID2Jz4zvMP2mCxd3M/YwHttUu1h0MsJ/DfqFcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
	b=cVAmrkBI9hN/qov8ZPMfTjCdd6E7x1riy4xRXJo4rvSwZtdlEz+3EsN4yp2YJZ5I8VDt
	 Tz3ZXj8MXdGVzbZNLAXIsWM25SR9EVPIZnn6mTUk/Qk2s79qI46EveAD3u2lmH5AMga0K
	 +xZQgH1kzsCKqL/e9ziY8V7LkuCpdrzr3kpUuThVwGKJRNPk1RSFi68TQ91h2NeZo2Gb6
	 S9UEfngpw2bu4NdTcAdLlVNSLo3A4LZ+Aiu7x2OeIGa2KieGWk7JNVoQsgNNBETc+CGVT
	 9rNr/BHdbdKmEjdy64W4IJR8qzvwkZoyOwpUTYGHR2XNGNEgYZVaJUJhVbSvtR8EUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW6CelU;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49033606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49033606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRW6CelU
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02f04a426so18246165ad.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903338; x=1797508138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
        b=JRW6CelUHLfHydFdcgGIo3cjqzzyWWST9s2MikwIJPdhIBOmP91BSYtwYNBnfyHM5O
         mjh9RxXTghUIIVtSCZiMXkdFOujKfRhvNs0iVRc+PN9VpC7nGwKiEhN/Ok/RC87fO8dz
         owcE/Q74uHgsRwvAyuSPm90HF4F1HhfjqVh4FqIqUGV1YrbD17xISqJDmfZ63uRfE/oe
         fbcLZahy1VNoliY0k+zF8SWwDKcNVPcAg0x5QgFjqL7ZYHyj5Yco9i3tBpnvXn+HgfXB
         ib5l32rNUvrttHkOFCvDfyJ2f523GL3KlhMqHvbMok2obpkU7Ic3XjG982igeCjgDFA4
         trhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903338; x=1797508138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM09lEHMvDAGjWw2s9Si7FFVt7oggr+4Ppobex9+NUw=;
        b=RTexAG7VyNEMjiQ/+bHI0P+KJ0qmcYG+i4W/Elwbp5R7YyCjCZbZy9hfsYzlPCJcwq
         uG5dg98Uw8wSugABSByzIMC3+l5TECfHzZM0Au5yCL/NnthqO9JXBh95GzLO1WVsG0XU
         qrxox1lor7nNXoDtiFQ8DpwYUVxS1eucOVVwQcChGZMBWxwYrPnTujMZ+ZvSo+lBoaNq
         I6i3F9xeeYeOY/5aaezmi/N5qCYUPSrt5XoO/u7BVPUeL5qxFK/NWIdke+mtM29fpjrU
         TvikWOtsCH3zEPNkCUT3h2FvKtV2u4lrIaqp3X9NSLKdgAjfPm+n1eJ7ehUBqjckskF7
         XEyA==
X-Forwarded-Encrypted: i=1; AL+hErE8f8R0aUUUXFmCxdS2AWYHA3sL2KmsU56b3i9Vrz0gGD3JXUwmnhPm0q7Suk8k5NotyiaPRJpRN/MtQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLiyLln3IrpSI/+20a8u9NBgqC83QZGAOI9QbynCdyxI4YvJ4N
	yNrYq6XdyyXD7POEOhpk/PPIDdMX9T60Y5LSuv6pimr7ZLcbMuqgdSja
X-Gm-Gg: AZFdTZcqGSbhlCuFbiCeqRPJkQXQaOnTaGsPFib6HM5hsv/+L1bhAToGMjQz0a3bd1q
	H8w2c7sjIpuzOEvpMnoIrZ0LUdVQjdhEVn9l9nDnnk78XdkJomDVtR45Eqae8+DMJvVt7q008ue
	lTfqT3pLaU1IeeF0gK43s9g6XeLE8pKc0XxddeYCXnUb8VbaV3cNOm3skCFaVt6nw2ShmoWDT9P
	8B8WuBdWgtQmCWgjsgqyNjXCDIroJoJLcX3VeFscWBfyZETLs79UnQ+BfZk9Rz6izeEDEWBMLJF
	mF1cNFeWbUNMczdkOVUROdCbnorGY6iO8Aaw8XjIlhv7n0xMykCOufbK8A3SswvZofUOKtxoAyv
	0OBfNTDe7HsGeSLJDUhPlXj4tB53Rw6rE5tfu9bkAvY30ZpE9gid3T57MizzvpxNK1cfE5qKT93
	sHCZpXWOR1SKN+xlxKU+KmQTQm8Jo24Mr7sdGZOx4Vj3JhI+TdCXHryNoPfKHEdctyjbVwnsm4N
	Ys+990pk0Fuf4FWK8MUsxaNVfXh+ki+6KtEIIaj8QhlXOgWz7Los9WTbeTOo8usiOBDWy0977rI
	eTBxMdjusimtz5GAmDWHGjBqzRriSbb62EZstli++pE0pek24ni/JwojQIQSBO2UgdKeGNWZCSx
	L4X+wpl0R3PaSCcZCmqx76yz87ydhy2hLt2Qtvx6Ldsjw
X-Received: by 2002:a17:903:4b07:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f42c42f4ffmr53255685ad.9.1796903337648;
        Thu, 10 Dec 2026 03:48:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:57 -0800 (PST)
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
Subject: [PATCH v5 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Thu, 10 Dec 2026 18:48:01 +0700
Message-ID: <20261210114805.355101-7-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Also remove redundant error messages and simplify the probe
function's return path.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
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

