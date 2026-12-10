Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903328;
	b=aWekyD1LKcPKmUmHniTuZgKHfB3jFCulYdiYJQCJpAoA7yXCKGHZIZcZtfEaRTyyO6nb
	 LvaMUvdCvb8v46u+22TW8TnnCtf8GnibYmSBIfxjbuYpyE34twIjuSp8/T+tRAVfYSMi2
	 yEbkK7uXpVwd9XJTUv/pZwrKElDz6Vz34YvGWj5ntZS11pI7TsBGe7KaIwj3l+Tq581dG
	 azsnHRgxsv3HaxP3Lx7dgqYSigQgtw+8KQwXhkUw2jd2xRXFa0VG/wsqWXgTjh4ffFHuc
	 kYMuqh2qku2UNyuakuq5awq1rOlSkQ/d5l+O+2wBiULcb2Qj5Lhl8QU10x67BMLlZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
	b=RoCD/1IaThQ/1C32k8DR9cOdemN5h13wWFKpXuVbKdZCdoy2fnMxCQJqkK5vkcSgZ7D8
	 u4y2Kpth4cBS5OVVsaP+kTocpvCWWPW/JAzD0bmhngjKWHfS2jQFnu3Aq+7hxXBi+Nadi
	 wKjVxvoYwfnz5mxFrE39w/7xASKFPS+8hsEc/Asq/Q1rLUxMKjBYjnnf/ODaEJXRh9Poc
	 FtcHZD46D11DRRO0fyoR5cvKhdNKc9ZUkt1JV8fjYg6Bt9lIFBodlSaf1xVPtnNChKG3t
	 QIrm47OWKIQaxLi1EQqFrbhV1dJKXlDblknfl+Vm3l6RaADs+Y5eOZ8QG6D7TpnNsnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWC7D1Oe;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C08606A689
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C08606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWC7D1Oe
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f041f88577so13592135ad.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903327; x=1797508127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
        b=JWC7D1OecGGEzh2pw7PEZ/lBQWGDawk7bygtcDDnLYVQJZl+vPBizLrf4iVdTNIV/u
         YADcRR1tfmec+jqnDU4CI3+2eMueuJsi0DyGogl9UvrboNuSC/BB5PpTM+aWkh6A0tvR
         97Zk/rUJLcRhAd+WSZRxQWx02phrst+POcrcYJQv/skIs1PWF9yw+rV/mcXJGM2r+C+9
         a3DDLpschxMt2epAoZwmPNmM5vTVNVBTVtcXqmQTJbLG2NWaPIyp9saXlwKKHIXwOFju
         WT6cjn+iCoArRBiDKPw9DvDRBvnQfWTWyhlVBx9z2Xb9YtNrkNXw+rMJ/6QJw9ldbdo2
         xGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903327; x=1797508127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
        b=Tud4JMwy+UJDA7UWT9QI6khGFCiS+BroSgCTc2dg55Wey8gTaGo2DUvsomdbR+JPjj
         Ds/cumWsB0v5NCr7CowzIXFhjv5JP98xgoK2Qc+yqRMJPZj8ZKoodxpNnp+0WYN1tGzW
         89NhSUpmp30HFMP9EEWl5F0VmlPoebVjhlcGwFON0Owp6UBT7E0H8jpoWDAf+fPPK9WY
         My9p3sPo8y5hURuTuiO06ZxR9GUBWxhd5/qbMg4m7RVc1tOYpmW3JkCz3xnCOsG1fUXl
         N5hlgbBKhR2YHs1q5HT/6QGEbGIFS6QoSrtiWJEO2NkqDflekRGOrwVmj7Z7SA4mKQIR
         UdRQ==
X-Forwarded-Encrypted: i=1; AL+hErG8MOpWMjzLKXaDm3xMovoj4jOFai9rHC3rvSxCm5LCv8kROQN+qdvUw+PC+BZYG5N97dXA9cn51lp/3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoYbfYfcfJhJmBT+CmtxuWwP02mVQ92/vi/qvANt1XcUQU6O5x
	7h5TVjuQIUBtE8CBgfXCSBIUO1wz+E4r9C3QY0MrpzSnCJruiFvEAN3W
X-Gm-Gg: AZFdTZeJJkwv5h6K3PNEpiCMeWhRG/nNYxktADfJgiWw3kD4LU6Xxn+sLyqrbbiJRVb
	i5x36H5mwt1qaSuTp531spQeW+gKHosZKHpN3n/ixNy7LFgMVWmS7iWB7FJj0M3yRslVPlkzWLd
	trmroKU27vcAPS9W2mElDGH8X9BRMnc5dtkDs1dBXlGwmKXt357kbhRevTmP4OAY4eOpCUb+Y6V
	tlXkhHUota9SABnJrzI0Vm4N0bBrzSRArzSdLPDt/aZUTga1SUopZGyq/uMewTuq/0yMCfRGK1s
	lIVrnIq6wnMv7CyBOj8g5c4giPz9zgZ/oc51Jgp9tAoV9mZ4ExHhnkeHYTuEriARtyl9OGoPPGF
	dcxniGI/Dls3EXWKZTcj2yIyCEzLC8X6ExqCBBl2bHjelwDcyoC2JV/iVeiyCKXqm2uWlo+d97p
	Kb41NWH+xc98YDiWiu7wfQxaZzecm1KCBLqlt1xRFPqX1hF4clBB/XtuEuPL/v2wj0YJNLTi0E+
	Busoc4M/iO/AA/FgDS9AE/pPIdB8PQqj/EJZNtceemZZurJHLIPsBkFEl12enSIqrn4Z+OuJeOY
	G02IOgQyC2yLW9DyDNwlSyACgcjmsdbyZ489wEvkTvl0STcv2FyuD3e7MyR2hpYckortVk3J/74
	6IRwTcAV5G5lcF4w0yII4EcSLs62ut2AHDijtVlsUysBT
X-Received: by 2002:a17:902:ccd2:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f42c572e5emr54393445ad.54.1796903327124;
        Thu, 10 Dec 2026 03:48:47 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:46 -0800 (PST)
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
Subject: [PATCH v5 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Thu, 10 Dec 2026 18:47:59 +0700
Message-ID: <20261210114805.355101-5-phucduc.bui@gmail.com>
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

Remove the redundant error messages.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 879c7b456fa9..91a9bec5bda6 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -420,16 +420,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	return 0;
 }
-- 
2.43.0

