Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130750;
	b=aUn5cFdexzn3AvYe+EBd+QS/oX2VZ7qOpexviLmMCRh6jP+YLDuDGqsYEd0QTG2FzrPK
	 3iMZswTJtYVudqmhchTofqJ1RJqV1gehRiLWw6ki4n2zpfNPl1YO2X9tivg9h/Zh0A+rL
	 2RwxfBMmEeY8GdXmM8U6rZq8ne/Vk3SSvFH7qyV8Nj+sXJjiD/6GXu1Bfh5B5rP5q/yeX
	 bHARMxJ5zpCWkYF4VisDf+1rzC5l9FDqsKY2t5R+I4XD6Nx0f9/0BPMnPwWRNljBk88Cq
	 tSKvbKXINax7E9G2OuJ/wl/ceLKU4YhBtliGbe5cUyGHNcqqw9h8YN4gzF2z+EgMGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=CCeGKVbd8SpTwi8Fn+wNzWTt5NekAM4K4eiwHzMFPl0=;
	b=ahnbt2Kd32GbKRREub0tm1rTsqdv3JUAOQQq8G070CdDUYsEuaWfhy5xnVbTK0XYv8LO
	 /MyYI5JFZJ+PefqLJ5Zwdtpk1exbqp6TnZwBn0Hj74ZlSaZa+32noWySRQDsOy6YH+2i+
	 17CdOba0/woHBRpAg4twn2RYJLqSe26is495qdpRSl3s2zQKmhblValYRn4AzzjQNvWim
	 fMDnnxfCpe+n0L+FDT7F31QYslm39C7bI3Am6FN6cp+ugZGOGEoJ7HYByL0mhU0LkyNKF
	 E1yKUakBWH4oH7xyiMraEbjzeYKjySv2SD2qEFIzNkreLWWBG6KHR4+EH9llPX/E+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=WPsoq92R;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6732E606A680
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 13:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6732E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=WPsoq92R
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so71353325e9.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 05:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130748; x=1796735548; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCeGKVbd8SpTwi8Fn+wNzWTt5NekAM4K4eiwHzMFPl0=;
        b=WPsoq92RxyqginD131907T8YfrAylKuio4f47NZW1xhZE0YHzdPy/gjJc86w7gIaaB
         v5GfrwX0PhwiOU+m1iR+N1T3e64mE9igLEQM4Fc9HaoMA+cXi42gFvxXy89F3PW4w7hR
         40yPz1T5HYng148q/ErCVw73mmErE/mDJRx4s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130748; x=1796735548;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CCeGKVbd8SpTwi8Fn+wNzWTt5NekAM4K4eiwHzMFPl0=;
        b=yAgBjKRlS8MkVlLsDH9oELmNxkP5qLM+gFsvVM2nYELAlp6Hw7YKEoeZ651fZj4cff
         CbpGyirqBVZnEAnGSblU4WFb5KUzSsUrgHaFSl35Tkri/7vnPf2kN8E2LO4p0WcDRTK/
         YpK5Tr4PjeTg1Uj/Abj9rQ/2t+Zagipz1eGYJ+/uyI60akQAkwXGCnqLoX8HXK4Zz+1O
         CnKfshRzrs+ZfSfPpiEYtvMLPT3dsuJ5ta+TKtuH+OzjIYcZqhtyEHUuFjBRTCic7v3p
         Zz0mVycaVkz/22ioQVZtlSB16lW7eMq2WznOFU37tWBVMGGSWkXxHIuvEm7AciMUW2VU
         SjTQ==
X-Gm-Message-State: APuU4Z86A4kWOjYl/kj1NbkX2HMRKd15x3GORfIXcu3R40j8QtE4Qa7I
	9lyI3A3WleVV42xBucFOM0fN3nzSxu+ps694mLUm996bSwGduZaNcxqfIDF+BkRB/sZWzaY39nb
	8rUh3BpFj1nbrb9ixNhTeqauFtL9wh45/LpAWru4UlYqFGuqujm7WjnHTgQ==
X-Gm-Gg: AZFdTZcbIS9QcAeAWcsUT4IZKvyPD+Rn2gmsz8kWzBLRyZrSJayC84o3IcJGd1PRHGj
	H14326Sk8iPmYWRf0u+Zj7z0Tsc8yZMNSLT498m7xuPDyelUFZe5f4QVssAtTvq/gK4vKXm8l18
	xe7masD9njEDAQItY3bL6UPc6FxiciWmvyUzYQFh4xwxoRhaWpG1EZzkOVn6iAm2LeK8Ey2ENI8
	6Sfe5bqu/Am0MpadByjmjk8cqia2j5w3M2dCq5o0OToAdRXO8RItQX5Hii2kgkvbHFyhXzLdHv6
	rCwDYHCeBBun9/tdNzxNmfL8wdBRTjvQYP9Q2iFKl2orcKMb+CpCwXctdusk8ffcaGZv/fL+Esb
	HPbhGXp4aG93k86tZde9OFQgFQuOc2oEQ59mSARPdVC4EvDSRQFygKYYd03jkN7xqHoIIykR6oK
	OTSEvIB28yM4195kzCqEcI3gfqMNDf6HZBNqESI5KlYckMaMCKY9m4MSVSEF8UjxmQZfRWC/w3m
	IukQgodWJ8CQvOvVWOPyszpKt+fKkFTdi9VkXXMvCndrUfT7X76ZuOEVOCr5Y8f5BbkQbT6JWSa
	eGmnzOSWttlCvy+wbBgoDwgosQi3yBBfWXL0rqs2zr0aUG1PfOAi3jJpqqaTeg==
