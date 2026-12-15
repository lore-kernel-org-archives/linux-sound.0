Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336014;
	b=MND7s45pgYoo1IfNofalbb2FRKPqNGPNepEeBfiRg2ydblZftaglxTjoKGeih0IgLWBG
	 J8Xp1W7D8Hg9C7OLZFpBrBOpfqzMqGfKVW+ZcqfyYt+XoXZk5BjLu92ZV0Hz1T8Bx/o9N
	 jt1EDNlMWzMPGwH/2fvcVFLE4p+0o2qoMt4BBy39ZfXrer7aIp0KYmGJchImbCeUOO363
	 M73MtDav1M1eRx1kKtQgUEnTtkWYHKNlPl7npeSPmT317Ar46XfNdH9KWOvYDPwBHlvsX
	 UY6rV+w79H8L8SWQzX2vFQkUW/Na1hCzTy/cgXvFYPnG2K/bkf3d3z3PtRdcR/Jt1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
	b=37+BI/B0yQlODkQz6JKHY2Ch/9zZZFlmIAoDCGaR4pjmgSDFu7SFTMSArB/7h5Vxa9rv
	 zNf8reAZ675TxzoA3gSju3+oGgPc/3Rw6aPZBufHP0hZzpakWqxT1Q3nhRmjurDvw3xr8
	 hYIvoTbqMTNxUWfeRnszi6sdpe0KvTh9bBCK4+SjdmIs85g0uoKk8wFViQdsEq35JuDzo
	 9ZkLZ7soVEY43v/peRouHO11HAqm2PcC1YvwI2HquhL/QexSLwdcQY7ZnhdtUsW8tIzfr
	 q+0MJuuQL5JZtrZG+Y+VSvRxUd3x/2FM9sTxcf/jFaA6sG3ogSWnEdKquC7/JZN6t6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn2D84sT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B17F606A324
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B17F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn2D84sT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso4474315ad.2
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336013; x=1797940813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=vn2D84sTvS219XrNXUw70/jlyY1x1R3mUJE32SUBjNOjx1h291vtEaxFc0S1R/3tnZ
         Yzk3vET3wuBbXjYyXKw4TdbpraoFAfmkCb0pckW3hSWfpLOBP49F6r+VXu0trYUeAzs0
         jNNz3zdwCjhhGSzBgCLgA9QpdBbYwuUovWT4aggPg4LeWjfJW504PG7DTTTy0L+XDH6l
         uC6fe0MreCajYAV8uRmEfgArlUviREpVndAkwXNs68q1qSsW4mkXxtOg1J/cbxQV7jmC
         GSpllXdPikgIbVSdZkmmVY8pyUQzxGAFyBU1S6BQlByNWUk1A1aDHH+uRelPXiMRqrxq
         vWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336013; x=1797940813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=q0waXArYYxw3PSzxXlr+eaF1xDWoukP3OYAU196iVPjQmW5vVrWCktpmf2t3/2RfuD
         OLImNNVXwtf6PtGLeHY2b0PLCY43amZ7ar3tux72XbJgi77M7aV/s5aC1ElYMQwFSbZd
         OaG+sTo9I0ixMNXCZXnFi0WbjeUZXMtfD1GfYdZTYJuYGp3zVua9HpTpG/AeA6xgiPsN
         /F6KP/QhkH4GX4Ui302TACE2X/ai3DZDpDGJ56KlFCI++IauWcBwQb7aLSxkiIG9MBeE
         TNcc1K374UwngCM9gJJbIMJ9uf21EIz9gS/1aS0M4HAjWE5cm1mwc7RmTo80w3CezZ1G
         Zctg==
X-Forwarded-Encrypted: i=1; AL+hErF8uLgzIFmlQ+sPjTnEi3ZIGynGLxGvOAoqsHqWsK+uXxRxTLyZWQeJZyyI9wxILPyUDH51RK2V240fQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYbgBD20/LYZ1yYz/pS79O8JbvPpko8/W478SQp6CxbCGmfb7d
	snS6Xd3zbRX0WkoZ2oCN49yzh0GfdQEwnh5MZuDsNeA/5NG2izfdSpVf
X-Gm-Gg: AZFdTZdYNpzDxUJy0tjBLshqkQqQHSrPNkcPisk5hQcnGW4yFoy8NlnbdJ9mpceIZOz
	v9Cn2jviPZPUeAQj3moYTYRuopMVkuc0LKnuxAisFqJsuW5nPtxnF7bdxbwN+lBc4Kqfewdsl4S
	4TfyUInteXXmOUfKcIAUcDgQ/BO3vJS1I5XgcBA8LyZXQjBmrw3AWjdQgHWLo+Qtj25tIVBcr6s
	iyUVg66AC7elu/Xawnw6ku4dibUwzT12JTwp13PquHW75VH2EGCpEQPTgFBcOO6xDRd6m+/bor8
	5qxLsvEA9EDY7N3pfeXLzHs/kxtW1hldAPF6TH4APtwzLh42sah/BD+Qw/g80MWsbidHOAbiVrb
	+5kv8YfYmlNACfBSDcgVWZ/w5y3zGVGl7PqdWTHteJiA+sse9EKu7t00J9fHNepKVhydvpOHG1g
	WeXTd98xrJgn9yPQ9wEBOx9LubFoTAFdF+BJFdqZydi3sZIG7lhi/yp2Z4FpPFaoa/LzHIf/N9B
	IL/SJ7TXBnoFwUvMIczFkHKv5hbbE0yznMIfuUQa9IxBP0rHDl2QP3w+uVOXufMu4tCnqH/zmnS
	mUue2sdTzSd0OboI932DXd3dl5QsYZWEZfHm1IlDHzpDZA5VXFtBd4GUlHPAl452ZFZ9b5EHQUa
	olv8MPwxsQVHj5TQcg+8I6uJLTobh4JNO5/doiMLK/hKj
X-Received: by 2002:a17:903:144f:b0:2ed:34e2:a997 with SMTP id d9443c01a7336-2f4a94f26f3mr84804915ad.50.1797336013619;
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:13 -0800 (PST)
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
Subject: [PATCH v2 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Tue, 15 Dec 2026 18:59:45 +0700
Message-ID: <20261215115945.207942-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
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

