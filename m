Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122918;
	b=rHTKdqvg3lAHqf5Z+uLPgDWehPYECoZrjPaDl1k3D6GPAHKF160Jd5gGszswNgrNTA+6
	 mSCqVmKMvVDpGKaYHa32HDjMWu4vuNKbIHHpf2aHIaXC+lnN4cY/jZ421LxSr738Mu4nN
	 oshZ7MuYQqYTNAaEQULCRunKgVLvWvaD/JBboovOijyFjcHDtlChI19X4iEBFiQnrfdko
	 xNb/KrIJUFER1uYsH3Aw2y3DvsVKf9LEikuobF6Yhyq3+y/IkStwJcBDPGoLZBMpEaSmd
	 JgOMDmPNLD67jB3QHKyt9J1+8rH34OEjiQ0FOdNKTRlLkDpVGLEm4ftMRF1l5+Xw8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
	b=oqIsHK/zzXPslBnLHyTpsNQyvCZQD/mtEMegTemOThTPMl3W+fRs1GcLAucbNl1OotmN
	 dmrCYGw3L5e+8XsRRm2eNu8bUgjdwDkEzbNuDBJ3GRUlks4fjMV+Qus77Ejl5ncHG49yt
	 njYerYmGqoaO18+jT12Gll1aeEEaQ+zaDIbqPRut0vCDoK/lig4TOk2o+6hO6vzGFwai6
	 EgOdAtRPPfEHImxh5UEy5ZsFZW5TdM1q8oBZ/LTOoLPLGIuH1+whd8Enttp5EXmHP6t9d
	 fQtMU2ZaeHy9nTBkGcb8qM7ojMYze9U8PC+T3fK+s6l47giyq85CPgQYNwCREYKM0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b="U/c/FdER";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E15606A320
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=U/c/FdER
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1696045f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122916; x=1798727716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
        b=U/c/FdER893rMw+s1pDXMcpm1Pv+3vQgYGJJBWybISyh8cBUH2JfqTh2bYK2kmST46
         sT71BodohTKFElZQLnCxsHjHynoxA2egTkAUnBAM1mxANC5z+YDZ1eLB/VflK4ROLHLB
         OOMc9c/RGd3Rve1F2dM00K8SsFvzSsC8zlPkwtCT4tuAUddmQkhNjyfzQN5YzZZ5FZ1k
         bA1ijmv1u4NhMH3LnfLB9kDGBoOfJQ8QWr177RoOggpGKHcu/ukcxhK0oanOboGXRAik
         SnJZhUPLhUcFRCH7D4XGn0rEzVP7zN9yXDPTC/PRhs6ceSwnW7kdDPFIkE2UxPtnJYEm
         lsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122916; x=1798727716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HoUn+tj+FRZBreE1kMabpyD96E+TaTAY9S7qKEFblHs=;
        b=KNd1W1v6IjSENUqMf2QEe6sWbKLoZ0gkf+W+PPwX7xFsQtqvA2vWboU/Pe2lrElXxU
         yiZPf4aMKuWYHmBuHNL2dRKuiU55qM0pYso6pxR3mUmNpff55yC+WcnAlH19dD83oVrf
         fE85DKSkoVjFu+SZ5NIGcGOqskFWh1JKZfoEx+cs9QxCHmfUmwJc5x5h//6NzD+e7vop
         DQivDYfWlZu1+2Nzbw13sXR1u6A3TY0mUFGKnxuvsJDCilC2NOkHcRDGdhumkuhlMwpL
         TpkLbcAdSOSif6AVtrIkk/p862Fz3pyb7wk39xoS7EwCkJ1Qddn5sB80d7he8tbXN3E5
         UyTQ==
X-Forwarded-Encrypted: i=1; AL+hErH733T3X+KK2E8cQTpN4Lac2qzqy4ZgwUnQGHtGib93lU80NrcuPVrjbtkJGGBRQ+ICaNnly/Cjcamfrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgj0fXkKYpUCNDlKb4iWAmbiKpxLIEKOzZr2KMIgjgGiiIYc7e
	kwIDqX6iWUuJjzhrIPD9CFuMrBdqfP46x7i32TDJ4KxsQZMPAvNnMLKrpsAARWcfaXo=
