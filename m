Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889300;
	b=pIo7ObqUgcQ8XweQzBui5teslS+fKZAj5enqpEhAWhSD5PC3KFBHVA93/uQVe3M9r64P
	 cS/miXrlCJkEyv2MaiFHB8nDDXskNg38iH1zJkSdXjrCo5BNnV7Ol4PmzJJLsL4VpiTje
	 ziBr+cJnZ2Esps4Lm49SrPCU8vSOHEfNJsw4c5GMNAMkvyazpGuZ6ltcsYSc6AmwUd4i5
	 wGoYgRspNZXokEwVa8yffmGA/edPJFgthcqYshAzrRpUrXtyJqIoVA80nX6gcZFoQYrs/
	 scOqEmepzJw5yxX3l/g+PqE8Y28gKtAymJeDitgshTNknfakEzhj+618Ep7Et//oSVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oxyr4/3sJ4swGrqqpuy2S/i/MAmq+DGhxEXVnWdV9lE=;
	b=v5JxzX//veuFghoiYW9viwCpm3h+GYJAfgJPcTjMS+pAPtXWAtYJczWIKcb0GoQD42A8
	 Jmr2YJPfPKmOYO9dBy3vQ1L+CIJrzWfDTnaFXqfO3d1eABtm1Q3kxYSeKMXduv3iEScnh
	 WxZLoQ5XkrT1qUEnnt5ZEiN8te+G0tktYHDECGV2YS9ODPsvr+x4QBEULup8WHcypTFzC
	 ld8OXJLNKckhY8DI/io8Jh9V+OE8by5Ablk3bSuSE4y49c7MFLJu05QsBg/oviXRl33dO
	 weTRG2fZF6kWH0mmro0ztx9mFKuRHJXxS84W+uk7z6BfI3NyzrUd4SzXyZAeBWSudvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCXyDoTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0300606A329;
	Thu, 10 Dec 2026 07:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCXyDoTx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889300;
	b=ronvwPm82SH56mA5JqE8PkHlugMtSCY8WKF3Kh4ZuhmO2RhgyhEMb375OtiythtAQHr0
	 0D3uN1KGok+8XMO/6DA72UNBB3kjkMzGEhfgmTnwmtw4LxzWsPnaiV9LCI7ITkv5Bk/mo
	 /vWS3gbukcZT2Dxt/Y7kfab/Mv5ITrP5IyBQkWsWph+LTYEWQN2BeIYrys/mnvogjk7Of
	 ICFC0k5W+mW1lo0HemzvI3yXe4rRANUPeqZqS2Q/G0f9ANk6PgAhRuW1/Bhu0Z7inqOXz
	 xFquqq2OyqNTkIopcGkjsJ0RxH1y7hzNY6Rn8sF9Gu9TyN8jp42yII46l87gZuo6GVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oxyr4/3sJ4swGrqqpuy2S/i/MAmq+DGhxEXVnWdV9lE=;
	b=QO0EMqh+cz3ZydRdX1kqnGDF+IugMv3k3znHxR1+3TAkv78w1Mh479vtQyuo+Zqk08Jl
	 4wjektEFAq5e+n2aLMqVAr83gQVg4ZvVstZLkKR+UWapfnMs9Z/vAwhE0AHuUfxfHZE82
	 dYMI2qDyQAeeUUaAmH+4I1mt1mvFQBADJxqfDlLthNtdmi3cOqgyZgwUFLtNYRiQfyjQa
	 XqTiilqISKnfs5TpeBxn8hy/NM1eEUp1nPzjeblKFzEIaH+WuGIgarOrzpC7w1045LmZI
	 CiVkdWNlBuJUaz7KhiKfBEEHzuG3vjhnd+vKWCNx0nmUPOL7ikrvR8KWSz5VoMzvXDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D849F1F00A04;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889300;
	bh=oxyr4/3sJ4swGrqqpuy2S/i/MAmq+DGhxEXVnWdV9lE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QCXyDoTxsE7wp+BaPj5HnrfSqv9gVEwASHfR0vthTEf0sZhZPrhxW9fxDijTnpGwP
	 3qo1f9OTrr7ONpkNc6Ddt+hRv74tgyWHtJtLKnEVwAPCCYc6wG8H5gz7/mSXJ5pbTf
	 DxaJiBDDUw4VbxINMRIaXImkLEMxZ0eJiJynGqYOY6MU+4SgMauIqvQHxbZA3pUHVi
	 eTybrRW1IkWf3ArNTDljLrs+5x/Nfc0dEPTcCYMy2Lad1e/8k0CGWhXd2qhgRvAX6u
	 gpID9La01caSrDNvsCDzfqtKD3r/Zvkm09xBj8fc4ah3iYdkzeJo+6/nOeIEwe5H5h
	 5UnOLYJm+UxXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 649CD51E8D;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 08:54:59 +0100
Subject: [PATCH 2/2] ASoC: qcom: apq8016_sbc: configure codec DAI format
 and BCLK on QDSP6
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
Message-Id: <20261210-apq8016-sbc-ext-codec-v1-2-99401bdd1121@proton.me>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889298; l=1728;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=3xHvfWKzByEwF28Nd75oHhiaBT0A3Ky5M/k8n2r3jz0=;
 b=anwjT7u2XYHUJPI7qGK78+jtM6dggwR4Fp1hXaswJ7SMh2A7iNnTLqDc6aIvqftTzDqPRzeXc
 gz0ib9I6nOEDGNpJrrp0R0ayry15TV4pmpkiCjYPsR9uONbMv8B3l12
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

msm8916_qdsp6_dai_init() configures the QDSP6 MI2S CPU DAI as
SND_SOC_DAIFMT_BP_FP and drives LPAIF_BIT_CLK at MI2S_BCLK_RATE
(1.536 MHz), but never configures the corresponding codec DAIs.
Set SND_SOC_DAIFMT_CBC_CFC | SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S and
MI2S_BCLK_RATE on each codec DAI, ignoring -ENOTSUPP for codecs
that do not implement these callbacks.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/qcom/apq8016_sbc.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index 74eeb77dc..611493214 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -189,8 +189,29 @@ static int qdsp6_dai_get_lpass_id(struct snd_soc_dai *cpu_dai)
 static int msm8916_qdsp6_dai_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *codec_dai;
+	struct snd_soc_card *card = rtd->card;
+	int i, rval;
 
 	snd_soc_dai_set_fmt(cpu_dai, SND_SOC_DAIFMT_BP_FP);
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		rval = snd_soc_dai_set_fmt(codec_dai,
+					   SND_SOC_DAIFMT_CBC_CFC |
+					   SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S);
+		if (rval != 0 && rval != -ENOTSUPP) {
+			dev_warn(card->dev, "Failed to set codec dai fmt: %d\n", rval);
+			return rval;
+		}
+
+		rval = snd_soc_dai_set_sysclk(codec_dai, 0, MI2S_BCLK_RATE,
+					      SND_SOC_CLOCK_IN);
+		if (rval != 0 && rval != -ENOTSUPP) {
+			dev_warn(card->dev, "Failed to set codec dai sysclk: %d\n", rval);
+			return rval;
+		}
+	}
+
 	return apq8016_dai_init(rtd, qdsp6_dai_get_lpass_id(cpu_dai));
 }
 

-- 
2.56.1


