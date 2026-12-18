Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797577323;
	b=UBWuHNPvuZWgjLUYOuIYcJd6aEmLBjEIg/EBZQm86ExGIsEAxCcwoIxUw+9g5M9AxVOi
	 4lY0hP/i5zuElYrD71EYW3e2gNTiXf8spq6HtsO3J1Y7tqXF53aPMzXmjscrY27ZMvlZh
	 Qi85EwFPuBMmqN0i5gkzHt8N9Zd16FXrHdhWpw51Pm2v62rJjRF/nhVSmg5vlnbUybVSy
	 DUe8twBjcvvhe5o2vswKAcFwXmLFQ6DMMPHh4rCiivbmrFKeFMg5ejtKGsNpIs9s9rMEo
	 VhA8KOIHj3SIct9LfkvvsSZ/NER+bs84Z/5fAgBWuJHBlynETtOj5oWQJN0lEG2sjxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577323;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v6jEy+kf5jRLlKiAMCFuXjw9954Unk5jDj4wkB6zBM0=;
	b=pQxRsIWbeyVsjjTnldixMR7NaxQ9TykGQZ5m/58v0+KHwvJx47g4v15QFffPZgi5KLRl
	 W1LODhPvxwmBiL4oP0BvwBSFjgDaj5xmEHR3UziiLw4mCHn0w4iBVNYOsGWkopgdLjxBM
	 AHrRJgDpYGH8fib7r5wr9JSiCbBSgzXNn9U6gO68WlNZQ0kSJHBZzzofjkNHFlJ+7iaKQ
	 jU7xF3nDkbGfIu0DIDJn7vh4tA/4uyP4Cd3uKLR7FoXBFP1vpqGroTDjPGWq7cll87wLN
	 cWjfIl7T6R08986CJOZ7RO8kKeouD3w69ZRkylAF7+LPIwNv+e1CJjAlZWftvMM7g8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7ZJzmga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1BC606A32F
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 07:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7ZJzmga
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797577322;
	b=F/jlSeM7mpNJpvFq8ManFEAfWLb79OCJiwn6nWXNT6NwdE5HhIcQousp3L8N0n0/0dFN
	 6zw544FKW7+8nxQLmzeO8ltq+4+pmNMUkIxgQZub1abf0rwjGDBIkH5Kye2AzAyJAt80y
	 zck7heBbhevlDjARmINm/uvgfyJgkbI8s4YueZASWwMRjARc23S2/LNDo5GO3S9GPB2G7
	 Sqva3JXEnnBvgiC1uRPooBoKiSUAB1wqOE8WRifOEqY0Ec2BePApJykKOC5u57rtlQRKA
	 OcWPa9hSU5HrRXEf/QWiRjcoh/qflgT15PS2jTLO3j6sFqoINX3ioXh3YftJqaQNMIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797577322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v6jEy+kf5jRLlKiAMCFuXjw9954Unk5jDj4wkB6zBM0=;
	b=Zh+QtaaYlumVRk5R3B97rZtbvAsECuWjBG/wcrDBFPILhCNb4v+vHo+hEtdkp8h79Vtn
	 Tlr3gFjKkp0awKwIucG/eSl4zW0bHA/UHVwJjWwHOWMwUsf+L2Mp8O9LhpyotoiPjxxZp
	 LdoPgjmOYEUCxV8UXlXWpwCTo9KQnAfnXm6J9W+p8mJ1tFEh6q8oKFTlWzi5EI95ADbya
	 jxeESodHtfwHQUtDBFFvxDrc5L99xWNEudFu7HsJvV943DBZgOse8iLNeoCaWU3eOtPx4
	 70aAKJCbu7RIcntw6z9Uv35bu0Dg0QuZtFWUNDN9MLldljWoRjxa+/mImJ/PW447XiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56ED31F000DE;
	Fri, 18 Dec 2026 07:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577322;
	bh=v6jEy+kf5jRLlKiAMCFuXjw9954Unk5jDj4wkB6zBM0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k7ZJzmgaUk43NRj6oRhPJutRcUrpbqwlRmzU/xbeuDbvhYPS2wDd4oR+1Lq55pqQl
	 6BI1fU3kcVEMazQ4W2NYdpSOP89FtFKytAbgSI2K5/xk0bMLS76mea276A+jbwYVHM
	 tGcW+ykAkaKg8nzQaqJz1JkHWpkhdqIlGy2NZyFRcrvf6ccHE1KmNO5xGT7KzNLaUj
	 DrYDXwUrK3eCxqXpkthQ23lTLCQlwp6mJbk5H9wrSxXhg36JcL1qbRopkXn4c9xIOa
	 MaPM4UFypiivBxGfVIU+iFndO05vS+BUGgXoNE83Pw59GWUSbTpXMHBB2sAnL9UU9o
	 yL0xQlowcKEGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0DE2411AF;
	Fri, 18 Dec 2026 07:02:01 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 08:02:01 +0100
