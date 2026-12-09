Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823550;
	b=UG+gET7Q860OpCYz+zDW0xQZ/HjoK3I7uKNx4VE9/WLO43dQ6Fi/6bBuIwGlmTrXhwam
	 fZBDzABEIjqnpGY9FmJ/aTm/ExybxsAfj2H3kzkJhKYILYgfLONpoxLenlvmj7T66724w
	 N4GWYxe49AfcRBrUYOYjn+clFGO4apRynucJA0F+uyytyHEHlj8q/6KHnMuFd2T/Q+Ek5
	 LFLrXVVDXxOMlSiRgNQGuBzDGOof5/h1ybpNWMG+NfRm9KX+7WHpP+r6Y+r87cByKJe8C
	 0okbSUDmTt9v0E/RHqG3HBHCZkfQ/35PY6vqEh/SHrB39T7R1lfu2bxjVLAo4+JkDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	b=Ko0vyonIS60F7p1DhttYI5lDrFKYPH+qQgTgUEtX5NNwUrA6G1PVHgAf5DqcCmhU2i8k
	 e0Hiprvsr9PpQ7XO9zBiTUKqRGXMLUrvR5X0kA1dLx+EBM+RC25dM8B2+fTyZ1sdo8Qw9
	 /fpDTLi6DdQUwsonuW0Njlbb3X6Nht5gWeMM/nt8rkSYdL3S4RUY8THVJDphuTRclXrkt
	 lbsV0FtwUL5as8aqc4HTHJxOm7toLCXuQsGFy9yJmzJT66aV0/qmfkEbnHcwiXql8xYbI
	 ZRutzD9CeEj4elFGKgwMcx/bm2xpKId9FIdpWm2W38pQ1unYhS9TFsBQwjD73ETtRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eopfz3Jt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E319E606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E319E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eopfz3Jt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so1881346eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823549; x=1797428349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=eopfz3JtMNmFfkP9od2xCZffKmWKYIbyecTaKC3vaDvGMb1CosuK7EGzk1EWDnf3Uu
         xQ58yi6Bbd9MjJgwF6wa4o/aBoSNI44dikYZB7Q2gH/XTbjxsmWviM9KeCu7y6/7hcYx
         irHSVzdWyNiNBmOcmenzoL4El9YIXl+r79E2z2puMLBvz7j8/UNGYD+W4xAFImyZ4mKX
         rO/wvJGmPPpdHe7+1uSJJG5zEne+cQ4GMaEpcfFPdfGyD+GtorwiDxd/EZyCDuyoUmnX
         DiTNeCYKK5E02fzHbdZGfoh3KUDWprvnF0DLAZBXIgpPLdxoveao/qvlDL3JNFtoMkor
         TGDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823549; x=1797428349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=zdOaM367t18U5FpJhjMes49w09AkefmY/ufSgVe95lkpSzHiabIl3vIGkjsihnSxhb
         qOS3PAbyGY93bsvEZBANdu5dzxxpmJvuhwaZhET+Y9kGdV6uDsHmhasfVaw1Ri/a27FU
         T0EHCN+fHPCZ9cX2eaBc4wF+bJ3aa336SfH3zkIwrYHGGGx9qkeJSIgDEKUdxrcq7Xp4
         CWCm9uYoUG2usuaFIzN4QWl+ouxMnXJGXBwd6KpRpRlwuVYnnJQKY/upAaPu+y4yRtA6
         vNyKOiKFgt1PAke7IS8FJgCKKwBSxnTZxX0r4ZwIAdAsqG+tLP6oy2OCGQlTaOiOBYMn
         na6A==
X-Forwarded-Encrypted: i=1; AL+hErEgN+cJcp4giauiXaf1lhVybkXvrw+5RezHboPo0KDpKiFhcVnRK4epWPAVXosqZX/BcDkRgsUTXGbJig==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYHYVB8EifDvIcLcGTQzp4k/b2YgcjJybhY/T5ywsoey1qllD1
	7hnzeKHLk2OKQhECEIRxWJsKZC+6UwR+0AlbtnWcZg6CUOszaJpv02K1
X-Gm-Gg: AZFdTZcCaxjyigYDO+zOvUXbh3Er764OCx+vNkBpSOAJYEyjEYhEO7U2WeZtydYF9co
	vncjN11sS9rCkaGP5d6qrsTzguKgYL+/+gsW0g4dOb/KjRuoUmZ4I1ayZv0/3+XdjKTRvXflfw8
	LQW/y6QCTcCG/1cFxxnxK2dp+X3bAp0DnMjIKPwOBHFJ0soTyraKIyCvMipvl5HJsdZ7AkBGN4J
	yktRWdB81SQxh1veHpto3w5uj670WpPs9e61O3/pGu/OeOF2IZTebgj30pANa4KmkPNhb9BBo6a
	hO3uZ/+7m3mJHimrQuedzT0K4/FuQAuEvgsOfQPvrivGSojykweLJ05m7139qFyFTEnge4LYj7U
	4UPj6abcePPCe+ncHzNHviFbqdkRLXbIoNeipRZZGOv10gOjF40LmtAKLs/WC0wfKGjcGtRJ1z/
	HdQF45SfDHf9NwfgO/TdeSXb3el6ssEUmHkQOT8bLqYGWNpobYvjO1I5SHinPzrZaEsAySgo4O6
	aYa/LmReCzl/rdcsxENiTD0RW0ZNeoUaMKJLowYPAtPnA1JUeDwPBaTkFHl/ECy3a5FN61opQ2A
	fxo28etCJdvYWx0QYuklYh0VYJ15BRGCys54rFqKTKE4WfRL4Mx+gNPJN4jrQ3Er6ABePd49J33
	ifvTKqKN9f1imXCWs368ovmRBk6SPBpUabyBZ//bqYB5a+KrRLZJyiAcTxuz+WMY6YgQRwRbjuQ
	Ux
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr2726722eec.14.1796823548740;
        Wed, 09 Dec 2026 05:39:08 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:08 -0800 (PST)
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
Subject: [PATCH v3 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Wed,  9 Dec 2026 20:38:46 +0700
Message-Id: <20261209133851.1244-2-phucduc.bui@gmail.com>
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

