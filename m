Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646514;
	b=vDWNz8iyEum3U10AVxDCGrL2q1xuEk12RygevXZA9+1CFfcZkJJE7pRDlYFApJYQ7ad2
	 p0GrqnkYMYw9NPS7Z9+6ttG0549biYPd9euledK/FtHXE+rvDCLvdcDbjUW/pVCzl3tpT
	 mFDFzUBaDd5hh0Yp29rM/JUUGPFilqg4MH5P5VxMqx95gjO73KUk9Tt6tBAiW//CPiapk
	 m2azNFKL3p6ZzHnl7o+0Eh8c1j3/GmBzlhybMlELqhJITcmLfrh7EVJeWyDp8tXoHR/oQ
	 fDpQSj3DNS4qjNmmYEb+hVXXOod61f6onXd0jbtwROWJ8u8eXqP+vGZ8AjOv9hcmsjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
	b=2/NgSfkIRdEzt5rlNqAPDD2/PZkmQYDQfjng2LX2rrdYoRiFS8wMaMfKh9Fk4qac7/u0
	 vqqlOrdu70Dbgt6nkAlwRdLJjt0BYIJztybIML7pu+kGdfI7yovpXam6MF3BXoNXmgKpg
	 LwJjn3goIqjKTyty+ISerPIJzGKTsF2m5bNErsP5noXx996/UqcIwPj6dJMw3G5oihKSq
	 2wMM0iTnS2iF6mMbhMmSpA/8wXfEusSedkagMGbWaxMBWvYMB0zT+czx1XsMFXjxSSn1M
	 3UPAgDW0t4NQuJDYctC2c9VStru8hG9+7lp3q4OkqQLOeKKHlhcOfONtzSyuL1DQSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxasNAd0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE4B606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 16:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxasNAd0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so60011395e9.2
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646512; x=1799251312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
        b=mxasNAd0MFTQy+ui3Y6cSQjAnNB/t+YbVIUp+Iap5XS68UC0FHSurrcwt8XqNyqvRI
         HskHuuR1h1QjUIPyih7UvT6xHlYEYXt0Npzh5Nu0ntIPBcws3pDkx7Qc9gZ9fO7zgAmJ
         6bh0SowMQsT6paysfhhXNQRFHTdIWWXWXYUweSc/5dp2stwAm+GNiKO9izgB3m2ZGZ7r
         vrtadDc1WPbVb+QJua+zhvjAjcEvGOVZqlm0KZxK76DJUlRPc76Lb9XNwhFKjQoGI6u7
         AddgIgKBiaOuy6LHWgEm8phXjdB/OQdFzMmeGDOC1RQtjsYbXdXVd45I3d4R/VKypz1c
         6tPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646512; x=1799251312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
        b=Zgln1LSrqKv4kAQS9pBBuZjErKKiDPeJlcw5T6viKYQ5KfXjAta/6L762KOiQunMjF
         kjifDUH1joLLJRmWMBK/pyTceT2NmGDgAWPOETjR/epS4e5319uc36fib3WXduPVyI/B
         HtUuIh2V0l5K3uNWqoA0/ralwLU/d6weKmtjuz+noCYxLmoT88EaKb5Be+Ys4XEA+gbw
         HgkKYqnOlH/AA6liK/TLiYOx8lyjR2oYXC0kq1UlU+TCgA0NoqAEl0waa4YAdoT+WC/5
         sBCmfXhk4qr7KufHDLqbyyXOAwOZpJ2IYV62QE05ItHNG3Hx/7N84GXBQiVu63VRPYEh
         l4KA==
X-Forwarded-Encrypted: i=1; AL+hErGLziYpXxnv2mrcqeMgjJ90EX+Th2WhNeF1uOBaZFIRTEog0eu8T+25ZEnXCeDfP2kyFe3qnJbeDx4ZDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Ai5RNHCITLYR2DmcoGcSoopc4/zCTp9N75pcqsQM8QIzvPxi
	TxXUnLB8VzaZA8F9vooqtnjDG1LS4kadqgIqxVIjpmmCYmn+5udsQy4D
