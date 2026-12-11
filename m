Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989603;
	b=KlFZmXCPfPLHenNEZRvsDVukoKSVOwGXaXgdwWOAUcVGIvLyNthIAeC4/Q8Z0mwGSmG9
	 B7ZH1C6sj/NxUNs9qqFmPABBckl303WWAR7Rl5f+bfIBLxQ/DoSqUPeYOTkLguUgNQEm7
	 XzgualBJ+b0Goq1KL3YXGQ1IkzndvLErlWgtI3qQ8kuhmGhHdPbTEqQsMifE+xP+bMIEq
	 2xVg4lQPPmEYe5xMxhsZkCQ+Y4TTlsjsJA5+HoU30RtQ94Yp66VUiH7+PI2UfWycTtUco
	 mIaxYSFu0IpCsknwFG6G4sxDxBJgTANKgXxznx2WP1eBbzL7I9Q/n46JWdwn/Xw/V1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	b=hVtn6FKU4WyW9gsXVBhusX38TILv2iGFwB0N02ukCWfR9bQnAvDwIWS96NqafUHwaI5J
	 Famk8AdGXrNLnK8T3Q3t4XqOWT3JTiDpETg9RfUOiU6azG8I0TogcnpkTJCm8GITVT8sl
	 nXttT3MUJUwk3a/I+lyGY5x82O6fQ0IxKYLLSdKJ+be+YzQd4bB+f/mB/PFIB/pe2372A
	 ETYfYTKAvNBcQWcI6M/yrPv/Wkz39culUkFi+Kq2i6PNJ2F5tkQVspfEEmEzaeD12WLk0
	 vQfCR1snybKF9bL21xug5JcUgGICGhYm1MH0LpeT2UOu+bIA5Z5IGnT2ZU1IzqxlqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCNniFMn;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9DD606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCNniFMn
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14f644f55so388344a12.3
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989602; x=1797594402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=YCNniFMnQu+lpAb0oCfb4hXeLgx/WOiFkVe5b1Nj8dsMHO8S2BhhwlAsmhVPb4SiSn
         rX/x6eptY+QxK/MsIzXVeBH2GUC/6CvokPKr769eJM/vtDafwjXfy8ACtqMUWPVoC69V
         a00MUoCF+AfhUGxcwEPdRRtcySId90VfmgMHTLnO3hqoTKgIKfe1HGPS0Zc+wyoMXfwR
         Ppo82QEB5t3x1duR4I9pfPD44EJLFnzLMpGBophUE3JxGsbZze9FyJp7bueAQYJBTWqO
         s/z4j1Uq+q3OhrlZHuS1ImXy3uBPNyYfxnRiYkoVHq51iiyh7L3UehAzZJJ7X600UK5F
         JqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989602; x=1797594402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=DQ8gdQI9yS0CyJgYoWeKIL78IhhIqUHR9RgqPN1ef2NQTYjIde9/aMiT9RJrUyrzTU
         +OKWYAR3R/4/my0bLXBmLDD8zB6c5Q2xvC5Dxw+ffQMJ8Hc5AosovFDnRv+Z2ajQgoIp
         +q1Vl4jFN/aYI5qurWA1S7pJUyvrgmLRWfUIWptMS9CtAQN5sy6yFHB6g6B17aY+rJfQ
         6IdKh0HZnAXrjLME3gTLPPM0FAeESL2qg3jdvMliCx0mJ5xfvxgK82dm+gNS1iZj3v7y
         0ag4ER2MTpwKpx3mpluED7o8OcTffwRsGNaNAnqUwtTs4QcR2hYG5CguAHlg3w8Ur0tJ
         gNPw==
X-Forwarded-Encrypted: i=1; AL+hErH/8iQVTNqvMj2W5Sj/jdSSvgcmirzvWqaxrB+xCQXrIZ5w8VI3vOC+WhD5ych3XqysqipIvn85nDjImw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQuAASFvjyMlNUXPfXyRavyMLMscWOYv39kFy9yaN/4XxsI+LW
	lraUaKvikandiA+639tpcHmFcR9PpZgx3SAhrCzL2V02mHsUN6CZO/fA
X-Gm-Gg: AZFdTZeGbtmkKP7u1/JgLgeBuNUzwBkhFozuvd1XHDVF24TwMPooRcWR8i7vhzgEBe9
	dqJemj6Jz2scXPR119IVDQiQpuu0o1TFo8TIGl6OaYz/RGAAl5Kimcgbx+BW63pJ0hZJChAWMN9
	/HZBaYdRvMyol9W4enJE1JgWSJWEkftfiUC8jNT7y2Fl1gNY762F46Oo5pem0wTd4lTpuVF9io8
	4O7MwgWgbd2QA3ODxf++vxhTpIoIM3mMreeUHswGgu4gk7MsLSxGk6MNE/KE27Dz1xjlO/btfR5
	24y0fVsX4o2wDtWUL+4V6DbuTfRm9VXmnpTOUKEFleHOAvY1czNhfzv6O8htjIdpfXF5cZHgQr/
	aI06sHffJaStqicomMLGFA0WVL2HC5058vx6uWTJJ7uGyvncPqQY5NKKd8qULZfAKB6/CID1sZ6
	6H3GkKKaLBeuFdOoE1hODYx09f+RtGnfH8HHSw4nkYWJCWSZzLhdbyZvyi41vdKxx1/Ew1cXn3e
	6zUjXp1uArzhGce4MFsZaugUraidjePW36ppZqLmQEG26zSdjBwGQiKzoLjOaZzXNY3lpd+NCdo
	J/N7KMk5GCjXqtLyZ+WhebOi1QNOA3vMb5rvAHFvpwSurE9Ltri0bDR9vxTFNipnGVeVNAgB4gO
	Us6BA39al049p5IlgOXpWm06Dupu72hKfFakpMBIVATvatha/Sj+4mCfvmqura7H4gQ==
X-Received: by 2002:a17:90b:4d05:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b8ba8023ecmr2092685a91.59.1796989602391;
        Fri, 11 Dec 2026 03:46:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:42 -0800 (PST)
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
Subject: [PATCH v4 1/5] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Fri, 11 Dec 2026 18:45:58 +0700
Message-ID: <20261211114602.787526-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

The probe function explicitly enables regmap cache-only mode after
pm_runtime_put_sync(), but cache-only mode is only disabled again in
fsl_micfil_runtime_resume().

With CONFIG_PM=n, fsl_micfil_runtime_resume() is called only once,
manually in probe, and never again afterwards. The regmap therefore
stays in cache-only mode and all register writes never reach the
hardware.

The explicit call is redundant when runtime PM is enabled, as
fsl_micfil_runtime_suspend() already enables cache-only mode. Remove
it so that the regmap stays writable with CONFIG_PM=n.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 588b3b8b68c5..00711900b2c1 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1658,8 +1658,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENOSYS)
 		goto err_pm_get_sync;
 
-	regcache_cache_only(micfil->regmap, true);
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
-- 
2.43.0

