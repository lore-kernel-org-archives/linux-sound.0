Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383033;
	b=gT5e8XFumWij3b07xsyFdiCAaR+KXoHdLh1Ve8rB+mvMTBx1r2LW8CPGiw3h3y0BJJoG
	 ddugRyWUzQcQiI3Q60hleaN4cLme/xk6l9oYX7P5WswAp6jJVlTioPeXrT0PxT3oXsXrD
	 HmSQdVu2VQ8uCzMUn9w8n48lziI4fkHwxXABFwslEF0CFNaRHe450I3zd5ElBaDRVs7n5
	 SeUgs/8eEns56Z+h/FSkfjLccTWJFWn7BUaxlpsWeD5KjZzTuudSHUE9S/vmiS3nH6gOq
	 MVkQ3J9k0BIvQ5HHXzDPA5ebU33ylWwHjBB0JfEgPKWnqqVG6TL0g3j8edJGFNRvvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=voZL7pA61o8ME+5iLLEYqjrk0+RBKdMSrp5bCLS+uee66SFGWkdNW8xQKzdey/6X3KEr
	 kx++qNL2HxHjPH0E1xmuknLp+9ltRpzNuMnF9gluD3xR9KQDegujdtn/JD+/B83lymD7N
	 q56T03ef550nWWbkde9gQ6nrTjq9rRTILl2bpvQ587ZK0KR36K6gVa9BRofWQERgXgwe7
	 pLCamMa3XpMIj5QOt7H26ZVfmb7xxvD9ckwylfFukDeqKmg1W7RJxwt4tWRVX6umFvI4K
	 eKdx4IfVlpfrHkkzMg7Ttceyc3xwuAranb1TbQaZuwHQwr1oceEugAgJuyKBFEaiXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z+gxB/sr";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8DF606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8DF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+gxB/sr
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b402824d07so413986a91.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383032; x=1796987832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=Z+gxB/srqNk4Yh05V7/UfevHhjYUBCUq5VjR3KwpYVOE88jMFAUoTJbM1xhYEVSja/
         NMDAfdblgf0v7jGOGons2eiiuoyeR/bmPr3ZgnH8miov/Jf+4yg3m75XQebDKGEghIRq
         lf9qyyg/VDu3m9PXwmLZC5sPjaHWst7IQX1sFCJVcv90aI52tarm7+gACZeBDy9JBUTZ
         Ckq05ELs0d4m90t2vX/wLLqj3ea1FuqbtY74EogvHphmEyxv2aAslMuaTs6crmHH0rTz
         TojTL3ercYhx8tWEn6pp7uCxD6xmS9MvF7d7sgZSIx57OvpxPCxbpb79FbXv08UL8S40
         dg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383032; x=1796987832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=wXqqQZ6R/TyZclB6ef/rdaK868K305pqkPpT3czjPYviPSTwb8cENaiEWaLkeqmm22
         FxBtla3EcqTlmogJS22hRjW1/DzkeETCX2bT6ddlOCr5IKjQAcV9Z2LkyPNgdO2Ey05X
         z1rPsM4zm0xHCYQmo6RpwfVfMTMUpxFcsg03IA+uBHO4yH02lZRsQLkTeLx7H4zDqw84
         /sS/JZJjCB0UskdlWiy7P7ET/Smpw4eLmZ1BvT+n++xzvgPxW4Lhs3V0DXymzjUnaHLr
         K+Zeo0+LE2CmLQKRMd5LeJBBGoUwJxu7ba1qvhTcF0wu8/lIAvfCiwml343h4tN7kE43
         eP2Q==
X-Forwarded-Encrypted: i=1; AL+hErFZpVgCCdUCJY+3hUzHDdU5QH9+5b/MajY5QdcmsGwUu5FERFNtkco8ANwPsoAUGo+wKYQPo+4VozpzpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEbT/SRqPz2mwjSdWwjBSyZoiqz8ELb70Gsykn10NP7sryvfm8
	nSlTv8vPkQFmoV/zElSbkyiWPOXyn52OaNYYgroebHiO8+dNDUQCUMoaCEDceg==
X-Gm-Gg: AZFdTZfe2ILsE/L/FrsiWXUJxa32fiIV44BR6A0HK5YwfzIn0PqtTvQNTkrw4nnepVN
	LBLeqv5dCtofJ6f+vBXwMVSgQTqxFqVMfnEna4zAYvIUtX0pGMMf+siKdLuxWhXpVX+KlI9ZVwH
	e8HNGiUOZEc8e2jpqeZG1e2jEnsdDs4nvoMUFfR7BOO5YF0X7btaQQtbX5gDFKArpbApOMZ4TC3
	xfym/HCRZvS5QGUStB4uUedj21EEtlLFgg2DFpksQ34a4/LxXAVsKDuSo23DnOyRFAHc/pKSNv+
	XdhOpD6m22xmoje+QK4MFxhpZlPPHpdtQ5HZKnybsH1arM6GJU8VxCf6Ry8RDQe0BpPL1n8EjNf
	ywPot3HfriaImDPYUdyXH/dGkpjPWrFiYNt4RCqtBzCGdxA37iRTi01JzHYwzEaYMob7HHSWMIq
	tycNTAHUcR10WnFs28QArhCpY9f5EGWmZTlkVbFFmDXs5wCLRggLKwlfvCnys4/o7gw4NierVWk
	eVc6Wz2dgA+29VrvJBykXSHH9QY3iYP4lk4CAujG4SAKZnH7FiNqrS8/YejAF8WsTxx2lAORXwv
	bCYhZY8g7kpddirqF5BILfF0LBRElTq7xxNjOWzqgBPPZ4+xvwXpKIFNgzvCdRaXQ8dxijUhQux
	nZHmAHZDmUdclJxML2FdroUn1y3k+p+u4UzKhq/I+OmI+
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr1537821a91.53.1796383031957;
        Fri, 04 Dec 2026 03:17:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:11 -0800 (PST)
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
Subject: [PATCH v2 2/9] ASoC: amd: ps: Simplify component registration
Date: Fri,  4 Dec 2026 18:16:37 +0700
Message-ID: <20261204111644.63432-3-phucduc.bui@gmail.com>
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

