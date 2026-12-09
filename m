Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819944;
	b=1aLLXh563R5bgnWGjfS/eJL+sRlgmorLYhNiMtKNOovjq5gVzNe8hIpPB9AK5Mn+Y2Fr
	 eSvRIE0VoSWwPBzWY3fpKMq0gehcjOMjxrAUiOb+Bg6e5iebwFzORWA/rJp2UHT774oIL
	 HWWN/+jyvoTfvGI7Y/5rmiVTQGoIPhIT0+3LVu+XsmX7qCIs/woUC/2npg5l8pPfDVyPI
	 p7+SfCg0ffJKbFYQHe4wr2+RCyaAPvZtFlo3Pk6n+TOaXcw3h+t+yJG+MmpmiYbe4OBCD
	 qQdIt3lbROqxTnksKO9eaNBlk/WD5RGT+wmWsFDzGqgI5nkhrhJuxSEQZOY971Z0IQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819944;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vaV+zTSBWncXNLnNEndBJNOzuT1E+fau12ottgCin/E=;
	b=dVSsG1EjloF7xYh7TOaHfDffUQfVwJ8LjdkPmd6akH9cz3m7wxYYxLRVXNJqXd7+7dPL
	 6pzPDLvAFRK9Hw50UWOlgECS3ElMvXQxEyH67uTEaOym9AaBQbFPv+SVmZloH4WtB2ugV
	 xl9E31DqFdn/ooyzTRT9JA4WOzsgKj8zv9csRwe0ls8Q34NEa/jJuMhdXNVxT4+Fi6G/8
	 wX3KztS0laBCEDypF28qEMQ1MbZwZ7jTrNazIRY9xpo9UU4/zIIvbShMzU7hkShw/fHNk
	 bsA78LytEnET/mmGs9/a6XACSH3a7PY9XbUSLbkH4EXNdIBQCGMGelJwXX22FqeJd/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q06evEwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1E8606A33E;
	Wed,  9 Dec 2026 12:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q06evEwS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819944;
	b=CQMXxsKsf25I4gkiPbJ+DzK8Y2vpl8ncrpelWthP+Rk/sGPE32WecBF7CpfKVcDWE4mg
	 7JZJuSsq3lZIpsvIQggqs8M4Sh2CMQsnvVGelqgcnPmAcG97tt4r1eso+Cqq8PKr5XsGZ
	 b3eVvOSmxCEyGXsPJALR1YEistRl2oRozLF+vLUJpuiQRZOhGpNtHxha4pjGbNOYU8z0V
	 z6Co/FtwRVmOkKPsxS3sx1TzfeCIPqsjW1dc6761gl1vA/3040pIVMWnbQqS4mw9v/H0z
	 0kcPrKcK49Uq/ERSyrk8/3Rc1DAKKvgF4XmCstjCW8LNNaOdt5wneocBeovQdiJ080g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819944;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vaV+zTSBWncXNLnNEndBJNOzuT1E+fau12ottgCin/E=;
	b=MVe/Mcz9YkvLJ7+wFvTwOQHNdt3XhoymSorcGYv95KNlEf9goLbfFTTzHJ0EHsLG7VHF
	 WCPiIs8O3y04NWDbcpkauzESt+py87vreRi+TsZbhSlAAv8G1C3/q1SepyC7WiNNFz40l
	 prPxBzissKm2S2PiPPmqjEBIc0ye9cm+FO0X79qXPfkoLctT+eBXVNGWaTd77I7NP5Lpe
	 u3MjAP+2wAaYAFZulhyeJLC5VoROh3pBZSkA8CG1+j8kkZEhMSlV4Jy4rw7VrqKVzU1OX
	 OefuzsaQC3Dsl9fdOSdaVz3Rbp6m6VsyBdR3DJvanJZMDf0jV+xVtx9T7JRnRp8V9iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1BD61F00A04;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819944;
	bh=vaV+zTSBWncXNLnNEndBJNOzuT1E+fau12ottgCin/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q06evEwSIopGI3INITGuF4/6QKxfiZ5HTC2SoE5jR8y11BTXKsCoN1Cz9tg4qDtry
	 Tx97O8SyOPvG/RQHxo+azE09sZaCJF1ozLWo3AWWihnNsMCPrQWNGHuShG4Kg2hIYu
	 pPUl53eua68B+KPukLTxDSPSbCEONpc87xM/j9Ki5q2b0q85hPU/gHkc43dPkSqYvr
	 8q/lQwgz7Wl/gKghuZKoBQ8giTrFM6tDq8c1w6pow775qNLYFd0Hjv1fE1IR3SKtPJ
	 iuvFrPdPmyTSvhH8DcibDNy5mqkL+s0EaElBghA0vMd/moyloU+OoZgkMsrX5iLE39
	 UPoxq9sE7hTtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 284755192D;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:39:04 +0000
Subject: [PATCH v2 5/5] ASoC: Intel: bytcr_rt5651: Disable jack detection
 on exit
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-intel-jack-exit-v2-5-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=2841;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Y0PAFUbLLlfHFVQqikmrLHPRB/vixgKi8G5i/fxSyIg=;
 b=T7kHsVf5tAkuaSorX1mHvhI30UQ7QiRTUmBywoFgCQm6tKJE1RAYyhyz9+FzENIgZ/PY7nugV
 +Y5yplPuknCAoh60cKxpiXXaULW69XpQajkYZRjmzudjZsAdc3RKMk7
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_rt5651_init() enables jack detection on the codec with
snd_soc_component_set_jack() when a jack-detect source is configured or
an hp-detect GPIO is present. The driver clears the jack again on
suspend in the jack-detect source case, but the dai_link has no exit
callback. The ASoC core used to call set_jack(NULL) when removing a
component, until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5651 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and the hp-detect GPIO, which is devm-managed on the machine
device, have been freed.

Add an exit callback that clears the jack, under the same condition as
in byt_rt5651_init(), so the codec is only touched if jack detection
was set up. If the card goes away after a suspend, before the deferred
resume has re-enabled jack detection, this is a second set_jack(NULL),
which the previous patch makes harmless.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/intel/boards/bytcr_rt5651.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boards/bytcr_rt5651.c
index a307053fcfac..91534febd332 100644
--- a/sound/soc/intel/boards/bytcr_rt5651.c
+++ b/sound/soc/intel/boards/bytcr_rt5651.c
@@ -709,6 +709,15 @@ static int byt_rt5651_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
+	struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
+
+	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
+		snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_rt5651_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_pcm_hw_params *params)
 {
@@ -827,6 +836,7 @@ static struct snd_soc_dai_link byt_rt5651_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_rt5651_codec_fixup,
 		.init = byt_rt5651_init,
+		.exit = byt_rt5651_exit,
 		.ops = &byt_rt5651_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
 	},

-- 
2.34.1


