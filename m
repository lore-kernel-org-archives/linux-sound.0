Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823557;
	b=gTKvDDKx3WkO6rALtWWHbcJgOinm4+vlh94X885X+jSDf6RqJjnhO3ecHb+iccuPIolp
	 D3cfjQFdWrPfe+EHUwU6++Y0RDWHzMnJkKHrJkgv8mBM5i0OVwZD6NYhiSCNIvrTpjZlZ
	 P7SK1JaAueKBrc1RPPSPkLZbhLnkmR7xlWRgTV0Na55uGMJQkiCP+qbcBok9oXtY3us/9
	 oZW19r1d3fvrL8L8FHSK6jOuw13vLx6j79pLHf6VujYLVcqaVCGmApLOBlmkhiPGg9HvF
	 dueIkDM2r5+++wEetZNTcknA/AcKQoJSvx+Hx1+CgyTGic2JilaOtIi2GXw8V0tRChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	b=bJ3T7UdmiDQ9JOu6HxhkrZze6tLEzGYXOQet8uIpkS+N94dQMX9xS9mWbMGeVbKEorZS
	 nwzyc6M0gpmfsQn92uU3SG1aykQjV6w6W0Zgjj41yUQgV4nIlMH5SfL0smNPdHhmq4ajB
	 VzgKO3Vw+eZ/9Hsc7Vqx2d5WuhUP3doqz8nCdoY3Q6xOt/IwLpiz7OBAb7WBRmhXnV6JI
	 eHh40RhYxL2si/bj1dZYhRyWYbdqjPHkep9T7Y9jkIBzStRf9HlnYkX3cvWK3zQYwYoLM
	 bh1XCqQzuVo4jgm5wgwWsDRvUdzTs3EZ5q0CnF2Eq6OEbcuJ/wO2jlQRYXgf553sCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCVRXGcH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD0F606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCVRXGcH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso865106eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823556; x=1797428356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=vCVRXGcHo0O/DlQgQmLzxSnIXR0ZpDjv3mK6AidlEvm2BRMd2Ov6JHX5ih+8gsiUxv
         bipQQu3jUQwXPMQrbEmh5mp3sneCuaJVKH0zpnIPf90As2owqVadFQlWx6jX8sE09IHH
         Qqi473iwGHkRnia21nnU4yimq237eG7TT2ViM2bRNle/Wh/VPCR0CA8D8M0mDbR4LRsx
         5/3aqOexBtYcZ7YxBhdQ9TjiV3+34wcL/X7RXVZY7WWJwcGVRY1U5dORaaoGGabnMCBK
         qZCCdhOgDVC8YoI0eof6oxU8meeFAMuzigj1GQZCxN+NrKww62mxvWI+V0f+qkAgShPr
         J5Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823556; x=1797428356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=OZkBVs/FyaDDSF2q/zdEr4tN+xV77Ujv8Zr8Ii2cMaHj1quAqonpA9zssNYwgQf2dd
         JNCem/3sL5XYOPRPaW0j1tas6DAmduZMjXH4BGUJtSwt/1IfYFhI33RGnp9YN6r1f1SF
         HeYjlqfmKHrgEIW6aoXZHlTS9yY5SZL3wTZLWXkZiwBzkXicgVHPLldcIn7qw2V0B0dL
         BGTT+iE0eODMIarbhpM3814WhJPpqQ9m69/SJNOdodYHAcEKc7dhavnL6oACTl4yg7sh
         FtRiwEwqX9mI/rG3Mo5KGcF73bQ5e4uHuwRYpMBFp67PFVia9+IIc+346u7Zj0CmBqMq
         E/5A==
X-Forwarded-Encrypted: i=1; AL+hErFr4ZyvGEoFV5NEDo9T12Qpbi/Al9nb1T1AUNr6I4TyiiNtmxDuHcQuAQmXVglHaijxXv/RCkItU8gVzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Tm/soo0S1q2Hwd55GgfBfxMaW7u6zebNxE84nXIbcubHc5DW
	XUpI5S0wy/giBwLYBqWsJSa7Lm3WJ9srdb69kCsqNkQQ3L8FyoQnjTm7
X-Gm-Gg: AZFdTZcg3mFPxvNBpnDlvzstSD9rHVhLF8E/4DfQxb+Ee5Vt22cfSb0YxA7yceoxIUf
	7iA9loSZVIWsnjmg7ZwDg2tWuoEPnW+QapDUcxewiVGT+W/Eq6U6qWmWiRn+iiUmZlpT1zwOWFg
	VsiSglba3tAqN2xb5wt6Tco5VYiqA0qMUv0yY3t9CaGdas1NGCNAg4v3HARBC2h47H/o4g3VbkO
	g1qteQuF4RBd5IEcd8sWvMq3ap3+gbU9+NWCnCqa7hmt4Nl2iY8cq1tijWKuAJr9cJ/DvlJtPz6
	EayQejJpqG4k79ZIccxI+URFLMdO34LaS7WXq4ExTWZTWJ8dPSWnVAtSGpiUmC7JVXKSWy7GFSZ
	2zXM8rHw9bVKzlPV8XX7ICvFQz9xm7fYjOD63CpJJEhxF87zywl94Tm5TqydaqTBKEIPxSMa90N
	fFSlQGX02mEtCRpP4lA+CFdWyr/M+nzUitGZV3POHD8xa+3gt7yQNs1oxUSCiK1Q6M1WWK86lk4
	TldyhLP/V1IorM5LFcrEN3sSRzwsxDp2DJnUJETOxyvLLL5EXHfPXAeOJd2FySseYosBbrWqoA5
	M3e4WrCtyr9A2UuNL7oU85Fa1xEJYJmb+K5VQrvqNlUF1nvPCDVCeSsG3n6NkgW4tgV3EX0q6Jc
	DiMfEB5e31YAr4jYXRk4fRT7y6H4P27xTYpeUUmiVhzucnBrk20Vx+H1W4uypW1zOch8S/gl0aj
	geHlAH+01Z8MkU44c8cmw3hQ==
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr8187874eec.13.1796823555760;
        Wed, 09 Dec 2026 05:39:15 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:15 -0800 (PST)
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
Subject: [PATCH v3 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Wed,  9 Dec 2026 20:38:47 +0700
Message-Id: <20261209133851.1244-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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

