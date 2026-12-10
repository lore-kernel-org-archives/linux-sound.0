Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920334;
	b=dQkN0YI+zKFmyJZSLMShXIknzWEdzBpa6S4xUYJVWrsUMNI6xBid5epIMNmT4SVvmUXr
	 SKSDkqGd9VHcyh8m2aurintp+59YwBex53S46rio70pFSmJJ0yvvyhpLe6w/Ui+BYWG4G
	 bU9DqWoBHtaBu8Ts6AEY6KtA0uBOpdmIt/LeMZZLHaZk3Ybdj9xfoqyPgkH8BXTXuH/Ye
	 jbsVAqdJd8HQa3PpufgA6Faj7NJ4VygEk9IRPuzcGQpX9VWhfmSqWiw7O2RJiQtmakpuJ
	 zbby2FamTRHXs9uerDyp0XVV8Pst6nUpwlelnnwAC7Qsw3DYn7QJ1RQh8Lpvn1EpHyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920334;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQFtvIjbWuBHgdcMlTm5TrfLnNntEpyFnf6ttBBp4gA=;
	b=IV2QE1iyeCRBinK3FULwMAuvrxxKiRrHYVTIYJ504QOw4b7MbD9i8fgUDeKwL1Xh7AbW
	 p5nz04f2/qVR4fhsXVxMVkdMzyAd862N+OGNuYHzgn3nrZ//IefXDcAUEP1IqjjACRxem
	 ko35jeKp7XZi8lSV7MEPpHhBsBW7v+gQ6ZRzUc4kvnl2ToxLC5qZ79JFPfbDPdUsCFGmB
	 tF+IunxSCi++oMSZm5G0w4FspYp8tsTKROlLZNs6YZBQEdV+oczreGkaDikA8cYAJ3+3j
	 HidmG/quhcZC3YaSxnbHy5d+wDDOjz4Ms8CeQu7p55bmrUlHiUm1kQjyqnQaQHGfu7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwq6cKJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074B5606A32E;
	Thu, 10 Dec 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwq6cKJf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920333;
	b=WfNrimXas7lT6+2KR6wbgasRCd/tNzK4c8yvqZOWVjz81yn6cSw2osrnH/P9U+2qIcNa
	 E8/NljoEymo4ge5hqrVpEYtMNG4x4CsCIGvYXj4PwQw6481EQDg5oEZEk8QXI60txCdge
	 5UlRS8BYC9vZial495ZlBN9/FuCJ+XmlgsDwnq4ca5CMihRZC8pHSc2xrqO/yAhLIOV9D
	 cHvUSONfh6Cp1hV71sv3oVUVXO5Zju5ZTH/JNBmc28vZ2ZeoOmHq+iFlEvYFy4ABHFHnm
	 Mlbbe1ZDLKL1FkOwfGpBv94fBbJtDV1E8hIEszQ0bCZDk8Ca1J3+EtCBPtiNxYZqpmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQFtvIjbWuBHgdcMlTm5TrfLnNntEpyFnf6ttBBp4gA=;
	b=oyncrCc58cBKuYmRtehRB0suqvBxNwB2+wuJLabvxITWdRmyE28QLsp1aCOIgGJLmuw6
	 UsC1R5XFKY6ovaiQsJ8jnln3ALqN6jGQ9NwEtbCqv4bSK3+enJXVUnfbig3epgZzUOlkj
	 qeCip+RvDrhwzqNjMRFG5eRx+Od9e6LlPpzvhdWgyt09QS2xJhOD79YeI71+5zwq54YvF
	 RtP4nwsHBGDpXyay0mumtQPFJnCKty00quOssSOESfDKPrUB95UxXVGUvD4onzl0KlLjf
	 k8g3YKUbvpnc2IHUhlMsKC7BEOShfYybeO0F1drYWAktn7Fnzb5RB4tGv7d8qJ0NCJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1470D1F00936;
	Thu, 10 Dec 2026 16:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920333;
	bh=RQFtvIjbWuBHgdcMlTm5TrfLnNntEpyFnf6ttBBp4gA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pwq6cKJfqPG/+M4tiU9j0uROFFQzQGsB4NkOFcC7ZUEPbGUGrDc1sBnapHJPbxSIt
	 vuC4SYBO2vdUR/T34WD7BNWfcUONXedTalSVwRCoF62d9DUGvTxhz1UqA0rsR1blsf
	 u+v1rKzcrFAj/ZDKb1F663ikXO89wGef1hOTohJhSIGCRvmL1DLcMBzAV4HtJYlZMn
	 NWFuiVmmA1EYeXf9eeRhyw97wuZwOtafqqc5G5WAIfuj45OYiMfL/vnsefrVYxa3Dl
	 Giuvw2WiwV3PdZ1jsjXS/fB0lDxGWbeq03VEs3zaZ4Unq+y6h4UwxVK7xFWKjoFyDF
	 CDFXKamonfIGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A4B6521D1;
	Thu, 10 Dec 2026 16:32:11 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 13:32:12 -0300
Subject: [PATCH v2 5/7] ASoC: qcom: sm8250: Pass the codec's SLIMbus
 channel map to the CPU DAI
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
Message-Id: <20261210-madera-slimbus-v2-5-dab7c9fbcab1@gmail.com>
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
In-Reply-To: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
 Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920329; l=3224;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=grbHf2LS6ErbWhIi6BYiy9RCD0kABJeaeG4+Ah5l3N4=;
 b=ZQJJgdzeoqf8Xyvf8wL+NNNEirX0QjDLzge/cNdlXKGMd67fNEx8yLpJeuh9KfZb7r2mPLy2k
 bx60Ovu+y1KBBeAIfSCumDW8GRRLsd956iQU1i9xNXTgzvrLHou57hZ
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
as the SDM845 machine driver does, limited to the stream's channels
since the port takes its channel count from the map. The port takes one
map, so a link on which a second codec DAI has one is refused.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
v2: rebased on "ASoC: qcom: sm8250: support 32-bit MI2S slots", which
added a hw_params callback: the code is a function it calls for a port
that is not MI2S. The message says why the map is limited to the
stream's channels. No other change.
---
 sound/soc/qcom/sm8250.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 89e5259388b9..796dc2e9e63d 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -16,6 +16,9 @@
 #include "usb_offload_utils.h"
 #include "sdw.h"
 
+#define SLIM_MAX_TX_PORTS	16
+#define SLIM_MAX_RX_PORTS	16
+
 struct sm8250_snd_data {
 	bool stream_prepared[AFE_PORT_MAX];
 	struct snd_soc_card *card;
@@ -131,6 +134,53 @@ static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 	return qcom_snd_sdw_startup(substream);
 }
 
+static int sm8250_slim_hw_params(struct snd_pcm_substream *substream,
+				 struct snd_pcm_hw_params *params)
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
 static int sm8250_snd_hw_params(struct snd_pcm_substream *substream,
 				struct snd_pcm_hw_params *params)
 {
@@ -140,7 +190,7 @@ static int sm8250_snd_hw_params(struct snd_pcm_substream *substream,
 
 	clk_id = sm8250_mi2s_bclk_id(cpu_dai->id);
 	if (clk_id < 0)
-		return 0;
+		return sm8250_slim_hw_params(substream, params);
 
 	/* The DSP clocks out whole slots, so use the physical sample width */
 	bclk = snd_soc_calc_bclk(params_rate(params),

-- 
2.56.1


