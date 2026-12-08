Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706673;
	b=dTEPcwFAfOhAv39S8V3wOsnBBL4sQGMc9JHzPgiagMPu9MxzwxY7TkJVbRE/UeEjCFRp
	 SnqVY8b1xDb3zBMVR2iV45gK5WfxzNQHAATKeVwzN1y3VLLY80zwKXF+NVVWO3lHOSyP/
	 NK6Mf8gtvkpgCwbQMJkD4SyHIex9wmz5gI5KFQ4MeihniEAlfoFIfWyXFNSE5/mps9Nab
	 TTX5OoyVRPYlObkkC4BKkgZT4w/idACKi/u/eDeVojyVC1KKgwTLmhGT/ku+lgMl+FueH
	 UbvkF+R9cuUU8+oWY65X4fB+IQ/73G5gdLtMo1pFebmfU52vz669up1FUVFbgxhmjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
	b=Iv0VSLewXpZmKPoPztgZmEfaybxS/Ked1RZgNzVJ/3ZNDXeSBdH4M0gI+JV3kJxjVcHy
	 mkPA00AeUvqpqIgyBAC4ZMv+qke8SdaFJ8LVincIws3UeIHFtkdXCvwqwXCSqB2vib9ij
	 71w8rbyQzypQs2qLQZk0oeOxbQRliIWxdbmAc8695V+134yKNswAravbQXLtLXnPyKR13
	 BsuVN3s89BxF7h4o0GJBjknQHLmeGKLxUvm3SUHFXdCZjDQzxOug/qwuEbWfOWsYmXR2x
	 PiFQnOtKuYnQXZaSYv1LvDeKSw7ZOX++oZmhW26i1VDb/3+SU7MRT9vXp3NFoPM8XuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vfp2b290;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1848606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 05:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1848606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vfp2b290
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso187741b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 21:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796706672; x=1797311472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
        b=Vfp2b290qMxinWm0cqvRkFPZ10IuheYu++A3krNGXcQD6XwZOTMydCvNeHloiemvnW
         /4msrf2NGrYFtRTvfBOJsyBq/D1HHYgSR4pkOzhkzvNsA3RjPJVr8t4/VtYDMyu3OWuh
         FClxxuBT6CO2z+LAPU5e35lCbby0dLLuyFOr38aW8sucPdkrwCVytn2oDUYMtNloeTw5
         uJKiEkV4nQRng+AjavGUsKEXk2hN9ethx08maoNU2SHn1owEG1fjB/so46Tq4+D0HeiS
         jczwDOuoEYO3zIK3NN/LBsg57sU+N4Gd38xlt7e0mHmOKl3dzNltqiz5Ur3G0r8QpvLt
         S0TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706672; x=1797311472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1x+AcLL04rTwD7IuHo7+pVaXlUSKpPWQJUDpmy8o6I=;
        b=dFGp+V/kUtU4VAbBeskUtXnPaxS0Roc+OZhWPU2P47pYVBz+jC2gQmfpyjemUBUy0a
         OJhpeY1iaqAN/usDj7rYLmRq+CUod+cX9wzZ81UGntZNFRrmR5thsvO30rwvPZefFa8T
         p0CzrjUQvSiS/l4pBlPb9H+i+AXFBOHdTSz54WfRLSJ2d448/WBGvurfkCZvsMcpSQVB
         ef/phMgfkDUHdpct2bE56i1pqezY7/C+/dcJApxepm/gU5NRB2W+c3/4VmnFZMCAf+XK
         eNl6f8P5JYYiO3VlOZX4a16BGlsZQd/hZwReMs592RuSAdE1REKcWo+Z3hv3hdOB0ayF
         wrWw==
X-Forwarded-Encrypted: i=1; AL+hErHwe3C46AJl+r5TwWeQDcaHH67ykOnbBy/1YwOPcfrUMERZ6Id6N/SyoRtGbDXXJFdaPwALhrbB7T89pg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9iq9X8dWzzAP0+6ILJhX+Q9Z67Iz2WviTNKknXSfCYzyYaGYyH
	o8IhAVgxLlbnT0qTF8l1Hrsvw7rB657/QhjPFRuJx3lyoePxTgH6RqyUuIqC