X-Received: by 2002:a05:600c:80c1:b0:4a2:10d:5e0d with SMTP id 5b1f17b1804b1-4bb8615a739mr550965045e9.14.1796130747830;
        Tue, 01 Dec 2026 05:12:27 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:27 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 3/6] ASoC: qcom: sm8250: support 32-bit MI2S slots
Date: Tue,  1 Dec 2026 14:12:06 +0100
Message-ID: <20261201131212.161224-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The MI2S backends always run at S16_LE with the bit clock fixed at
MI2S_BCLK_RATE (1.536 MHz), which only fits 48 kHz, 2 channels and
16-bit slots. That does not work for every codec: the ANX7625 DP bridge
on QRB2210 boards has its I2S channel length fixed to 32 bits, so it
needs 32-bit slots and twice the bit clock.

Board compatibles cannot carry this: the Qualcomm RB1 uses the same
qcom,qrb2210-sndcard with an LT9611 HDMI bridge on the same port, at
S16_LE. Take the setting from the dai-link node instead: with
dai-tdm-slot-width = <32> in the cpu node, the backend runs at S32_LE.
The DSP sizes the slots from the sample width, so this gives 32-bit
slots. An S16_LE front end goes out MSB first at the top of each slot,
which is the standard I2S layout.

Set the bit clock in hw_params from the rate, the physical sample width
and the channel count, instead of the fixed value at startup, and map
each MI2S DAI to its IBIT clock in one helper, so startup does not
repeat the same block for every port. Without the property, every
current user still runs at S16_LE and 1.536 MHz.

Co-developed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/qcom/sm8250.c | 114 ++++++++++++++++++++--------------------
 1 file changed, 56 insertions(+), 58 deletions(-)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index d0015e5f5257..c4edceb71443 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -16,8 +16,6 @@
 #include "usb_offload_utils.h"
 #include "sdw.h"
 
-#define MI2S_BCLK_RATE		1536000
-
 struct sm8250_snd_data {
 	bool stream_prepared[AFE_PORT_MAX];
 	struct snd_soc_card *card;
@@ -65,6 +63,28 @@ static void sm8250_snd_exit(struct snd_soc_pcm_runtime *rtd)
 
 }
 
+static int sm8250_mi2s_bclk_id(int dai_id)
+{
+	switch (dai_id) {
+	case PRIMARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_PRI_MI2S_IBIT;
+	case SECONDARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_SEC_MI2S_IBIT;
+	case TERTIARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_TER_MI2S_IBIT;
+	case QUINARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_QUI_MI2S_IBIT;
+	case SENARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_SEN_MI2S_IBIT;
+	case LPI_MI2S_RX_0:
+		return Q6AFE_LPASS_CLK_ID_INT0_MI2S_IBIT;
+	case LPI_MI2S_TX_3:
+		return Q6AFE_LPASS_CLK_ID_INT3_MI2S_IBIT;
+	default:
+		return -EINVAL;
+	}
+}
+
 static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -73,11 +93,24 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	struct snd_interval *channels = hw_param_interval(params,
 					SNDRV_PCM_HW_PARAM_CHANNELS);
 	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
 
 	rate->min = rate->max = 48000;
 	channels->min = channels->max = 2;
 	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
 
+	/*
+	 * The DSP sizes the MI2S slots from the sample width, so run the
+	 * backend at S32_LE when the board asks for 32-bit slots.
+	 */
+	if (sm8250_mi2s_bclk_id(cpu_dai->id) >= 0 &&
+	    !qcom_snd_get_dai_tdm_slots(rtd, &cpu_cfg, &codec_cfg) &&
+	    cpu_cfg.slot_width == 32) {
+		snd_mask_none(fmt);
+		snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	}
+
 	return 0;
 }
 
@@ -89,70 +122,34 @@ static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 
-	switch (cpu_dai->id) {
-	case PRIMARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_PRI_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case SECONDARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_SEC_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case TERTIARY_MI2S_RX:
+	if (sm8250_mi2s_bclk_id(cpu_dai->id) >= 0) {
 		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_TER_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
 		snd_soc_dai_set_fmt(cpu_dai, fmt);
 		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case QUINARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_QUI_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case SENARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_SEN_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case LPI_MI2S_RX_0:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_INT0_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case LPI_MI2S_TX_3:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_INT3_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_CAPTURE);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	default:
-		break;
 	}
 
 	return qcom_snd_sdw_startup(substream);
 }
 
+static int sm8250_snd_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int clk_id, bclk;
+
+	clk_id = sm8250_mi2s_bclk_id(cpu_dai->id);
+	if (clk_id < 0)
+		return 0;
+
+	/* The DSP clocks out whole slots, so use the physical sample width */
+	bclk = snd_soc_calc_bclk(params_rate(params),
+				 params_physical_width(params),
+				 params_channels(params), 1);
+
+	return snd_soc_dai_set_sysclk(cpu_dai, clk_id, bclk, substream->stream);
+}
+
 static int sm8250_snd_prepare(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
@@ -173,6 +170,7 @@ static int sm8250_snd_hw_free(struct snd_pcm_substream *substream)
 
 static const struct snd_soc_ops sm8250_be_ops = {
 	.startup = sm8250_snd_startup,
+	.hw_params = sm8250_snd_hw_params,
 	.shutdown = qcom_snd_sdw_shutdown,
 	.hw_free = sm8250_snd_hw_free,
 	.prepare = sm8250_snd_prepare,
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
