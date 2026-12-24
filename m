Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122916;
	b=Ws6dMP2cKERkXyfzTtyDHe7F5Hj7mCKBCd3Q123wLE1Ig7HhHqyqWWMPY1vF23EpCyqJ
	 FHlOgv2ynaEyx1AOarqz6RucGAToylmK3EAe85phgKLklT/FjnM75mukYN1KvPQeDIXh5
	 WklarnVNCrhgWouRQCBERZ3H3LuyGEVnFwOCYQJvEPsney/AVu8BvzKiOkP7qO4TUrMYm
	 OaThQUKo+Wms3PpM8TyELTWIi0ksDwc11dOh4TpInqoTk/W/jiwl2lh7DGRONrg+9PfVf
	 XikGgRw/3Onpx2DxCwE4O/6VlpwnXkX7ErA3fGuvC62ocmi4UrWBOdU9OTCvw74fdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
	b=3RibUpVMZgrQBMV2ohglj4hP47OEvZfg6H8B7I86e0zlS/tzR1t4w3RL3Q8aNFh7JJjM
	 PUlE6eFbh99QdNckHH3eUB1xO6wL1aQiZyisMslGp3CGCvKDT1yR85aP2LfQdbDxidKlz
	 qjozTvj2zL+VSjf7tjIMpMWlgWzJPmpFWUgkEQggcQy8ORh1/KtHTA6vhC1z1QFVWG5/x
	 zyDEG6BT189efTlzq9SMNxnUMH1CIqMAnXrsYw97nz/EcaJiSLdX3TF9opK7Wo+TX+xGK
	 pCHQxr4XGIAwSBAxzs0m7HU0xakO3G5zb6sVDBO1Gc/B984Fvzc/Fc+hHDNCultnOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C44606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso20601345e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122914; x=1798727714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=j4+tdXDfLe/kfw6umq/BBh5zQD5vlhuOmB+gI0fOM57esulvJzP8oMXor9ZR9JMmdN
         PfK4M2Gt1soPn9iwK1GN5QoLfVBqQ+afjMIHpGGYNNqzuY2XFjGvufay2cEZYRJO1w5C
         tWnxfEsu00Cj1DUHIT3GqYJSWWGE7HuH1nkYF9eehKWlJaqS7jLmdUXl+1t5E//kpg8W
         kVN1ncsj5u6V7C7XkbCLwpeeouce3l1dQdv1byOT/GhrhAbz4M1wwPp4CV1PPirYwhYv
         26BR2QeKXLgAjO4UNxQaavbAsDtyjewmJpH+TRsEcmVNcfU61uqVyae7UM3GSUxd1It7
         RcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122914; x=1798727714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=KAJuln82ayoxYqVN0+7lfv9e4v6NL5n1YA+fw8QWDRbsnPK22PXU7XITXQZRF55LCP
         KB27SBLSEKf2f7opaVISlpdX13GKBk6SP3vo92aUu2/rOX9rPi6UZu0lKtGgn0I59IM0
         kSzJb4GtWeIZ9VGungmTNY3XM3XFUt8vFhdg+XoVuSRv41esw9kudOdNKOWYipG4NBt4
         qNjNptj73rY+pXo9IG0V1nn6Qds2f4dex9wcS1OGndivDMKQ3qDSMP9RjFuEtWX8+/q8
         RKLjP/euQI2pk8MITRax8kaYOrzPFoADsv6qkYyUPtEGCc17l+3Wq3ZVvnD4PvKMY9+i
         335w==
X-Forwarded-Encrypted: i=1; AL+hErFdTL2hKRWSPTYaF82s++eJ7zd51yHsGHd8rvauuz0Cqm91uidD9HUQmrXWe83/dR2wiF69IHWcO1jCzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Sv9tKQc5AESt5l9qoA+muYAenBs1doB72Gt8w1QLZnogdhFs
	q0ctU8WhOsoPcxWsDFHhVCmzkmZJwOEq4V9HD2l1bKTq9mOl/+fCOAGhbgFaq2i0Kms=