X-Gm-Gg: AZFdTZeKX62ZGbhyWGPAfBTvB+iCPGnfwXKyraLRP0TCS/lpmqzmkF8pCjpl/ath3sq
	oGy1ZdbTONeiDMy7EHzXQQ5ypPGBE7BEgdMnra1MVlQOeZxG2jLJQ8JY7aKIUjDoKM2aTp434Gu
	13rysYwQMjGUWIabUVrsUMvVBx4SvNGGg/RcotTyhK+6FiXBnA3ISqbLgsiX4EE10CVPEwN8OSH
	ZmlSaWMeBu6OVHAlFs7EODeYeC4QQpGnH14FunD5+f347nohllr0WRODqvNuGiCO1iiJdpoC52U
	3EEUYTEgnecOvEkh2cwpkx+aJzKl7CEjRB0xGWuozHZD4qW1m/3EfdJOxb9w+gHg7P+OX+AeQd0
	U1mzwOn5Szcn9UkkxWZB/CfxjV8g42POMxR/sLLYcC1n7JQVRqMbpkALcUndQk9ncwgGgyGvMZE
	OJpz9DQDb3CgkOZXlcCiyeyZlAMplcg4KOOcNunNXSPdwLjhw3kfW7cydKURFsTghSlIUuEna8z
	edKcyAhGyQlfoDogYZxfkGScTam3dmcFRep5R68vr7UVUx5Q+6x6BgM7HUZlQAo6B1CLZsURgCH
	TfzC1lBZdnc+ieYmdf2WHMpoQOIa/RrtLGCet2/ZWZFTjVgjv5bqsZZuAKCNNhE3SAgB
X-Received: by 2002:a05:6a00:428a:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8de2cd40f3bmr12622394b3a.12.1796706672144;
        Mon, 07 Dec 2026 21:11:12 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2612051b3a.32.2026.12.07.21.11.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 21:11:11 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	Xuanzhe Yu <xuanzheyu6@gmail.com>,
	Yige Jiang <yigejiang86@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: SDCA: keep runtime PM balanced in fdl_owner_handler()
Date: Tue,  8 Dec 2026 13:11:05 +0800
Message-ID: <20261208051105.18560-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

fdl_owner_handler() takes a runtime PM reference only when no system PM
transition is in progress, so that file download can also run from the
system resume path. It evaluates no_pm_in_progress() once before
pm_runtime_get_sync() and again before pm_runtime_put(), with
sdca_fdl_process(), which can block for a long time, in between. If a
system suspend starts, or a system resume completes, while
sdca_fdl_process() is running, the two checks disagree: the reference is
either leaked, or dropped without having been taken, releasing a
reference the handler does not own.

Evaluate the condition once and use the result for both the get and the
put.

This was found by an LLM-assisted static analysis tool under
development. The race was not reproduced, as no SDCA hardware was
available; the change was only compile-tested.

Fixes: ffd7e8a10111 ("ASoC: SDCA: Device boot into the system suspend process")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 sound/soc/sdca/sdca_interrupts.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/sdca/sdca_interrupts.c b/sound/soc/sdca/sdca_interrupts.c
index 2c3f16093969..698538ee0de9 100644
--- a/sound/soc/sdca/sdca_interrupts.c
+++ b/sound/soc/sdca/sdca_interrupts.c
@@ -223,13 +223,17 @@ static irqreturn_t fdl_owner_handler(int irq, void *data)
 	struct sdca_interrupt *interrupt = data;
 	struct device *dev = interrupt->dev;
 	irqreturn_t irqret = IRQ_NONE;
+	bool pm_get;
 	int ret;
 
 	/*
 	 * FDL has to run from the system resume handler, at which point
-	 * we can't wait for the pm runtime.
+	 * we can't wait for the pm runtime. Decide once, so that the put
+	 * below matches the get even if a system PM transition starts or
+	 * ends while the download is running.
 	 */
-	if (no_pm_in_progress(dev)) {
+	pm_get = no_pm_in_progress(dev);
+	if (pm_get) {
 		ret = pm_runtime_get_sync(dev);
 		if (ret < 0) {
 			dev_err(dev, "failed to resume for fdl: %d\n", ret);
@@ -243,7 +247,7 @@ static irqreturn_t fdl_owner_handler(int irq, void *data)
 
 	irqret = IRQ_HANDLED;
 error:
-	if (no_pm_in_progress(dev))
+	if (pm_get)
 		pm_runtime_put(dev);
 	return irqret;
 }

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