Subject: [PATCH] ASoC: cs35l35: Replace static rate constraint with
 SNDRV_PCM_RATE_* mask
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
Message-Id: <20261218-b4-cs35l35-static-rates-v1-1-ea7192ad91aa@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2cDaOpn+iviQZtFVtEpSRRj7d
 1t9PJd7zgImmsTg0C2g8k6WHrmC23TAM+WLYJoqg+/9znk3YtwiWxhuYUArVBKjUhFDL+z2HKa
 ReoJqP1XO6fMrH09/tle8CpeWa49IJhiVMs9tupMVUVjXL+tLOBGUAAAA
X-Change-ID: 20261218-b4-cs35l35-static-rates-2ec19c3d8a0a
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797577320; l=4708;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=c4xGbEZ/yq1q0o13rr+0HdrgSqrpDLk8NGBT/+6qLgA=;
 b=soDm7EPutqcK6bH7oxqRLfhJBr7AI/eEuSlMUR+xtEXVx2eUNCJbtAyc9NDyXX79t7G7j/OLB
 eDM71fudcyNCAT1G9pd6tN2Tpu75nPF0TTybCvOT9Gft8WOxyNx/5cL
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

The cs35l35 driver declares SNDRV_PCM_RATE_KNOT on its DAI streams and
registers static snd_pcm_hw_constraint_list rate tables in
cs35l35_pcm_startup() and cs35l35_pdm_startup(). Neither rate list is
ever modified at runtime.

In DPCM setups where the backend runs at a fixed rate via
be_hw_params_fixup (such as 48 kHz) while a frontend (such as an 8 kHz
voice call DAI) has dpcm_merged_rate == 0, calling
snd_pcm_hw_constraint_list() in the backend's startup() callback
mutates the shared fe_substream->runtime and rejects the frontend's
8 kHz rate.

Replace SNDRV_PCM_RATE_KNOT and the startup() hw_constraint_list calls
with static CS35L35_RATES and CS35L35_PDM_RATES SNDRV_PCM_RATE_*
bitmasks on cs35l35_dai[]. Non-DPCM links and DPCM links with
dpcm_merged_rate == 1 still enforce the exact same rate masks via
snd_soc_runtime_calc_hw() / dpcm_runtime_setup_be_rate().

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/codecs/cs35l35.c | 37 +++----------------------------------
 sound/soc/codecs/cs35l35.h |  4 ++++
 2 files changed, 7 insertions(+), 34 deletions(-)

diff --git a/sound/soc/codecs/cs35l35.c b/sound/soc/codecs/cs35l35.c
index 33b6bca40..d79edb7f3 100644
--- a/sound/soc/codecs/cs35l35.c
+++ b/sound/soc/codecs/cs35l35.c
@@ -588,27 +588,12 @@ static int cs35l35_hw_params(struct snd_pcm_substream *substream,
 	return ret;
 }
 
