Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153158;
	b=Q0fLjZvtdL5tNizdSbpy6dZFZDLYziw0i04klujf4FVl3BkF2pRiPRUgRUECRu09mHom
	 tyGiMuGaTHTYci15KTBLR1COuxxTw57pAVH6TwBC/6M9A97W7DBdC3yoQKwwAc95ZH66N
	 OgfAarCtFJXTHHEhrpBg5t/dJrTJSS5iUpkulpdc35rRQYPZ8RmvX4ywsHXMdWWIiJfYv
	 VY1qTAhPP//iQZknpFV33txmI15IF69dNg7Z8esZEBNm6e5gI+D64N4bRSWLYcUWRAYLP
	 cPmf0t5xOCdfBfTrk8+DcDMcFQ7/ZpRX+0WiRZ2bVsHdXz0PmG/vSvbEG+4qXG69rnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5CiKWgxOd48oJwizCyzrLYnYbaYIS/AAzoQhFeFB1Gc=;
	b=kz2tpE3T7HTsmLmFqVQ+SNzW2b4P40XPqmpTy2R/5sUXP7dCx1ozdTQLkl1BcxrMoilp
	 ZQ9sajkVeJ/3WN+e3JMkahu6MqhRMr6cYolxr/ffWhWRIAWgrC23FYBgFrThnLfncbt8f
	 KjAd4T98BvuSYPLpGC2sDuHVCr6NWob2cv6cNZ5K9CPTooeIWCHJiNa5etwMrVGED+vCh
	 +1F+tqsw76SlnUmW5I6DtOsh9IIr9LJN5lRnqmFXbY8M2Q6CFOueP+yXzHPdtF6KDNjhW
	 qWb/AXNONq7cTr0nnijnuKvjCklxzUOxW326OPERElm0K9Kf/JaIS1TzAzDLNGnV9xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkBSZlZQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B6606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkBSZlZQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153158;
	b=j2jIpSnsGlyZSGOe4LqADwO8De8y6dhkZsghj5GkmCkkABhTd/OKsrzpwH47jL8P2QQk
	 VEbhRe5s93EE12QqUhYVE1zEU4VwDQQCH7wbp/tJj+M7nwJ8QPHxwM+Cku/ubsvuC6sIA
	 DxVm5o4PIPHy6IlUglPlZStGSwy8ruifDGjpDmVSzs0B/lcQCqBCMAUsGIFGvyulA5WvW
	 dHMf/BY89lWjs2pqo3uxOOlJcUnYWi4CmhtyDCwlK/Ze4Msr3DtLSq/oH7znTxNPjrC0Z
	 bdK68IvgJJJfV2NsQiGe8sKYjCKiILqCZVXY4NwlQyDuKZj5HlgXJ9jgxV9EAgYozJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153158;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5CiKWgxOd48oJwizCyzrLYnYbaYIS/AAzoQhFeFB1Gc=;
	b=ef1M5iQfLl41GKATRQaF18O8J0pMYsW6WS93c60lsytXcMvEQCeGcZWUOdSnvFoh8TYy
	 JGD3kDpk/FVzRjrAZ182rH+KXXiEH8GTNYXLjSv898HZhavBfJ0j7XCTffnsTBZeKGgqt
	 9xIB+5rK/lQuA146hNu5QiF0335FgBHXGDlVnpqMD85jd2hZInTFZQQQMfRw4gI0cF+Ow
	 ee7Lm/OxCAxDoshix0vokWIbYVGdO6NgRUhW10/WabBt7jsXTmPzPDljSdQpHaEdTyz1w
	 /yjIBcud+L73JVCjd8aAvRKyjkWNKRNOyAiv1MJLTAiqlMWc186XlwbSLSJXmoo2jXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1ADA1F00897;
	Tue,  1 Dec 2026 19:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153158;
	bh=5CiKWgxOd48oJwizCyzrLYnYbaYIS/AAzoQhFeFB1Gc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LkBSZlZQwQjDgQfpHrcj9IKN8CK3CzoXuKSBwb4tZgtgIX94ZKN9NYDKS0kRq0+VK
	 lI8xLHHDHVfPBKScYjHJeeyLYBIgC7mHEg8jG3vKMzZ7oFTkF5kJEDhchMzeC6o8jL
	 7QaVTFAKjKDZEaIAegCEksTLVfUTtblLcg4KGDIc6W+s/Y1CnvS0cZpoRjyq57/LBl
	 8/xU7q0YUdFRi1soUUHa4oMeV8VkUDX3vAcHIiDOHJFPF442+D41+Md+6XAEmBcSgk
	 W7d+nXVkrZ5++LOA1PmeH1aRJBxXWMdBbIbHMAtJDdAbmYyTsNdRYQZIays/iaCPjW
	 TvQueCF4oYQ7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62D5A4F019;
	Tue,  1 Dec 2026 19:25:54 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:25:49 +0400
