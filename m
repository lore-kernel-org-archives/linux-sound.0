Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889300;
	b=wUyV180hD2LGRVrE2R75FpoBJWgejDEoqY9M3bSJC/bzPo/JjV1GMh382L5MMgs7oh3h
	 yDDTz+H1ZoOmujSHd14FbfvbwGrLmhHc7ZkY/pDjWCXmGmGZFziiuPIDypvswW/gadVb2
	 5/OSrp+M8XEsK2Tm+Mdei9T0+gZH27JBuIDttSUxKZTZiyhViADBPDIqHwM0cm61iSyVz
	 ZYYvIH8cH55j9E1OtxvQu1/CADva5zdv61aPex1qvGHceLkpkL/nmBYVvzg89/8As6Bem
	 goxfCC+hny+Un6rjsTxG8B5N1DulbTbui6xr1h6wAOVYrNsREkz49B5JG9q0VX5VlwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=judgQgD1Zu+k64ATrT9ZkLzdgnDqFwP0eh2eINL2muY=;
	b=KAHJg6hHuzEgE977gVfnnCQRobWoy2Ntgky0JJqLM1+iW+3tpYcRPZgIvpluJAcdbxb8
	 MyrzQKyYGQo/pZhWG9qLPkquKRwJrUFwlMlsO0QdeaXVCS0tl5iw6vM641b8a+Xf7U8Hr
	 MR6Idw65ugTjPTkQJhk58yHvWJKwIbSmC2hHcy4RRffWxcGnWom4S6xsb1lkvH0IKajDD
	 bWBJI4Dty+s+hwzGNPq34PlsSLK7XHPJvpMmgn8KaIPcOW4jSe73lzMJKSdSsYPupMbeV
	 b5kMnYJCEFCskrVnT9GTMhkjIao0bMFOJkEJG1wqkcOVYUVnrxdAr7d50a39CJ+eIKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBBr6BXu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545B9606A31A;
	Thu, 10 Dec 2026 07:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBBr6BXu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889300;
	b=meNbOqjvjUqCbj0HTbb6O7uDqq4fi5biZdqiZDAdb/EwiLXOq/I5PXpcXtq6WaAhcmvm
	 /ONB6mxdkelYR2DCJcgXZsoTfqOahcPU/fQz/xZ9RcELEoDDXElj3bqlD727bX/I1m4DM
	 19eWuhouHNKdhiV/AJv+V/V+2EjqppfVkapkC5kQX0fwEThphscTi5IRA4cDNUYeqm/Md
	 GkKQ5x8OiuejNiIzltN/7yU3AO0HD4pZEc52DvRpXSUsxg/HAOIioV5vM1z8THezCev3B
	 aAvFnnlm++In5ERxedoj5IoY/mD73Qi4A1gvL8HGw84YXLlXgqFHzjgLmAv5Qh0Yn0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=judgQgD1Zu+k64ATrT9ZkLzdgnDqFwP0eh2eINL2muY=;
	b=eoJhZGt/RfBM83sMPrnvOwfH630tdakEf0as5BlEd4sexdvHKn3HdTq9KNv57f1SHnfL
	 EyCr4d0FtZRc/cYOH2n8FBB1n1CrN7lZl+4mjVNkp7PmuxAaGlqWN25Yy0zOzZ5dlN1sQ
	 iQdH3YI3UZY3KjJ8uZG7VITHLiSFGAm2z3Wd/1xV54Ki7liw1YIW1Q2O2eichaUNJXoan
	 TC1Zervw8PqoMIz4hLZIddBzYu6lNevjeu3DM/2RVV9LLNndQZNaAEULt6dRdyl5C2LqW
	 DGXvIm6LlhM2cB+kaj/5Re9ogTX1UHWBcLa5OP/myJ8hTD19G1cZQddp4JfC4IqfosA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AACD51F00936;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889300;
	bh=judgQgD1Zu+k64ATrT9ZkLzdgnDqFwP0eh2eINL2muY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aBBr6BXuwStH+vAdwhoaIJcjZTuQLvDXCffg+oHOLwL3cTQ1zbBvtaBS/bhPUlEU5
	 AxT+HlgDEqQJy0+iH1LV0O3UWbrCnZ+Lwuz5cxQhpBygYZtRtZoldby2AW0uCRr/oG
	 5n4+RL095WkF+NKEvlJ1hin0MjhgayLN+dQkRVROMRCuhJHRBkykJWROuxq7spi29E
	 3PvXSCzZQrXUxgYKRf2ZROtQxxxr7e80Iwb8Kc7l7AePo7zyd4UjevgYkpkeI7aRyO
	 THOszcf4RvqdEKx07VKzZFXJEnfWpE2tKeGvELnE1jSsBt+nAASs4hsSpY9ho4osSo
	 W4GTyzLPTSzhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 377BA51E89;
	Thu, 10 Dec 2026 07:54:59 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 08:54:58 +0100
Subject: [PATCH 1/2] ASoC: qcom: apq8016_sbc: only set default MCLK on
 internal codec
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
Message-Id: <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Stephan Gerhold <stephan@gerhold.net>, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889298; l=1794;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=esUX/GLCTyB5jI0q2evzJe+e1wvrvNuuVopmhn3OWFk=;
 b=2GLeM3fEp5epkaGIBCFCskJ9QXatsTks5aq66oYqtCRzusLPiBWuv6wIxy7Is5+jDo3oMSXQj
 /ErWLLxG/95AV2WZV0XILlLbotLwX3qAeXKwh05PLQ7UKq512uE2iv0
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

apq8016_dai_init() currently calls snd_soc_component_set_sysclk()
with DEFAULT_MCLK_RATE (9.6 MHz) on every codec DAI in the card,
which only succeeds on the internal WCD digital codec and fails
with -EINVAL when an external codec implementing .set_sysclk
(such as cirrus,cs35l35) is attached. Scope the default 9.6 MHz
MCLK configuration to "qcom,msm8916-wcd-digital-codec".

Keeping snd_soc_component_set_jack() unconditional for all codec
DAIs in the loop preserves the existing jack setup behaviour for
both internal and external codecs.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/qcom/apq8016_sbc.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index c12b699f9..74eeb77dc 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -130,11 +130,15 @@ static int apq8016_dai_init(struct snd_soc_pcm_runtime *rtd, int mi2s)
 
 		component = codec_dai->component;
 		/* Set default mclk for internal codec */
-		rval = snd_soc_component_set_sysclk(component, 0, 0, DEFAULT_MCLK_RATE,
-				       SND_SOC_CLOCK_IN);
-		if (rval != 0 && rval != -ENOTSUPP) {
-			dev_warn(card->dev, "Failed to set mclk: %d\n", rval);
-			return rval;
+		if (of_device_is_compatible(component->dev->of_node,
+					    "qcom,msm8916-wcd-digital-codec")) {
+			rval = snd_soc_component_set_sysclk(component, 0, 0,
+							    DEFAULT_MCLK_RATE,
+							    SND_SOC_CLOCK_IN);
+			if (rval != 0 && rval != -ENOTSUPP) {
+				dev_warn(card->dev, "Failed to set mclk: %d\n", rval);
+				return rval;
+			}
 		}
 		rval = snd_soc_component_set_jack(component, &pdata->jack, NULL);
 		if (rval != 0 && rval != -ENOTSUPP) {

-- 
2.56.1