-static const unsigned int cs35l35_src_rates[] = {
-	44100, 48000, 88200, 96000, 176400, 192000
-};
-
-static const struct snd_pcm_hw_constraint_list cs35l35_constraints = {
-	.count  = ARRAY_SIZE(cs35l35_src_rates),
-	.list   = cs35l35_src_rates,
-};
-
 static int cs35l35_pcm_startup(struct snd_pcm_substream *substream,
 			       struct snd_soc_dai *dai)
 {
 	struct snd_soc_component *component = dai->component;
 	struct cs35l35_private *cs35l35 = snd_soc_component_get_drvdata(component);
 
-	if (!substream->runtime)
-		return 0;
-
-	snd_pcm_hw_constraint_list(substream->runtime, 0,
-				SNDRV_PCM_HW_PARAM_RATE, &cs35l35_constraints);
-
 	regmap_update_bits(cs35l35->regmap, CS35L35_AMP_INP_DRV_CTL,
 					CS35L35_PDM_MODE_MASK,
 					0 << CS35L35_PDM_MODE_SHIFT);
@@ -616,28 +601,12 @@ static int cs35l35_pcm_startup(struct snd_pcm_substream *substream,
 	return 0;
 }
 
-static const unsigned int cs35l35_pdm_rates[] = {
-	44100, 48000, 88200, 96000
-};
-
-static const struct snd_pcm_hw_constraint_list cs35l35_pdm_constraints = {
-	.count  = ARRAY_SIZE(cs35l35_pdm_rates),
-	.list   = cs35l35_pdm_rates,
-};
-
 static int cs35l35_pdm_startup(struct snd_pcm_substream *substream,
 			       struct snd_soc_dai *dai)
 {
 	struct snd_soc_component *component = dai->component;
 	struct cs35l35_private *cs35l35 = snd_soc_component_get_drvdata(component);
 
-	if (!substream->runtime)
-		return 0;
-
-	snd_pcm_hw_constraint_list(substream->runtime, 0,
-				SNDRV_PCM_HW_PARAM_RATE,
-				&cs35l35_pdm_constraints);
-
 	regmap_update_bits(cs35l35->regmap, CS35L35_AMP_INP_DRV_CTL,
 					CS35L35_PDM_MODE_MASK,
 					1 << CS35L35_PDM_MODE_SHIFT);
@@ -685,14 +654,14 @@ static struct snd_soc_dai_driver cs35l35_dai[] = {
 			.stream_name = "AMP Playback",
 			.channels_min = 1,
 			.channels_max = 8,
-			.rates = SNDRV_PCM_RATE_KNOT,
+			.rates = CS35L35_RATES,
 			.formats = CS35L35_FORMATS,
 		},
 		.capture = {
 			.stream_name = "AMP Capture",
 			.channels_min = 1,
 			.channels_max = 8,
-			.rates = SNDRV_PCM_RATE_KNOT,
+			.rates = CS35L35_RATES,
 			.formats = CS35L35_FORMATS,
 		},
 		.ops = &cs35l35_ops,
@@ -705,7 +674,7 @@ static struct snd_soc_dai_driver cs35l35_dai[] = {
 			.stream_name = "PDM Playback",
 			.channels_min = 1,
 			.channels_max = 2,
-			.rates = SNDRV_PCM_RATE_KNOT,
+			.rates = CS35L35_PDM_RATES,
 			.formats = CS35L35_FORMATS,
 		},
 		.ops = &cs35l35_pdm_ops,
diff --git a/sound/soc/codecs/cs35l35.h b/sound/soc/codecs/cs35l35.h
index 5e4509f41..20719914f 100644
--- a/sound/soc/codecs/cs35l35.h
+++ b/sound/soc/codecs/cs35l35.h
@@ -270,6 +270,10 @@
 #define CS35L35_VMON_OVFL		0x08
 #define CS35L35_IMON_OVFL		0x04
 
+#define CS35L35_PDM_RATES (SNDRV_PCM_RATE_44100 | SNDRV_PCM_RATE_48000 | \
+			   SNDRV_PCM_RATE_88200 | SNDRV_PCM_RATE_96000)
+#define CS35L35_RATES (CS35L35_PDM_RATES | SNDRV_PCM_RATE_176400 | \
+		       SNDRV_PCM_RATE_192000)
 #define CS35L35_FORMATS (SNDRV_PCM_FMTBIT_U8 | SNDRV_PCM_FMTBIT_S16_LE | \
 			SNDRV_PCM_FMTBIT_S24_LE | SNDRV_PCM_FMTBIT_S32_LE)
 

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261218-b4-cs35l35-static-rates-2ec19c3d8a0a

Best regards,
--  
Devon Openheim <devopenm@proton.me>