Subject: [PATCH 1/2] ASoC: pcm512x: Keep the no-PLL constraint in the
 private data
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-asoc-v1-1-bd21e3a7a9ae@mbzuai.ac.ae>
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
To: Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Peter Rosin <peda@lysator.liu.se>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Shenghao Ding <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153153; l=2188;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=cmRGOd+eoqB/xv7pTsLndOPf2h8QI969yHrienUcmRg=;
 b=ksInYgQz/bm4ZxQJA87s/EJEeXxZbFVGdknfLulJn6ZBUCaBHTWz6x4UsF0wm8hjxeEKog+Ex
 SvnT7SxeM1HCHmNFAbpYf6In9paYUpk/Jn5wlx6LT3fIaSGnPh7M3+Y
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pcm512x_dai_startup_master() allocates the ratnums constraint and its
snd_ratnum with devm every time a stream is opened while the codec is
the clock provider without the PLL. Nothing frees them, so each open
adds two allocations that stay until the codec is unbound.

Embed both in struct pcm512x_priv and fill them in on startup as
before.

Fixes: 8124930713f2 ("ASoC: pcm512x: Support mastering BCLK/LRCLK without using the PLL")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/pcm512x.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/pcm512x.c b/sound/soc/codecs/pcm512x.c
index f6f07de133c4..dd5ba46634b1 100644
--- a/sound/soc/codecs/pcm512x.c
+++ b/sound/soc/codecs/pcm512x.c
@@ -51,6 +51,8 @@ struct pcm512x_priv {
 	struct mutex mutex;
 	unsigned int bclk_ratio;
 	int force_pll_on;
+	struct snd_ratnum rats_no_pll;
+	struct snd_pcm_hw_constraint_ratnums constraints_no_pll;
 };
 
 /*
@@ -586,8 +588,9 @@ static int pcm512x_dai_startup_master(struct snd_pcm_substream *substream,
 	struct snd_soc_component *component = dai->component;
 	struct pcm512x_priv *pcm512x = snd_soc_component_get_drvdata(component);
 	struct device *dev = dai->dev;
-	struct snd_pcm_hw_constraint_ratnums *constraints_no_pll;
-	struct snd_ratnum *rats_no_pll;
+	struct snd_pcm_hw_constraint_ratnums *constraints_no_pll =
+		&pcm512x->constraints_no_pll;
+	struct snd_ratnum *rats_no_pll = &pcm512x->rats_no_pll;
 
 	if (IS_ERR(pcm512x->sclk)) {
 		dev_err(dev, "Need SCLK for master mode: %ld\n",
@@ -603,13 +606,7 @@ static int pcm512x_dai_startup_master(struct snd_pcm_substream *substream,
 					   SNDRV_PCM_HW_PARAM_FRAME_BITS,
 					   SNDRV_PCM_HW_PARAM_CHANNELS, -1);
 
-	constraints_no_pll = devm_kzalloc_obj(dev, *constraints_no_pll);
-	if (!constraints_no_pll)
-		return -ENOMEM;
 	constraints_no_pll->nrats = 1;
-	rats_no_pll = devm_kzalloc_obj(dev, *rats_no_pll);
-	if (!rats_no_pll)
-		return -ENOMEM;
 	constraints_no_pll->rats = rats_no_pll;
 	rats_no_pll->num = clk_get_rate(pcm512x->sclk) / 64;
 	rats_no_pll->den_min = 1;

-- 
Git-157)


