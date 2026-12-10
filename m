Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903191;
	b=rQy4bxkXq8Be1H0Qno5rkjL1wXeMsVAeDfTQty7u0xUjYa/P0Pa3jsgNTIRb5tlSRCDL
	 m9V3OBth76c0fRFKXVx5Yz0XlLWRV6EgcqsIvi7sKOuDUgZFVh/0Bu+iPEs8K+8cQYyGU
	 J6Iqj2cf2NaQBUOrPEPq67GYlsCOs420QnsamJ6yf8ZnLDHzt+oWG5a3kCH/Ny0iWMcqo
	 wT57gkacPBVZKiK/mKaaitIwiTfNMzTpw2jFPUSSVuWneiynLzvYVbs9mn+V0Jog1IErO
	 I4eD2z911Sq0CS9R3PtZVrToJT2tQAsi069cs+dMUSHLBulyXTu2o0D3krT+suZzM+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903191;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SyzehL0Cw3qrXxgd8W5QuAK4F1QTuySpAx6x6j/KMdw=;
	b=AKw9XfRogaDrTT7Ex130MGzeKO36MZfSlEa7+GTitX7ShRtN17yw1v4kCB0BoLnNjXK4
	 dpKIVVkv7OFLRjgxGeQOAGkiTTtKy26EtfyQGUBaeYiqxvHQPOBG6X0Tskfr+wvwgzXyQ
	 EempLrEx1Qt75bKNYdNG80ToLROvptpGC/HSb9FOKfmg0mBqmhSP3kiA93yLroKsomXB/
	 W3GALXaSsoM/9tbY/IngNofIZIpGZBZnA2g7gzROlPNvNwofFEsCTWg/Wd9BTXahq/U6M
	 U6hewPecXYVp14USinlc4Z9avrgmVwPymSa0zdKLRZN5nXBQAPgBlDOOqn6hUYvCEYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jncq7cQS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E08606A338;
	Thu, 10 Dec 2026 11:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jncq7cQS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903191;
	b=fFgfoX9eYS40bIiOb4hqMbZ4648QiVMUBO79KDYHCPHSk2xHHwimt1T8QPVNQDH2LwC6
	 B2KU3bbdKO3WvWNX3VSGSY+FbWHQGJcKGPVE1P+lPatI/NeNny8NBlbqzxvysFItGLq+9
	 kZcz4X0jWMD7Zn7ZFd9Q0LLRWELbKcBb60wgQZLluNihOdjfIKuVeBQwid51jnZrsoR+q
	 Lk3filoc/EZiBhcPKNjxKILAVONYPZ21iRuERq9ufDg421s9kColQncf0z9ASbyVTjJ48
	 oYGWItmNSOVLZL4hnaAMr73fgB0sNJGlXYJ97wz8Vuvvbsk9mIj88GjD5tdUmmErnNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903191;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SyzehL0Cw3qrXxgd8W5QuAK4F1QTuySpAx6x6j/KMdw=;
	b=pd4L8YCLvQq5AsyKqkrjx+Dn/t2U9qzZ2b+Ie7SpIaXMuWjFUnWgiSsADzNM7yv/B7Hv
	 9idYE0HSykSDp3SEI8iEI+I6uCEIkGnFQj1IFk+6KCEZa6MPr+W0AF6AYDgpbzGI+6051
	 5CnR8jh74uvcElH2fEf/QDLTbddm6ZqAwGteYFpnAWEos4VDpdQTbITMhFVU3PMKk8OKY
	 89uQZTnoZKiT0HRRBODJYgKklVMUeuu/OgSh76E1O15E/2W4hrPmh0fSrOMIjphNbJn5j
	 HrgMJY7Qk0NKGLsYY6M6jebBq1sAIiYeS2e9eDqoTjs+OQpF614iwykTlCgqPepsclg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54CC31F00A07;
	Thu, 10 Dec 2026 11:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903190;
	bh=SyzehL0Cw3qrXxgd8W5QuAK4F1QTuySpAx6x6j/KMdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jncq7cQS0bLlxIGXm72co88aGXYYY/RwbODUslmce4JA0x2TS1Zphwl6wkGEhL2mR
	 V/FMCDqXuCpCo11zCidJ1UU261D0A5ETltqJK2YsoSWbTaLusN7w5S3gaanavlAyoM
	 cAl02O924onjAVeVFVNcRCKJSh1xOjwH0XNIJ1Itu+pgHufbjGyVq7tq9HJophOBfA
	 qRTRz2dDbizKXzdSDRv6S4gB3oe0JtQ5QIe2eMkZVu5P3SsnkbD/+36bp/gCjkGsU3
	 MKCQ3Wn7S64h9Q7H+f84CMycuqRP232RVKiQRqczg2mesiznj1uR/Zq0BWcsnXICFH
	 LwL4gelqU09yQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCEBA51FBD;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 14:46:21 +0300
