Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588969;
	b=eq1gBFbAWjMc9KuF1MA7Lo8dok2Jn1inf1lKHI4OFwh4bYKDfyTjfr0qNxWcFj8hFPTN
	 pAvOFy30Z59U7lh4DOkNBsFnIu2V5ISCeXGP3st/t1rz5WAyw60oH0wsayaGuptReiG4n
	 wcxPgid5s5LNWFRj0py4oUb708CTZZj+HXrVrJxtBPWs7YAmF0Bspu1kqTib5E2Erl9Ml
	 50e+DzE6G8jiOV3k7iOffYgpzv1MiG80vei8OP4De/FkI8kmgeDdf74w0bGf9WZxwht0S
	 Fk6UZLBtYNe6QIsVVqOBQdn5gcS7Qqftf+D4W9DeF4sdKz0e8cRhZuTXpiki0ddfnvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588969;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3hfxq61ReFKwSjqmM2VaDmTxTfBrDWWKhE7KamdaDQ=;
	b=W+L3QAjN5AH0J9ADbk2lW+GEU+reYmiEQbPU8rrsOxjlcr5ooNh+sHZ3/5rY0y/n/rWD
	 Hmj1AlT0Qy7k5fa6pMK/wQN9UQfrHNDJUrSCA7FATe1ptxleG2mIiaROsPkkSXzyEzRjH
	 /bFYnefdTRK2LJDeu6xiABYhKhbnSAbGj4mY2RXSZ8CYXunwrxBBOwbv6U8hmLP6SAa2S
	 /q7OhOIMqFQ6iYBbwGYdf/5m1bBbfQJSQB1mH2y+qW80ZWa6PVul38qsjLRBBqNG4WTd5
	 ry2m4IkHZhAegk9tdQ5Q3OiQkTS1z4vZEpsPyC5W2sVZ7sQoNeeLJOD6a90mEhAgCEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiXIRKUj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D36606A688;
	Sun,  6 Dec 2026 20:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiXIRKUj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588969;
	b=FuLZP0ho9RNbJK+Q84kLcmosSB6lcgz8TtxcMZg+t2XaeAz3Pp1w1C9C4kRNU04uenkK
	 BVXV4onm+AUB8ZFdAt25A1qf0FFT3dOOmukAQ6px52pFIr22D6IOmJQG5un3j095tRgyc
	 dfcRbdeT28RMmXYHlqPZ5aMnBUKPuN71Una4psvIxJprKRhWxXL+rBqH4EBWlVIzjopSb
	 cE3AhKpqgTfVv6ARTcaqOE443mm14e+Iq8J5JTCVnOg/q6SdWFqjspNTExWk4jFCtzczf
	 f1/2iXZrcJY2JYUp+kur3mp0wuHk6hPADDtzJIxOKAk/v5msVGLumH3lMLW/Lr38s9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588969;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3hfxq61ReFKwSjqmM2VaDmTxTfBrDWWKhE7KamdaDQ=;
	b=rxLAEhDneoglYBPmR4EoKknu9yJbxSkPGgQ/E5cPArHC4EUVghc+EA9v5z9wGg1m6lBv
	 6UzLrfXBW73fe6A1W11Kp5fEFZLIKtkDQuSEc1fzG/qNDaNctjcHJLbCRgP1wttPMo293
	 EUwEB+dH3/yvp6ERxafT/Wm7vImWZWhrqjxI753dSDtLKkF+uvW6ybdk/28XyX9tCym9i
	 kQWNO+S5kMtfYmzo6dlY0/ofratK5Qn2aXtoKOQKffr12LBjDKj0UkvIWQq9vVk30NTSR
	 6nrpVEZ3TdKU7VgAkwHRF3o046BwD5NkysI0vJ+gDdecrM0lmDHlJ0rLnddL8z6zLMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DA491F00A12;
	Sun,  6 Dec 2026 20:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588969;
	bh=m3hfxq61ReFKwSjqmM2VaDmTxTfBrDWWKhE7KamdaDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LiXIRKUj48/mfYZmCyDpfNm7NlZUuCZpkWw8KQslPGBGV9QmBi95Yl/fnzGyWq2Eb
	 7EcxboNBo3MU1gza2Ib8o8lG2+rfk/fMbU813Ce5BxSptkj0d6zQbjbKMqE6EIkTkg
	 h4opfFCqiaJweqQJ1+a/2xcWCIagTkRW3hul+Ah5X1X+5AFQnv2s/gEQieW/RJYr1u
	 FwPX54ZgQtIRHB2rt9S3QHqRM9AOhJ7kNAKvVxieuwv1fJCmOwzzPuxeRCR9LYFy8p
	 PB80G5SyXY/hYbARPr+IsvspxpnVhwyKNpoADPuh5Xxf055B83/2XvUkZ6tTGKt/nR
	 HUIpPybNGtLPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89ABF5093C;
	Sun,  6 Dec 2026 20:29:27 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:29:28 -0300
