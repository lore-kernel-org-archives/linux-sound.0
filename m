Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422428;
	b=YQq44CzGeJldGVvzc+9HYvQ6CCZ7nlFyi73Gvcp4ZuItbI/IxG7v7cm5qt1Sj+K8FdH6
	 0RjzVyn8bL9zEz9cZd2qH6Waq9OsG00KxsVTisMBmFzpaKFAdBaQIbD5zgYgPt3nqdBh5
	 aG3yPNvdCxZOmYTA2XvCSnXsFr58pjF3MbO/sIjTDzlH2JbyEl8kU9Ll4ljUmw3wM97eb
	 KpNXzol7OTad8TR0GbGlZoeExSIa/yBYRipPUVGq1jm7xDodTYHJe5HgtrI+qi1mR8lHy
	 /ym3AkGMQKTVX1Yf6vBlHjhdXlDJ1s2lrUMFW5GkiEDG6v0clA1712zAk0I56qAeFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
	b=qslUVFBp6PArX+mNbUqQ4UGquKeiOMSU3QDvqkqQXcMnoO3dm8yfsXFRG6NOYB4koJpq
	 T9q+EXiSZ7jsF26624A+ULfQTP/VRb/S8YFM6iBYvltRii8/zN8iMP14cUtQ72wSpQIL2
	 +wCYKytf1tp4hP4AFklcI38OAtOBIyHjAw4Nr7KHNUXWKQHe+RrzUWuCNuC61wWId44We
	 WdY/UVhlmX7YpJLrSxibNW0H/gfRU9clz9a6j2ARRHMSOAau+BisrWd13wYePZ/ByYTim
	 PqFjxNM07903Wu9As/TS9I/HFIkSVIXzYr0AxUPd+dYyFA8yIFLqdhViJj6d6SwY0IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PV9QoUrk;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68522606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68522606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PV9QoUrk
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1619689a91.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422427; x=1798027227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=PV9QoUrkL+DyoVuE2NmH+EBC+tuOsRQs1um1kZvAX89OG5yvsOUk3cIIp3YE8F3mwR
         rSCPDRlFGhIEpx7QhKVEG+zJoTM39sf7/bMWoxxGb2XsOViisS4gK/v1LoZj9PMXNCT9
         ztTIPisH3LNa0kGMLRfEZ3jYp7Imw1GMWeVan0zcOFRtKjTyIPd7j73nTJyQvoMd8bRC
         zcZcxoCmoyntaIAzypzxP8G7Thx0NfxTyZ3CTVR5JiH22FqgwZ9kCP5GffDMAzS2WFg3
         MGwpth5y74G8Bg6eU1HANNtciEdIthS2InRZYbpQXN9HmTDxDqEo4ya2vgXZ0Q/607+z
         ZAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422427; x=1798027227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=ZfWa9RBM4aTH18UehcmfdDWLM2j31mU+r+m/+U8NTK5fLCIODdSz4LGudjZm1oU6xu
         kNlBIOGo7B76FnWDxkTQtZeqCd3fjcPgCjEmGIUsO05QtR7E3ABSy9XYlYn4FkEgkYvm
         RXbr9kdD2rZflEx6+6Fq0zK8nQJLgjLUMC8LfO+yDpWDNH2GdaFQP+7H9qK5PCWjQONP
         kRnmZwMFS0UBXlCrFLCkBOzHRfqXsnHLG/+54I1bjT6rEjP9w9tp2gSBuSmZpb4owLpt
         67WOmBNTzbfatvpnj9s0ZALv+TQebjiE2DEdfej2rFbSOy5heEavpoHtRkCvuwrj6HG9
         FAsQ==
X-Forwarded-Encrypted: i=1; AL+hErF/AhOzw6Z09cJxtkRxGB0UYJ2NdcfPovYzZXGkAqNKCdrpwf3NRZzbtozivUuQ+19R9MJokag8vj3s+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEe/YUThstRWtUkmOiV0tKZkk7jdSwUa8p3tJtaMT8aLiz252Gs
	+GnjslUhaYuNKNAKJxFI9BqA4WutFLdfM4RNB0jKf7YzaCJ/TmqiP+2GX9Yugw==
X-Gm-Gg: AZFdTZfSCSGmMsO7diuFILbGwBNER7F0yVQ3+4xk/4p/Rj4AiQERJLciIZ/LBoMcKZm
	5OO0cigI3oOfgcwLlVXgpJlgRo3Se+57aVYi8TKQpV+/HBXyeuPdChSksdAiemVD+G/GLtuDn2z
	mv3CjaRWFR/EK60s7IFod/ZNci3Kp7UZUkgGnPQQDibWw5xaOP8jy3iQln8H3OWekYkalpzd0VE
	Ib8z2joLCYHiPoxi9O6B+atR58Ry/Y8mi4/l32XGwIg/+wIQtRwPF2THLEuJ91Co2Bxi34P+wF4
	HfuOIJGWKMAEst3HUeDzbyIMGy+YUgcdjKmTo6Vh2i3+yRJYzAQ++Twc7FP5PCSWOWfyHDsCGDf
	DkFElLc7FHefvc2FzOlwO4BP4Clh0BcEnV50wD0Djg7aPDjWczSu8VTXCS9of9QccPQDP2Wqisl
	fvv/WI/FQ1ZcABxe3cpSEAk1kLfPZJfPFPDZk1p2vVjuZ1VVEb3YcPoP3kM5qtiHUDiUhGvzOXI
	ArI0oO3LKIfW1KzlK2ngw0Hn2ruUtMVH1Xy2peF0jxg+FD8KKJVpaGQvvxQfDWIh/vL58ks9GQw
	dZjT7yYBn9Gc42JeuqJWiMubF2Myr+bm7lFPnr2TdUKyaR8XhW1nSIfvf40Rc8bXICgyZ9JMfE8
	u58NCJD5bhUdCsiyS0t5E11KvjZaM4lj4tlZkzNLCwGp/GTHqmUHnkXhoJ4GLKWsVgIEz6i0gK9
	/KGNNN+dYS3WTXAl++enT4amkszdo=
X-Received: by 2002:a17:90b:4a43:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b94d17a6f2mr1176060a91.27.1797422427291;
        Wed, 16 Dec 2026 04:00:27 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:26 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 2/2] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Wed, 16 Dec 2026 18:59:50 +0700
Message-Id: <20261216115950.999-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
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

platform_get_irq_optional() can return errors other than
-EPROBE_DEFER. Propagate these errors instead of silently
continuing, while treating -ENXIO as the absence of an IRQ.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 3fcb8cfa51e8..d0e6a1da370b 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1467,7 +1467,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0