X-Gm-Gg: AZFdTZdyO7zZYJacckxMEhWW96BLUlCCT/Sk6qtIH/cO95RnenD8qWeBkUSIy0MR/B2
	3LXLsOGkBQ9m4THI/j3TEYKH8I7Qq2apTbHY+3CI6+EHhNayQl3qUS/8uh0l7f21EPMRaoZVk/O
	lCK5Ad5SZnckQmWhcguRjh1Je3HE2eJty+I+GUuB6Kmr92/bSNa8ae8kVnnu3dxeE57FSxUL5yY
	S7WONmFX3lseLcP0HqNhBgQClQzWOgY/lIRC80Gcwn4PrD1mghjmN/B1yWG0mO+QuMymZGrBJrb
	1WAbcWlC3QYvq/BTl0oAH7nW8R3wF50liYbWAs1LTlMKpBfwITt80T8Nbmkgbssius0hilwRh/X
	QmPEMRd08HM69k/70Z7xSfeoMqbPOAyJVw6IayppRbtZQwaNDgzk6mAAiA89zxvL4w/4e3MNVNV
	fNprd4W/GD9PaXdAKlJAGhF8lEjdgiEcNrEKmoAyKVcvwKIQgF+P5UBPOJmUCTEJe/HIDfwfYrS
	7V9vZ0iQKP3rZHsqzKKRW1cDbQIUsahXM5aTCt2JgeXJBifnMcV6cXvlm6ko89NijIgKvICv7aX
	8iQtBEh20IUKVaa6iDdJxyfU5SxJHhZGbs/JWi3F4Ddk0yaeZAYCWLUxqbUt8bkLSrDNt+CWbSJ
	zOxXs5tQ7OXB1aEOB33AuYwa5gd4=
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr15874646f8f.26.1798122915933;
        Thu, 24 Dec 2026 06:35:15 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:15 -0800 (PST)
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
Subject: [PATCH 3/6] ASoC: renesas: rz-ssi: Set substream in startup/shutdown and sync IRQs
Date: Thu, 24 Dec 2026 16:34:44 +0200
Message-ID: <20261224143447.519469-4-claudiu.beznea@kernel.org>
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

The stream's substream pointer is currently set in rz_ssi_stream_init() and
cleared in rz_ssi_stream_quit(), i.e. on every trigger START/STOP. Clearing
it on STOP while an SSI interrupt may still be in flight can lead to the
IRQ handler dereferencing a NULL or stale substream.

The substream is valid for the whole startup()..shutdown() lifetime,
so set it in rz_ssi_startup() and clear it in rz_ssi_shutdown()
instead. Before clearing it, synchronize all SSI interrupts (though
rz_ssi_sync_stop()) so that no handler can still be using the substream
resources.

Until now, a non-NULL substream told the IRQ handler that the stream had
been started and not yet stopped through trigger. As the substream is now
set for the whole startup()..shutdown() lifetime, it no longer carries this
information. Use rz_ssi_is_stream_running() instead.

Since rz_ssi_stop(), called from the IRQ handler's error path, clears the
running state, take a snapshot of the running streams on entry and use it
for the rest of the handler. This also avoids testing state that can
change under the handler if a trigger runs on another CPU.

As a side effect, a stream that is paused is no longer restarted by the
error recovery path.