X-Gm-Gg: AZFdTZeIb3FcYaANDrEGfMAfY+ikagwRgpV4NQdrPkEphf+9H0q6tMjJwEmM5d5Euu0
	35XoQiFVCN3qNszhynxqA2WeDIqMYwU8fNy3iI9GZ9p63/mtheLFV/43KEyjd/zYouZPnj8+eaa
	WPsmO6Z4aRsNNZAmDu3Jfi0k9lpsR+LKVPCYFz8vOXvqQUjDvSRqzbQ+yKYpdKHWCQUrgXCyIMc
	blRkGVtR6Cw/gmLFdqLTbyYKE9N68rtnRR4VX3bq+Ezbur8qmZu7UX2WufRCECDJWSLOMkAoUAT
	kFlQL0YKRtCBpbjC8JJg1EAT2dyZuvlkA4pVWJQSkYoGAF5F059eYA/VJDR3WJxJYgmhwdzqPTx
	av8dIMTCv546HFgGD1ae2Ve0ZHtEvfiyxtGgY/uAxL4EYpSu4V+cwiuASM7qmGOd/c6jWZupCEX
	XOOyzsfCZ1kNBAuMuA59RZWL+tH6/6F6o1vKgNpiqA3jQZ9D415ZUaEinRdlw/U/8xTiXp3VjMc
	F3orEC9XPhNOmzYke9f8wxaDELHArAPdtIpdl+K8tdL5I162Bu1d1IRTzb+mJzD0yc42GpxI21d
	9wemK5HHinFgk6oe40qGZXTN+3QDAKBemin955OLBf5ObdTpRf0pfNKoKyf0zx1+fA22Xm4jYhH
	mTdg=
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr406842505e9.24.1798646512294;
        Wed, 30 Dec 2026 08:01:52 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.41.87.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm19034545e9.1.2026.12.30.08.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:01:51 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: michael@amarulasolutions.com,
	Michele Dionisio <michele.dionisio@gmail.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] ASoC: fsl_sai: start linked streams on the same frame
Date: Wed, 30 Dec 2026 17:01:21 +0100
Message-ID: <20261230160122.2992183-1-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When Tx and Rx are synchronous, the stream that uses the clocks of the
opposite direction enables both directions, the stream that provides
them enables only its own. If playback and capture are linked
(snd_pcm_link()) and started together, the result depends on the order
used by ALSA, that is the reverse of the link order:

- the direction that provides the clocks is triggered first: it starts
  alone and the other one joins it on a later frame, so the delay
  between Tx and Rx changes at every start;
- the direction that uses the clocks is triggered first: it enables the
  opposite direction before its FIFO and DMA are ready, so a transmitter
  can start with an empty FIFO.

This matters when the SAI is clock consumer and the application needs a
constant delay between Tx and Rx, for example to compensate it.

Keep track of the substreams of both directions and, when the opposite
one is in the same group and in the same state (so it is going to be
triggered by the same action), let the first trigger only enable FIFO
requests and DMA. The second trigger enables the direction that uses
the clocks and then the one that provides them, as RM recommends, so
both start on the same frame. The interrupts of both directions are
enabled after them.

The state check leaves out the actions that trigger only one stream of
the group: e.g. snd_pcm_drain() stops a running capture before it starts
a prepared playback, and that playback starts as before. The drain of a
playback that never started, linked with a capture that is prepared but
was not started, still waits for a trigger that does not come, until the
drain timeout.

Streams of different SAIs in the same group are not aligned with each
other: each SAI only looks at its own two directions.

Not linked streams, asynchronous mode and DPCM back ends (their
substreams are never linked) keep the current behaviour.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---

Build-tested only, with W=1: arm64 defconfig and x86_64 allmodconfig.
Not tested on hardware on this tree yet.

The code and the commit message were written with the help of an AI
assistant (Claude, Anthropic).

 sound/soc/fsl/fsl_sai.c | 85 +++++++++++++++++++++++++++++++++++++++--
 sound/soc/fsl/fsl_sai.h |  2 +
 2 files changed, 84 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index ae4e860a06543..f4a9f0f0c38d7 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -900,6 +900,43 @@ static void fsl_sai_config_disable(struct fsl_sai *sai, int dir)
 	regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs), FSL_SAI_CSR_SR, 0);
 }
 
