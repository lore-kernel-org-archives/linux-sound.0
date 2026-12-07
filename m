Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643730;
	b=PKr5R1ePGXbeEanHiW1kQBGtabWueTZp2y0Q28kEVNyrwcnaVwUbL7nJRMx9hzALztgB
	 xydXK3zNc31T+yaNze1K49SG9OoS6NuoFtP37xZEsh90W6vXIgM9AS8m6rKy8A9bBR+mw
	 7qfXIoAneY56VVGK/DmjgDJL6FCyhcjDYkqy0oM+d6UCOuGZQ3iaQeD5w8rNPre/h635i
	 NsWavc7hiKtLT5JXUVVqv0fiXsZr7C5mj1E9iy0oi4NpJUALwItVzYZ0nASSFZhszYPwu
	 X9moJN1BSnc2oWKeMU7MSz7gb34joQ0jKROr8l0zY2jscXU5S91hTN1xNuPOWEvo9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
	b=5C9HgNquzSBlr/pCyJ8YM11ymNZpc6U75NtoLNeO1zs4UuyUqnTihGnCY5bkQHup+rcm
	 zKuZl1vANd4v/UjyokOCwkpopL9PlgXnBekz+entXqe9E1RS+sCPoTUqvmOzrlP2nZ501
	 iJxplL2OaJBe7LsohuFOAEp/qhNlVu5Qo+RozTd0q6NgMCud/QykbcxQzmmG0vO3mVWCk
	 vHfhijlI6Bn3CtspNRH7hSQx16KZXtDB+bjKqWAeLfJC5CGziONa8nnXV3nY0ZVlzCDiY
	 1sQPXaNF/wgQK1w6wosaFJbakzJDW8K9xBcXe0rZZcTkGIo9d+vC6w3C1KzYCwY3c2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWwwN9zL;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B42F606A32D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B42F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWwwN9zL
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0634667aaso23253385ad.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643729; x=1797248529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
        b=fWwwN9zLXkJk3jHOabGXXJF2YGxW1jgNMfCH54zWf0bBsOjLAKjxgPWk+WNnCB7Bt9
         pTiEDg2K8I4gxbzw1K0BCxqqD4h1G7bK94wcBB3pB9uaUCBAAUPpAld3fv48dnfgzgaI
         TILIjvbsVnUsZ7BcjXhqXKQD82kg/CDb7z/c8j/clyQVzxGriJtKLggCBTEEFOxbcBta
         Rc0zxdIz3FYnhzn57pciHBfxiyJ7y8aOBFrzNHOAw8T0UAVem2Wzt1GiZViObjSNYh9K
         wHIc2150q1WsAVAzn+Hrq6HtxCz8ebJfLD5MgWXixljJ/nRitxkx49h4DvEFG2bXGcKt
         4+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643729; x=1797248529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
        b=AnPBQiqpeECT0TbE0UOXMmHOk+TXVQ1w2vj24Stle4ctYxfKrDdA0fco9Ubx94Z6+T
         e1GugxWB8PEqCHK4FObhzliX5GKyklwv73vMuP3Zq8vBP5BxTRFg2sz5PxuQ0QoBBtYG
         YDPvyJklt+EiMN7kfXKEDkN052CGbCm0F7H/muUik2Nk8PO0v/neWJzjTidRdMIIGzH/
         XTp73ff9GEym+49XnD9BWid018upsr/fclU/C/XFT7hpmucobB4ua5FgszEu2W70ze7R
         7x3rXPHcsGv9Br8houX7HIQKFk4VYtH8XlDPrb7k8NU2rwvMDpSRWbb1pFqQuqVCkEef
         cLLw==
X-Forwarded-Encrypted: i=1; AL+hErEzZmT5YfujAFQEmygYCPSKKie2NseyjXDo0r6F621qGPdZtnww4OcIFmLiKWEGfC4u1w8CdWtxBHsr9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uElio54OGXNZzyPUcavKunhP1wVB2TczhNE1vH4lwfNscdWZZtL
	mvKE7O3jzwHF2ZwLkuzu8NifpSXbfZ/McM4cEXZy6ZlIVdhpQbHoz0np
X-Gm-Gg: AZFdTZdB+P1p21NgZ3hJUqP9jucLfY63NryM62s8xGbHCKGc3SC7YvpJmvbd1Fdzvay
	RpEiyoAfeLPzP3tkpzmTNTbE9Wnt/8/pbLReM0JApYnj2DmPfDtyDWARlkUxDFnYkORXpvfwBG9
	UyrkRotpIl55T6Amprj/0q15Sve+/DBVm/wD2weNwEh9rTCmhg0HGJpx4+GcBuLKCLNzcHoX0AF
	gR4wL8/rEGM7/0h4VDA0ccsnWLNkFp+o4yDuAgsM/ndpbBPKQeQSNjquEwV0NBL37csh8l5NXTz
	MF6MQTOKvELGUpnBEzwTp66aTsSV5meo8nHL1JsDEC0VJw4svolOP41+RDUHphPggcAhypNwyBM
	WrO+NNMf+EQZDdF9Ah+uGT0uvSaEJnjq4EfUGhfIUCThw64cn4TuxD/VXWqQJmvHgM7HT9fZpZg
	zHpmYl7vOcsgXl6Z3bjiIUnu2sbBT/IxHypeaHyKxZlHQMKYSu6XrLaPsTa9e+Yjq7FHj98ZlLy
	DAw8XqomP+sXnfMcRaz2wIq3hhhsqYB8D1T3HhlaRzRrUTPKxXVfK/nsqypWHhazRRu0yV4sF/L
	kgV1vGeCuspSKnBlmulxXKUbcYbiIL5kdPedUz8ZJ8GFlrJlLz8qKoxK7E/uBumRHy+XvCX58f9
	2yQoe+z/Ql2GwExrtWx+gG+qkKFiKXnGHkYHeLpzxysUR7w==
X-Received: by 2002:a17:902:f60c:b0:2f0:94be:2224 with SMTP id d9443c01a7336-2f19717f66bmr94065115ad.26.1796643729286;
        Mon, 07 Dec 2026 03:42:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:09 -0800 (PST)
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
Subject: [PATCH 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Mon,  7 Dec 2026 18:41:38 +0700
Message-ID: <20261207114143.491580-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

Fixes: b5cf28f7a890 ("ASoC: fsl_micfil: Don't use devm_regmap_init_mmio_clk")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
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