With this, remove rz_ssi_set_substream() and the spinlock since they are no
longer needed.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 99 +++++++++++++++++++++-----------------
 1 file changed, 55 insertions(+), 44 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 2dde30a20b5c..a6b7c20f0c51 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -111,8 +111,6 @@ struct rz_ssi_priv {
 	int irq_rx;
 	int irq_rt;
 
-	spinlock_t lock;
-
 	/*
 	 * The SSI supports full-duplex transmission and reception.
 	 * However, if an error occurs, channel reset (both transmission
@@ -175,33 +173,14 @@ static inline bool rz_ssi_is_dma_enabled(struct rz_ssi_priv *ssi)
 	return !ssi->playback.transfer && !ssi->capture.transfer;
 }
 
-static void rz_ssi_set_substream(struct rz_ssi_stream *strm,
-				 struct snd_pcm_substream *substream)
-{
-	struct rz_ssi_priv *ssi = strm->priv;
-
-	guard(spinlock_irqsave)(&ssi->lock);
-
-	strm->substream = substream;
-}
-
-static bool rz_ssi_stream_is_valid(struct rz_ssi_priv *ssi,
-				   struct rz_ssi_stream *strm)
-{
-	guard(spinlock_irqsave)(&ssi->lock);
-
-	return strm->substream && strm->substream->runtime;
-}
-
 static inline bool rz_ssi_is_stream_running(struct rz_ssi_stream *strm)
 {
-	return strm->substream && strm->running;
+	return strm && strm->substream && strm->running;
 }
 
 static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
 			       struct snd_pcm_substream *substream)
 {
-	rz_ssi_set_substream(strm, substream);
 	strm->period_frames = 0;
 	strm->buffer_pos = 0;
 
@@ -218,8 +197,6 @@ static void rz_ssi_stream_quit(struct rz_ssi_priv *ssi,
 {
 	struct device *dev = ssi->dev;
 
-	rz_ssi_set_substream(strm, NULL);
-
 	if (strm->oerr_num > 0)
 		dev_info(dev, "overrun = %d\n", strm->oerr_num);
 
@@ -470,9 +447,6 @@ static int rz_ssi_pio_recv(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	int samples;
 	int i;
 
-	if (!rz_ssi_stream_is_valid(ssi, strm))
-		return -EINVAL;
-
 	runtime = substream->runtime;
 
 	do {
@@ -534,9 +508,6 @@ static int rz_ssi_pio_send(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	int i;
 	u32 ssifsr;
 
-	if (!rz_ssi_stream_is_valid(ssi, strm))
-		return -EINVAL;
-
 	/* frames left in this period */
 	frames_left = runtime->period_size - (strm->buffer_pos %
 					      runtime->period_size);
@@ -592,9 +563,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 	struct rz_ssi_priv *ssi = data;
 	u32 ssisr = rz_ssi_reg_readl(ssi, SSISR);
 
-	if (ssi->playback.substream)
+	if (rz_ssi_is_stream_running(&ssi->playback))
 		strm_playback = &ssi->playback;
-	if (ssi->capture.substream)
+	if (rz_ssi_is_stream_running(&ssi->capture))
 		strm_capture = &ssi->capture;
 
 	if (!strm_playback && !strm_capture)
@@ -604,7 +575,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		bool is_stopped = !!(ssisr & (SSISR_RUIRQ | SSISR_ROIRQ |
 					      SSISR_TUIRQ | SSISR_TOIRQ));
 
-		if (ssi->capture.substream && is_stopped) {
+		if (strm_capture && is_stopped) {
 			if (ssisr & SSISR_RUIRQ)
 				strm_capture->uerr_num++;
 			if (ssisr & SSISR_ROIRQ)
@@ -613,7 +584,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			rz_ssi_stop(ssi, strm_capture);
 		}
 
-		if (ssi->playback.substream && is_stopped) {
+		if (strm_playback && is_stopped) {
 			if (ssisr & SSISR_TUIRQ)
 				strm_playback->uerr_num++;
 			if (ssisr & SSISR_TOIRQ)
@@ -625,10 +596,10 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		if (!rz_ssi_is_stream_running(&ssi->playback) &&
 		    !rz_ssi_is_stream_running(&ssi->capture) &&
 		    rz_ssi_is_dma_enabled(ssi) && is_stopped) {
-			if (ssi->playback.substream &&
+			if (strm_playback &&
 			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK])
 				dmaengine_pause(ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK]);
-			if (ssi->capture.substream &&
+			if (strm_capture &&
 			    ssi->dmas[SNDRV_PCM_STREAM_CAPTURE] &&
 			    /* Avoid calling pause twice in case of half duplex. */
 			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK] !=
@@ -641,7 +612,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 				     SSISR_ROIRQ | SSISR_RUIRQ, 0);
 
 		/* Add/remove more data */
-		if (ssi->capture.substream && is_stopped) {
+		if (strm_capture && is_stopped) {
 			if (rz_ssi_is_dma_enabled(ssi)) {
 				if (ssi->dmas[SNDRV_PCM_STREAM_CAPTURE])
 					dmaengine_resume(ssi->dmas[SNDRV_PCM_STREAM_CAPTURE]);
@@ -650,7 +621,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			}
 		}
 
-		if (ssi->playback.substream && is_stopped) {
+		if (strm_playback && is_stopped) {
 			if (rz_ssi_is_dma_enabled(ssi)) {
 				if (ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK])
 					dmaengine_resume(ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK]);
@@ -660,9 +631,9 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		}
 
 		/* Resume */
-		if (ssi->playback.substream && is_stopped)
+		if (strm_playback && is_stopped)
 			rz_ssi_start(ssi, &ssi->playback);
-		if (ssi->capture.substream && is_stopped)
+		if (strm_capture && is_stopped)
 			rz_ssi_start(ssi, &ssi->capture);
 	}
 
@@ -671,17 +642,17 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		return IRQ_HANDLED;
 
 	/* tx data empty */
-	if (irq == ssi->irq_tx && rz_ssi_is_stream_running(&ssi->playback))
+	if (irq == ssi->irq_tx && rz_ssi_is_stream_running(strm_playback))
 		strm_playback->transfer(ssi, &ssi->playback);
 
 	/* rx data full */
-	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(&ssi->capture)) {
+	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(strm_capture)) {
 		strm_capture->transfer(ssi, &ssi->capture);
 		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
 	}
 
 	if (irq == ssi->irq_rt) {
-		if (ssi->playback.substream) {
+		if (strm_playback) {
 			strm_playback->transfer(ssi, &ssi->playback);
 		} else {
 			strm_capture->transfer(ssi, &ssi->capture);
@@ -803,14 +774,52 @@ static int rz_ssi_dai_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
 	return 0;
 }
 
+static int rz_ssi_startup(struct snd_pcm_substream *substream,
+			  struct snd_soc_dai *dai)
+{
+	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+	struct rz_ssi_stream *strm = rz_ssi_stream_get(ssi, substream);
+
+	strm->substream = substream;
+
+	return 0;
+}
+
 static void rz_ssi_shutdown(struct snd_pcm_substream *substream,
 			    struct snd_soc_dai *dai)
 {
 	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+	struct rz_ssi_stream *strm = rz_ssi_stream_get(ssi, substream);
 
+	strm->substream = NULL;
 	ssi->dmas[substream->stream] = NULL;
 }
 
+static int rz_ssi_sync_stop(struct snd_soc_component *component,
+			    struct snd_pcm_substream *substream)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
+
+	/*
+	 * Synchronize IRQs here to avoid accessing substream resources after
+	 * these are not valid anymore.
+	 */
+	synchronize_irq(ssi->irq_int);
+	if (rz_ssi_is_dma_enabled(ssi))
+		return 0;
+
+	if (ssi->irq_rt > 0) {
+		synchronize_irq(ssi->irq_rt);
+	} else {
+		synchronize_irq(ssi->irq_tx);
+		synchronize_irq(ssi->irq_rx);
+	}
+
+	return 0;
+}
+
 static bool rz_ssi_is_valid_hw_params(struct rz_ssi_priv *ssi, unsigned int rate,
 				      unsigned int channels,
 				      unsigned int sample_width,
@@ -903,6 +912,7 @@ static const u64 rz_ssi_dai_selectable_formats =
 
 static const struct snd_soc_dai_ops rz_ssi_dai_ops = {
 	.probe		= rz_ssi_dai_probe,
+	.startup	= rz_ssi_startup,
 	.shutdown	= rz_ssi_shutdown,
 	.trigger	= rz_ssi_dai_trigger,
 	.set_fmt	= rz_ssi_dai_set_fmt,
@@ -992,11 +1002,13 @@ static const struct snd_soc_component_driver rz_ssi_soc_component_pio = {
 	.open			= rz_ssi_pcm_open_pio,
 	.pointer		= rz_ssi_pcm_pointer,
 	.pcm_new		= rz_ssi_pcm_new,
+	.sync_stop		= rz_ssi_sync_stop,
 	.legacy_dai_naming	= 1,
 };
 
 static const struct snd_soc_component_driver rz_ssi_soc_component_dma = {
 	.name			= "rz-ssi",
+	.sync_stop		= rz_ssi_sync_stop,
 	.legacy_dai_naming	= 1,
 };
 
@@ -1090,7 +1102,6 @@ static int rz_ssi_probe(struct platform_device *pdev)
 	ssi->playback.priv = ssi;
 	ssi->capture.priv = ssi;
 
-	spin_lock_init(&ssi->lock);
 	dev_set_drvdata(dev, ssi);
 
 	/* Error Interrupt */
-- 
2.43.0