+static void fsl_sai_config_enable(struct fsl_sai *sai, int dir)
+{
+	unsigned int ofs = sai->soc_data->reg_offset;
+	bool tx = dir == TX;
+
+	regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
+			   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
+}
+
+/**
+ * fsl_sai_is_started_together - Check if both streams are going to start
+ * @sai: SAI context
+ * @substream: substream being triggered
+ *
+ * When playback and capture are linked (snd_pcm_link()), ALSA checks that
+ * all the streams of the group can do the action and then triggers them one
+ * after the other, so the first one can wait for the second one. The state
+ * check leaves out the actions that trigger only one stream of the group,
+ * such as the drain of a playback that never started.
+ *
+ * Return: true if the opposite stream of this SAI is triggered as well.
+ */
+static bool fsl_sai_is_started_together(struct fsl_sai *sai,
+					struct snd_pcm_substream *substream)
+{
+	bool tx = substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+	struct snd_pcm_substream *opposite = READ_ONCE(sai->substream[!tx]);
+
+	/* nobody provides the clocks to the other one in asynchronous mode */
+	if (sai->synchronous[TX] == sai->synchronous[RX])
+		return false;
+
+	return opposite && opposite->group == substream->group &&
+	       opposite->runtime &&
+	       opposite->runtime->state == substream->runtime->state;
+}
+
 static int fsl_sai_trigger(struct snd_pcm_substream *substream, int cmd,
 		struct snd_soc_dai *cpu_dai)
 {
@@ -932,8 +969,33 @@ static int fsl_sai_trigger(struct snd_pcm_substream *substream, int cmd,
 		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
 				   FSL_SAI_CSR_FRDE, FSL_SAI_CSR_FRDE);
 
-		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
-				   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
+		if (fsl_sai_is_started_together(sai, substream)) {
+			/* The direction that provides the clocks to both */
+			int clk_dir = sai->synchronous[TX] ? RX : TX;
+
+			/*
+			 * Enable both directions at the second trigger, so the
+			 * order does not depend on how the streams are linked:
+			 * the first stream only prepares its FIFO and DMA. The
+			 * direction that provides the clocks is the last one,
+			 * as RM recommends: the other one waits for it and both
+			 * start on the same frame.
+			 */
+			regmap_read(sai->regmap, FSL_SAI_xCSR(!tx, ofs), &xcsr);
+			if (!(xcsr & FSL_SAI_CSR_FRDE))
+				break;
+
+			fsl_sai_config_enable(sai, clk_dir == TX ? RX : TX);
+			fsl_sai_config_enable(sai, clk_dir);
+
+			regmap_update_bits(sai->regmap, FSL_SAI_TCSR(ofs),
+					   FSL_SAI_CSR_xIE_MASK, FSL_SAI_FLAGS);
+			regmap_update_bits(sai->regmap, FSL_SAI_RCSR(ofs),
+					   FSL_SAI_CSR_xIE_MASK, FSL_SAI_FLAGS);
+			break;
+		}
+
+		fsl_sai_config_enable(sai, dir);
 		/*
 		 * Enable the opposite direction for synchronous mode
 		 * 1. Tx sync with Rx: only set RE for Rx; set TE & RE for Tx
@@ -1012,8 +1074,22 @@ static int fsl_sai_startup(struct snd_pcm_substream *substream,
 		ret = snd_pcm_hw_constraint_list(substream->runtime, 0,
 						 SNDRV_PCM_HW_PARAM_RATE,
 						 &sai->constraint_rates);
+	if (ret)
+		return ret;
 
-	return ret;
+	WRITE_ONCE(sai->substream[tx], substream);
+
+	return 0;
+}
+
+static void fsl_sai_shutdown(struct snd_pcm_substream *substream,
+			     struct snd_soc_dai *cpu_dai)
+{
+	struct fsl_sai *sai = snd_soc_dai_get_drvdata(cpu_dai);
+	bool tx = substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+
+	if (sai->substream[tx] == substream)
+		WRITE_ONCE(sai->substream[tx], NULL);
 }
 
 static int fsl_sai_dai_probe(struct snd_soc_dai *cpu_dai)
@@ -1051,6 +1127,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static const struct snd_soc_dai_ops fsl_sai_pcm_dai_tx_ops = {
@@ -1064,6 +1141,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_tx_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static const struct snd_soc_dai_ops fsl_sai_pcm_dai_rx_ops = {
@@ -1077,6 +1155,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_rx_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static int fsl_sai_dai_resume(struct snd_soc_component *component)
diff --git a/sound/soc/fsl/fsl_sai.h b/sound/soc/fsl/fsl_sai.h
index 6d84e5ff2258e..243b41d6609b3 100644
--- a/sound/soc/fsl/fsl_sai.h
+++ b/sound/soc/fsl/fsl_sai.h
@@ -322,6 +322,8 @@ struct fsl_sai {
 	struct sdma_peripheral_config audio_config[2];
 	struct snd_pcm_hw_constraint_list constraint_rates;
 	unsigned int constraint_rates_list[FAL_SAI_NUM_RATES];
+	/* open substreams of this SAI only, indexed by TX/RX */
+	struct snd_pcm_substream *substream[2];
 };
 
 #define TX 1

base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