Subject: [PATCH 5/7] ASoC: qcom: sm8250: Pass the codec's SLIMbus channel
 map to the CPU DAI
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
Message-Id: <20261206-madera-slimbus-v1-5-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
In-Reply-To: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588965; l=2641;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=maqea6USssY0LpBy6xRl96iM9N+Gh8feV8F/j5eMX2M=;
 b=x25eQZrABqCMSWwQv2kDpzxGChC5KRoQxoUUiuOtLrO/9fqomkK3F+6J8l8ceVXfL/6PUnK21
 rMS04CUKQlDCaLcHdoU6Nboz5G0XLUatBZ9vizhE/1MtlmHomDhUUor
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

A SLIMbus AFE port is started with the channel numbers its codec uses.
Read them from the codec DAI in hw_params and set them on the CPU DAI,
as the SDM845 machine driver does. The port takes one map, so a link
on which a second codec DAI has one is refused.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 sound/soc/qcom/sm8250.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index ba0aaf4282ad..4941166914f0 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -17,6 +17,8 @@
 #include "sdw.h"
 
 #define MI2S_BCLK_RATE		1536000
+#define SLIM_MAX_TX_PORTS	16
+#define SLIM_MAX_RX_PORTS	16
 
 struct sm8250_snd_data {
 	bool stream_prepared[AFE_PORT_MAX];
@@ -171,8 +173,56 @@ static int sm8250_snd_hw_free(struct snd_pcm_substream *substream)
 	return qcom_snd_sdw_hw_free(substream, &data->stream_prepared[cpu_dai->id]);
 }
 
+static int sm8250_snd_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	u32 rx_ch[SLIM_MAX_RX_PORTS], tx_ch[SLIM_MAX_TX_PORTS];
+	u32 rx_ch_cnt = 0, tx_ch_cnt = 0;
+	struct snd_soc_dai *codec_dai;
+	bool mapped = false;
+	int ret, i;
+
+	if (cpu_dai->id < SLIMBUS_0_RX || cpu_dai->id > SLIMBUS_6_TX)
+		return 0;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		ret = snd_soc_dai_get_channel_map(codec_dai, &tx_ch_cnt, tx_ch,
+						  &rx_ch_cnt, rx_ch);
+		if (ret == -ENOTSUPP)
+			continue;
+		if (ret)
+			return ret;
+
+		/* The AFE port takes one map */
+		if (mapped) {
+			dev_err(rtd->dev,
+				"More than one codec with a SLIMbus channel map\n");
+			return -EINVAL;
+		}
+		mapped = true;
+
+		/* The AFE port takes its channel count from the map */
+		rx_ch_cnt = min(rx_ch_cnt, params_channels(params));
+		tx_ch_cnt = min(tx_ch_cnt, params_channels(params));
+
+		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
+			ret = snd_soc_dai_set_channel_map(cpu_dai, 0, NULL,
+							  rx_ch_cnt, rx_ch);
+		else
+			ret = snd_soc_dai_set_channel_map(cpu_dai, tx_ch_cnt,
+							  tx_ch, 0, NULL);
+		if (ret && ret != -ENOTSUPP)
+			return ret;
+	}
+
+	return 0;
+}
+
 static const struct snd_soc_ops sm8250_be_ops = {
 	.startup = sm8250_snd_startup,
+	.hw_params = sm8250_snd_hw_params,
 	.shutdown = qcom_snd_sdw_shutdown,
 	.hw_free = sm8250_snd_hw_free,
 	.prepare = sm8250_snd_prepare,

-- 
2.56.1