X-Gm-Gg: AZFdTZf9wOegJhGg8GInKjpiqunjOuh1RQn4OfOHpx3nRjvH5HtFpKWE/xpUMXR8EHM
	4sEJjiwj4IPph18E3TZky8mP3ilGYk3QpzOMEdNFm/r0LCGgPXMqStVETMWxaIqjUbLIkx84lVD
	85CxQhmNoQGS67erFhto0HvDyUThB5K8JU73xEItgzC5PdnL6EkmpJHHEgnu5boHUvvwIH0Ys/D
	0i1IeVn/ERTGE4xQJcaYyRlZuIkQ7NtlIQx9FeU9Vbg1U8ka5snUiPN3baUY1GBS85QzD8xUhD9
	YNppAeOG5qT5hdlMe1z0wf+ujw2sSbjkruaecPFxhwo3DPctgLp5bxUVmGyNuFXRSO0iZuUoIXH
	knQlac6DYivYNPqSuiSn+vytuyXBQzv55N3r1AzbmWR21ZZvptr8K9kBuZZJ2paKks0Y8GLdG6V
	zfAa3ijuWo6dFR4BeL8wc1qlq47gizRc2hzKju9R9Wehz9fHj9IcIODQJ04i2mKEZHfj0EunVo/
	V+xkLDsAOYUPyICixSnNDl2veK7yyaQBfsuVGSKk2puggC4FR3gBU0o4ZJhCQgs83g2HXrEuxoi
	uN6DrMI08VF+LSyNpQLloGCPCMKi/Ni7eKhDs7gUs7efYp2qtFK1+okNj77rl1NJ97ydMuTv2xC
	TmGkaaKLbkXwSrR8F+J0pdw8q+cc=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr146974555e9.31.1798122914205;
        Thu, 24 Dec 2026 06:35:14 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:13 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single period
Date: Thu, 24 Dec 2026 16:34:43 +0200
Message-ID: <20261224143447.519469-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

In PIO mode rz_ssi_pointer_update() reports a period by comparing the
index of the current period, buffer_pos / period_size, with the index
saved at the previous report. With a single period per buffer, which
rz_ssi_pcm_hardware allows (periods_min = 1), buffer_pos always stays
below period_size, so the index is always 0 and snd_pcm_period_elapsed()
is never called. The application is never woken up and its read or
write eventually fails with -EIO.

Count the frames transferred in the current period instead, and report
a period each time a whole one has been transferred.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 8bdffb48df4d..2dde30a20b5c 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -89,7 +89,7 @@ struct rz_ssi_stream {
 	struct rz_ssi_priv *priv;
 	struct snd_pcm_substream *substream;
 	int fifo_sample_size;	/* sample capacity of SSI FIFO */
-	int period_counter;	/* for keeping track of periods transferred */
+	int period_frames;	/* current frame position in the period */
 	int buffer_pos;		/* current frame position in the buffer */
 	int running;		/* 0=stopped, 1=running */
 
@@ -202,7 +202,7 @@ static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
 			       struct snd_pcm_substream *substream)
 {
 	rz_ssi_set_substream(strm, substream);
-	strm->period_counter = 0;
+	strm->period_frames = 0;
 	strm->buffer_pos = 0;
 
 	strm->oerr_num = 0;
@@ -442,7 +442,6 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 {
 	struct snd_pcm_substream *substream = strm->substream;
 	struct snd_pcm_runtime *runtime;
-	int current_period;
 
 	if (!strm->running || !substream || !substream->runtime)
 		return;
@@ -455,10 +454,10 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 	if (strm->buffer_pos == runtime->buffer_size)
 		strm->buffer_pos = 0;
 
-	current_period = strm->buffer_pos / runtime->period_size;
-	if (strm->period_counter != current_period) {
+	strm->period_frames += frames;
+	if (strm->period_frames >= runtime->period_size) {
+		strm->period_frames %= runtime->period_size;
 		snd_pcm_period_elapsed(strm->substream);
-		strm->period_counter = current_period;
 	}
 }
 
-- 
2.43.0