Subject: [PATCH 3/3] ASoC: tlv320aic32x4: Add MAL/MAR analog bypass mixer
 controls and DAPM routes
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
Message-Id: <20261210-tlv320aic32x4-fixes-v1-3-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903186; l=6090;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=+zJOhsUm+0HHVZXjZyAw0O8Hm/D82wHqejNW/iphgn8=;
 b=MbfHDNaVusEgYwJCU0etpvWuicU4JrvC8SAc3DQ4bfCSwKqqBwozUWG988gYTxMsfY8Kh45oj
 TucodTBf4D4BGK3cLdIGC4wk5xP1qWI1lC2Fv1FniCz+VoZsOS1JLV4
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru
Content-Transfer-Encoding: 7bit

From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>

Add register definitions, volume controls, and DAPM power/routing paths
for the analog bypass mixer amplifiers (MAL/MAR) and IN1-to-HP
attenuation controls.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 sound/soc/codecs/tlv320aic32x4.c | 33 +++++++++++++++++++++++++++++----
 sound/soc/codecs/tlv320aic32x4.h |  4 ++++
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4.c b/sound/soc/codecs/tlv320aic32x4.c
index 098a6ef63e5e..2e942a74c020 100644
--- a/sound/soc/codecs/tlv320aic32x4.c
+++ b/sound/soc/codecs/tlv320aic32x4.c
@@ -292,6 +292,11 @@ static const struct snd_kcontrol_new aic32x4_snd_controls[] = {
 	SOC_DOUBLE_R_TLV("PGA Level Volume", AIC32X4_LMICPGAVOL,
 			 AIC32X4_RMICPGAVOL, 0, 0x5f, 0, tlv_step_0_5),
 
+	SOC_DOUBLE_R("IN1 to HP volume", AIC32X4_IN1HPVOLL,
+		     AIC32X4_IN1HPVOLR, 0, 0x72, 1),
+	SOC_DOUBLE_R("MIXAMP volume", AIC32X4_MIXAMPVOLL,
+		     AIC32X4_MIXAMPVOLR, 0, 0x28, 1),
+
 	SOC_SINGLE("Auto-mute Switch", AIC32X4_DACMUTE, 4, 7, 0),
 
 	SOC_SINGLE("AGC Left Switch", AIC32X4_LAGC1, 7, 1, 0),
@@ -310,19 +315,26 @@ static const struct snd_kcontrol_new aic32x4_snd_controls[] = {
 static const struct snd_kcontrol_new hpl_output_mixer_controls[] = {
 	SOC_DAPM_SINGLE("L_DAC Switch", AIC32X4_HPLROUTE, 3, 1, 0),
 	SOC_DAPM_SINGLE("IN1_L Switch", AIC32X4_HPLROUTE, 2, 1, 0),
+	SOC_DAPM_SINGLE("MAL Switch",   AIC32X4_HPLROUTE, 1, 1, 0),
+	SOC_DAPM_SINGLE("MAR Switch",   AIC32X4_HPLROUTE, 0, 1, 0),
 };
 
 static const struct snd_kcontrol_new hpr_output_mixer_controls[] = {
+	SOC_DAPM_SINGLE("L_DAC Switch", AIC32X4_HPRROUTE, 4, 1, 0),
 	SOC_DAPM_SINGLE("R_DAC Switch", AIC32X4_HPRROUTE, 3, 1, 0),
 	SOC_DAPM_SINGLE("IN1_R Switch", AIC32X4_HPRROUTE, 2, 1, 0),
+	SOC_DAPM_SINGLE("MAR Switch",   AIC32X4_HPRROUTE, 1, 1, 0),
 };
 
 static const struct snd_kcontrol_new lol_output_mixer_controls[] = {
+	SOC_DAPM_SINGLE("R_DAC Switch", AIC32X4_LOLROUTE, 4, 1, 0),
 	SOC_DAPM_SINGLE("L_DAC Switch", AIC32X4_LOLROUTE, 3, 1, 0),
+	SOC_DAPM_SINGLE("MAL Switch",   AIC32X4_LOLROUTE, 1, 1, 0),
 };
 
 static const struct snd_kcontrol_new lor_output_mixer_controls[] = {
 	SOC_DAPM_SINGLE("R_DAC Switch", AIC32X4_LORROUTE, 3, 1, 0),
+	SOC_DAPM_SINGLE("MAR Switch",   AIC32X4_LORROUTE, 1, 1, 0),
 };
 
 static const char * const resistor_text[] = {
@@ -407,24 +419,26 @@ static const struct snd_kcontrol_new in3l_to_rmixer_controls[] = {
 static const struct snd_soc_dapm_widget aic32x4_dapm_widgets[] = {
 	SND_SOC_DAPM_DAC("Left DAC", "Left Playback", AIC32X4_DACSETUP, 7, 0),
 	SND_SOC_DAPM_MIXER("HPL Output Mixer", SND_SOC_NOPM, 0, 0,
-			   &hpl_output_mixer_controls[0],
+			   hpl_output_mixer_controls,
 			   ARRAY_SIZE(hpl_output_mixer_controls)),
 	SND_SOC_DAPM_PGA("HPL Power", AIC32X4_OUTPWRCTL, 5, 0, NULL, 0),
 
 	SND_SOC_DAPM_MIXER("LOL Output Mixer", SND_SOC_NOPM, 0, 0,
-			   &lol_output_mixer_controls[0],
+			   lol_output_mixer_controls,
 			   ARRAY_SIZE(lol_output_mixer_controls)),
 	SND_SOC_DAPM_PGA("LOL Power", AIC32X4_OUTPWRCTL, 3, 0, NULL, 0),
+	SND_SOC_DAPM_PGA("MAL Power", AIC32X4_OUTPWRCTL, 1, 0, NULL, 0),
 
 	SND_SOC_DAPM_DAC("Right DAC", "Right Playback", AIC32X4_DACSETUP, 6, 0),
 	SND_SOC_DAPM_MIXER("HPR Output Mixer", SND_SOC_NOPM, 0, 0,
-			   &hpr_output_mixer_controls[0],
+			   hpr_output_mixer_controls,
 			   ARRAY_SIZE(hpr_output_mixer_controls)),
 	SND_SOC_DAPM_PGA("HPR Power", AIC32X4_OUTPWRCTL, 4, 0, NULL, 0),
 	SND_SOC_DAPM_MIXER("LOR Output Mixer", SND_SOC_NOPM, 0, 0,
-			   &lor_output_mixer_controls[0],
+			   lor_output_mixer_controls,
 			   ARRAY_SIZE(lor_output_mixer_controls)),
 	SND_SOC_DAPM_PGA("LOR Power", AIC32X4_OUTPWRCTL, 2, 0, NULL, 0),
+	SND_SOC_DAPM_PGA("MAR Power", AIC32X4_OUTPWRCTL, 0, 0, NULL, 0),
 
 	SND_SOC_DAPM_ADC("Right ADC", "Right Capture", AIC32X4_ADCSETUP, 6, 0),
 	SND_SOC_DAPM_MUX("IN1_R to Right Mixer Positive Resistor", SND_SOC_NOPM, 0, 0,
@@ -478,26 +492,37 @@ static const struct snd_soc_dapm_widget aic32x4_dapm_widgets[] = {
 };
 
 static const struct snd_soc_dapm_route aic32x4_dapm_routes[] = {
+	/* Analog Bypass (MAL/MAR) */
+	{"MAL Power", NULL, "IN1_L"},
+	{"MAR Power", NULL, "IN1_R"},
+
 	/* Left Output */
 	{"HPL Output Mixer", "L_DAC Switch", "Left DAC"},
 	{"HPL Output Mixer", "IN1_L Switch", "IN1_L"},
+	{"HPL Output Mixer", "MAL Switch", "MAL Power"},
+	{"HPL Output Mixer", "MAR Switch", "MAR Power"},
 
 	{"HPL Power", NULL, "HPL Output Mixer"},
 	{"HPL", NULL, "HPL Power"},
 
+	{"LOL Output Mixer", "R_DAC Switch", "Right DAC"},
 	{"LOL Output Mixer", "L_DAC Switch", "Left DAC"},
+	{"LOL Output Mixer", "MAL Switch", "MAL Power"},
 
 	{"LOL Power", NULL, "LOL Output Mixer"},
 	{"LOL", NULL, "LOL Power"},
 
 	/* Right Output */
+	{"HPR Output Mixer", "L_DAC Switch", "Left DAC"},
 	{"HPR Output Mixer", "R_DAC Switch", "Right DAC"},
 	{"HPR Output Mixer", "IN1_R Switch", "IN1_R"},
+	{"HPR Output Mixer", "MAR Switch", "MAR Power"},
 
 	{"HPR Power", NULL, "HPR Output Mixer"},
 	{"HPR", NULL, "HPR Power"},
 
 	{"LOR Output Mixer", "R_DAC Switch", "Right DAC"},
+	{"LOR Output Mixer", "MAR Switch", "MAR Power"},
 
 	{"LOR Power", NULL, "LOR Output Mixer"},
 	{"LOR", NULL, "LOR Power"},
diff --git a/sound/soc/codecs/tlv320aic32x4.h b/sound/soc/codecs/tlv320aic32x4.h
index d0c2e1002e99..4cff80c43ab6 100644
--- a/sound/soc/codecs/tlv320aic32x4.h
+++ b/sound/soc/codecs/tlv320aic32x4.h
@@ -94,6 +94,10 @@ int aic32x4_register_clocks(struct device *dev, const char *mclk_name);
 #define	AIC32X4_LOLGAIN		AIC32X4_REG(1, 18)
 #define	AIC32X4_LORGAIN		AIC32X4_REG(1, 19)
 #define AIC32X4_HEADSTART	AIC32X4_REG(1, 20)
+#define AIC32X4_IN1HPVOLL	AIC32X4_REG(1, 22)
+#define AIC32X4_IN1HPVOLR	AIC32X4_REG(1, 23)
+#define AIC32X4_MIXAMPVOLL	AIC32X4_REG(1, 24)
+#define AIC32X4_MIXAMPVOLR	AIC32X4_REG(1, 25)
 #define TAS2505_HPVOL		AIC32X4_REG(1, 22)
 #define TAS2505_SPK		AIC32X4_REG(1, 45)
 #define TAS2505_SPKVOL1		AIC32X4_REG(1, 46)

-- 
2.53.0


