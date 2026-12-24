Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122914;
	b=sarCBvCo2cCewEUQKR6nYSS0JKlbbSTcJ4yyge9VWBqZH9tHIz18+dg/x5u+bwovkToG
	 MlWlm7fTRmV6FsOakJ56DWxbNAHkzyC4SVbE/Lv4c0OmtcW+FIF7tZHaRqkVLUamgAF0z
	 TkgF2qjEroaha4lwOK4vhcGLZck6I8ooLQOrooVD2AwbtuSLV8jnRAWXSrMDCCMy+SZIk
	 Jpfquf1bkBQMcf10FE0Zw/s64GIjD21Z0c+mKnNgutnQqoo9Si+F1Um7xOqTlYPkRoW2n
	 y1KmA2kuzzkJnfHZPRjIOPhhGlrMkpqaqHIkrKmMbmbymzeqjgHfbKKJ/TeRUhS57MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
	b=amT28rHkGP5+jzwQM7BpSy6cGW9hqDqu02/6gbaj4EJVkh4HIsRfgpEL9nHlxTkuOpww
	 MFEfMnsN7wj/QuWf8AR3jcdQ6MqQfmfJE3T1N4rFoiBNHxeDvYCAJOcXVV5m2/oX3hAtd
	 vBDrZ+enYa8/AknBQAAbtX7YClZX0+5dljMPEtMnSV80g/XeWWmFBSzwG217Mc/18VsRp
	 X9Nydsh2xDT0GpQ9ApttHEYCOALaeCkr9t08BtaXaZzlbEDcXUzsPxZMhUslhxShxr8TL
	 dTg3W0EfpntBh+nzG8l80xMjeUtMTtz+o/za8AYfyYpIoJp4Y7LxkiRCBhpdeCg2yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jlg4786K;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CB606A322
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=jlg4786K
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1124016f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122912; x=1798727712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
        b=jlg4786Ktu2jxA4+TIRD3h9L9YjnLbS3XLrJUI0DGcpTjmsmmTuTdc4lsne9IZVrXr
         JW0mUJlYh1vwuHlkwgw47xRSB0QnyyLqPtRQWhKXdHdNrjJ8k2JM3TXMq4Ki+NIi3+XJ
         +nIiNBEs0er2bDftdZ9W6xbzJudD0BT2zU4BNCr8ahGNMymVPtFi1wr98rJ4VcO5uEdK
         Aqjxy+VEOL1yDqTC9PkHW99l2ytIktO/aYPEbSNNxsPjPK23ZmKejunevKFMjTZLgN1x
         EiAvDmz5LL9nMaoIGeR0t8PP5Gt2nMBIn/ZK5a0jCPqSVnqxJVMnuts4u5YOqaZCU8UB
         U4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122912; x=1798727712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeMX3TFBcNcv2SKl6okx74vjQC8R4gPLIBOBYYNmx/c=;
        b=ZYgdm98A9w0KQMPi0Skp42u9v2Rg6H1Ot/NHOSlFaKVmFnFi8Va3PUttsYFuF0ZRau
         gOp+gC6qOuATIeYlpZtB9rk1XWR9Nj3796/tafXhLYWtT6nil5KwI7tHQlS0Z9vAoRSt
         DHCPHXOiJ7Yr75jFriNtxdORklmkyZOsSVkoeTfb6oMoCM0B4N47Dz4LImfXHQz9Dax4
         BNObdaotexoDS9qmj1kJtt6UEsEdCz4ZDtqHS7ckuHOiFwDP5aB4RZqq69Ah5fSNLMWo
         UL2/zaDbaVX6DFwHBeOhlvSnOb/qP2kZQSu4QEt3b3ZDC0yrVJty7777WsEOEaZDOBq1
         tjgQ==
X-Forwarded-Encrypted: i=1; AL+hErF0afgQ9G/TVgwFwIGB1oWNKIqcFHo+5iJh2wQ+kGsIdqRhLmhTZsH4mYT6jJJDPOiKAwuVj3+nOSsDDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEG7rH4LFq6bg8P9ZuMQmBnDVN13bwgafQqNCB3I+RSFpcKulHb
	yAlMqcn0dp/1Dn/xV0vLNfYaXv3J8AHSFDG9DVWSKGCTJR2H2HxsZOD52uR/pwzHcPU=
X-Gm-Gg: AZFdTZfbDHZ4PbhDbemdM20W3GrnNdaeSE4m2X0lni6R1PHrhZJah1iFfqohB99CYa3
	99OFOu3mfltmtKDJXbXXOpa7VXQ7DHDsQC6BPHfuBC7ceve3oL7MfR+/1tPnIYIisalz4D3zpfd
	nsT/YaFdKP45z+zyUs4cWCi+JlLhXLH5Oqmj5xSzZuRKmGnusPiqyrLr1d3bASj8+XLHBlyHFYv
	mov7oVw63juOT0DCJxfwG3XqyF9S8eskmHHasooUxu7PoM9uw40YAiIc3fdqA6dN4VQXMRY7g+Z
	112GWjcsSZ6DkMjwKTujyLEUFhUOk7idUl7vzLt+BvmTersq0Kca1N+qqjLYx+u6k2LHl0XmeHz
	zj/tFi1i8IPKU2i78QKlNyEi8XM6VE87sjsk6/oKmRgZFyU0bVfP4boGvCyypVTJDOredkjkg1m
	XQOoZmJJwrOz1PmMzrfEOWH/nQCiKQX/PwvEeaR5ba6Q7xhJqEPvbE2wf69RULwuGapLWuv/b3g
	UQXvRKItDwtPQNbWdsUDr4UTAyH5IvdaxExGEzVWjAZBVfgghzuPi8eYeOBT0rMJVhMxrsVx0KV
	+VPk2af3PxabvKZsmEeSvUQQht1NJQY6K6g6pK8kOgxEOmm0p5fnzm1R1rPbsSCE2zVRcOUUQPb
	6L4M8Vippavir63QFYuw19JTFQrk=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr2576220f8f.2.1798122912339;
        Thu, 24 Dec 2026 06:35:12 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:11 -0800 (PST)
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
Subject: [PATCH 1/6] ASoC: renesas: rz-ssi: Fix channel swap
Date: Thu, 24 Dec 2026 16:34:42 +0200
Message-ID: <20261224143447.519469-2-claudiu.beznea@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Commit 52a525011cb8 ("ASoC: renesas: rz-ssi: Fix channel swap issue in full
duplex mode") fixed the channel swap issue by detecting full duplex when
both streams are open. The first triggered stream only records that it was
triggered (one_stream_triggered), so that both TX and RX streams are
enabled together when the second one is triggered.

The problem with this approach is that it allows only full duplex for the
linked streams or half duplex. Some applications may fail with this
approach (e.g. alsabat).

The channel swap issue that commit 52a525011cb8 ("ASoC: renesas: rz-ssi:
Fix channel swap issue in full duplex mode") addressed comes from the TX
start in DMA mode. As shown in Figure 35.25 "Generation Timing of Transmit
Data Empty Interrupt" of the RZ/G3S hardware manual Rev.1.30, setting
SSIFCR.TIE enables the transmit data empty request, which triggers the DMA
transfers to the TX FIFO. TEN is set right after TIE, so if the DMA has
only queued the left sample by then, the transmitter sends it in the left
slot, the right slot underruns, and the right sample that follows goes out
in the next left slot. From then on every sample is sent one slot late,
i.e. the channels are swapped.

Another problem that leads to channel swaps is reconfiguring the SSIF
before it has actually started. The RZ/G3S HW manual, Rev.1.30, section
35.4.1.1 Control Register (SSICR), note 2, explicitly states: "For example,
after enabling operation, make sure that SSISR.IIRQ = 0 and after disabling
operation, make sure that SSISR.IIRQ = 1".

When switching to full duplex, the SSIF goes from one direction active (TX
or RX), to stopped, and then to TX+RX active. This is most visible with
linked PCM streams, where the second trigger arrives a few microseconds
after the first one. Without waiting for SSISR.IIRQ = 0 after enabling
TX/RX, the stop issued by the second trigger may see SSISR.IIRQ still set
from before the start and proceed while the SSIF is still starting.
Experimentally, this leads to channel swaps. Wait for SSISR.IIRQ = 0 after
enabling TX/RX, as the manual requires.

In DMA mode, wait for at least one whole frame to be in the TX FIFO before
enabling the transmitter. Also, after enabling TX/RX, wait for the SSIF to
actually start (SSISR.IIRQ = 0) before continuing. With the root cause
fixed, start a stream immediately, even when the other one is already
running, as was done before commit 52a525011cb8 (“ASoC: renesas: rz-ssi:
Fix channel swap issue in full duplex mode”).

Another problem with full-duplex is that rz_ssi_start() reads SSICR at the
beginning and writes the value back after adding the interrupt enables of
the new stream. When a stream is started while the other one is already
running (half to full duplex transition), the value read still has TEN or
REN of the running stream set, as it is never cleared. The first SSICR
write therefore re-enables the running direction, and SSIFCR, including the
TFRST/RFRST FIFO reset bits, is written right after it while the SSI is not
idle.

According to the RZ/G3S hardware manual Rev.1.30, section 35.4.1.3 "FIFO
Control Register (SSIFCR)", note 1, the FIFO reset bits may only be changed
while the SSI is idle. Changing them while TX/RX is enabled, doesn't
guarantee the operation.

For this clear TEN/REN from the cached SSICR value and set it back only
with the last SSICR write, once both FIFOs are configured.

Fixes: 52a525011cb8 ("ASoC: renesas: rz-ssi: Fix channel swap issue in full duplex mode")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 68 +++++++++++++++++---------------------
 1 file changed, 31 insertions(+), 37 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index b9ce2a8c4885..8bdffb48df4d 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -132,12 +132,6 @@ struct rz_ssi_priv {
 	bool bckp_rise;	/* Bit clock polarity (SSICR.BCKP) */
 	bool dma_rt;
 
-	struct {
-		bool tx_active;
-		bool rx_active;
-		bool one_stream_triggered;
-	} dup;
-
 	/* Full duplex communication support */
 	struct {
 		unsigned int rate;
@@ -342,17 +336,19 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 {
 	bool is_play = strm->substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+	struct rz_ssi_stream *other = is_play ? &ssi->capture : &ssi->playback;
 	bool is_full_duplex;
-	u32 ssicr, ssifcr;
+	u32 ssicr, ssifcr, tmp;
 
-	is_full_duplex = ssi->dup.tx_active && ssi->dup.rx_active;
+	is_full_duplex = rz_ssi_is_stream_running(other);
 	ssicr = rz_ssi_reg_readl(ssi, SSICR);
 	ssifcr = rz_ssi_reg_readl(ssi, SSIFCR);
 	if (!is_full_duplex) {
 		ssifcr &= ~0xF;
-	} else if (ssi->dup.one_stream_triggered) {
+	} else {
 		rz_ssi_reg_mask_setl(ssi, SSICR, SSICR_TEN | SSICR_REN, 0);
 		rz_ssi_set_idle(ssi);
+		ssicr &= ~(SSICR_TEN | SSICR_REN);
 		ssifcr &= ~SSIFCR_FIFO_RST;
 	}
 
@@ -380,22 +376,39 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	rz_ssi_reg_writel(ssi, SSICR, ssicr);
 	rz_ssi_reg_writel(ssi, SSIFCR, ssifcr);
 
+	if ((is_play || is_full_duplex) && rz_ssi_is_dma_enabled(ssi)) {
+		unsigned int channels = ssi->hw_params_cache.channels;
+		int ret;
+
+		/* Wait for the DMA to transfer at least a frame in the TX FIFO. */
+		ret = readl_poll_timeout_atomic(ssi->base + SSIFSR, tmp,
+						((tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK) >=
+						 channels,
+						1, 100);
+
+		if (ret) {
+			dev_err(ssi->dev, "DMA failed to fill the TX FIFO, TDC=%u\n",
+				(tmp >> SSIFSR_TDC_SHIFT) & SSIFSR_TDC_MASK);
+			return ret;
+		}
+	}
+
 	/* Clear all error flags */
 	rz_ssi_reg_mask_setl(ssi, SSISR,
 			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
 			      SSISR_RUIRQ), 0);
 
 	strm->running = 1;
-	if (!is_full_duplex) {
-		ssicr |= is_play ? SSICR_TEN : SSICR_REN;
-		rz_ssi_reg_writel(ssi, SSICR, ssicr);
-	} else if (ssi->dup.one_stream_triggered) {
+	if (is_full_duplex)
 		ssicr |= SSICR_TEN | SSICR_REN;
-		rz_ssi_reg_writel(ssi, SSICR, ssicr);
-		ssi->dup.one_stream_triggered = false;
-	} else {
-		ssi->dup.one_stream_triggered = true;
-	}
+	else
+		ssicr |= is_play ? SSICR_TEN : SSICR_REN;
+
+	rz_ssi_reg_writel(ssi, SSICR, ssicr);
+
+	if (readl_poll_timeout_atomic(ssi->base + SSISR, tmp,
+				      !(tmp & SSISR_IIRQ), 1, 100))
+		dev_warn_ratelimited(ssi->dev, "timeout waiting for SSI start\n");
 
 	return 0;
 }
@@ -791,29 +804,11 @@ static int rz_ssi_dai_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
 	return 0;
 }
 
-static int rz_ssi_startup(struct snd_pcm_substream *substream,
-			  struct snd_soc_dai *dai)
-{
-	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
-		ssi->dup.tx_active = true;
-	else
-		ssi->dup.rx_active = true;
-
-	return 0;
-}
-
 static void rz_ssi_shutdown(struct snd_pcm_substream *substream,
 			    struct snd_soc_dai *dai)
 {
 	struct rz_ssi_priv *ssi = snd_soc_dai_get_drvdata(dai);
 
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
-		ssi->dup.tx_active = false;
-	else
-		ssi->dup.rx_active = false;
-
 	ssi->dmas[substream->stream] = NULL;
 }
 
@@ -909,7 +904,6 @@ static const u64 rz_ssi_dai_selectable_formats =
 
 static const struct snd_soc_dai_ops rz_ssi_dai_ops = {
 	.probe		= rz_ssi_dai_probe,
-	.startup	= rz_ssi_startup,
 	.shutdown	= rz_ssi_shutdown,
 	.trigger	= rz_ssi_dai_trigger,
 	.set_fmt	= rz_ssi_dai_set_fmt,
-- 
2.43.0

