Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152988;
	b=io4fo4GIyBQVSOgvL7XBrMDFWXPdQseBZpkmygmh+/nKvqOcSpRXCfIbZgRwXJNTm7x8
	 WNE9JNQsozYcEVl8zJ5QXkMpEHfS6vU9Bct6B4OKHIUe1TrSa3iBtSNGIbtYa7gt3Vyus
	 EuifLi2VFhrvCPARF7z2YX1JzjrU7bpLIl/K9OzC1kp6CihV6yCj19vEV1dSyQ5cq0olb
	 oGqCoBUqiD3YA0bpPqTY2bO6XKDzSHsdE8k6aKpsr0/AGMcaSpPtuVX8cES36RDwc06/+
	 XH3LlGULRivTIogVUW5zDMuKDvAmOuzxi6HbZ7zCpmzrDVXaAnVgwEgYP0JChOX76dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J27d8KbTL2BRmVLODQEc3RnwGVXxch3wn7a3Uv4C13s=;
	b=jYwD7sKvKmQPi0VvpVxfNLifs37ehCkzfDX75LoQ5Rf2ug03CmJ2lAEibv+WNRmdPnbc
	 6dnYEJzEFuIVs2Dgkd8o5d7CfVLkcR5cAhG9CHkfcAWouZfb44xU0fTT3G0uKoFLdn7Yw
	 XAxjLojZrQpW2+71P6ItFWUCR1XwtAoBvIcffgIMM4nVlHdMjuukcA4UiAo2bklpDM9VX
	 0rHECjx9lf6DlV5OLR88DW1t1BICVZumXmwZ+eltAkHst2CzkBCwAlL8gubcDOKhngPsp
	 1uML/A6Yd9q61X1/HAEagOL7I7xaRDENdcEwSLNnBKdDDAg/1cZ5eVDhxrjfKP44NFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuUSyq0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011FD606A329
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuUSyq0j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152987;
	b=lFJYuebmYlzcfa2zHEw/rxRFQIiShOXkWTNuIK+l+k5AkwwPAyzDljq7a2gVLwk/mT8j
	 aBtHpNpOBLI3cAn6O5fU5kSNlVRCsCc9T5b4fedpy67weqAX8kQS5rQG789gbKmbAjZUW
	 9wI0WRvlmR4LdTqbQX0he8ni6w/RaGDyRX1hWcK9ZpQtTbLxSLizWCYWZtk7us4O56XnC
	 ifRdTDqfN3dY55Tt4ibvrrHBSM2VTYYn+gmPCsnT1kpTNibx+FcANOZNQ2VD+FajwvX8H
	 nLuuO4tjOUfeNM8ZJCpWGrlVwGGbIm9sITzAlPgh1sDgKZWNtyO/U4V1kLb0tm8iX+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152987;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J27d8KbTL2BRmVLODQEc3RnwGVXxch3wn7a3Uv4C13s=;
	b=u5MADiEfXbiJRrxKj1o0d89JXi8UY/iaZIQ/PYao2WkkGLZp49BlqRgIMZSmgN3uYpak
	 esQEZ5soEZuFwiFrRNVBIjT5QiMz93NQYP8RRDEZtQEJ5zhZwDbXtVmW8iOJTGqMEvCyi
	 osM/wpyjyxU3IgEhJrwk1Zgr03UtZ/pe9mb0GxJTdRE6msut2ViiRsLyB9+uw6XVXMSrt
	 h39nsZVxQi5c+79JMOuDRKrY6ERBcjIrB2KlsKJT+FkXMt2zao0GqcQ3U/qjaoOvd17bw
	 vXeVp9e7oQzIcHL+0FWqHLQV0ZrFRTax5OkF4qWrU3k+FvbMorxAg3fjNFBZtK9w40g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7BA01F000C1;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152987;
	bh=J27d8KbTL2BRmVLODQEc3RnwGVXxch3wn7a3Uv4C13s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BuUSyq0jeLrPIMgAzAgKXsI6TG6uqE+vFf1VV06g5OmAVWFf8XWaOswzvWuT0ih2r
	 7EJScvHDKYII9ERu8jQJAnSXlk6zaZtaUopBhOgfZOhih62T+ar+VTnx/iWlUW+srr
	 ExusGeW/bfggUgOwnjxcmrkO5I/gH6xbgxqqhwPe1YJE3LCknL3e0MyafXsLHuxEyA
	 Lbb6JKXzjpKoz+ZR1Q2YgCyrXqZ65hCiwiODPLfqy6XbRjiWkHN2jX42etfKGZBCP5
	 0ytt0xoRHLMzlHCBo5afy91MD1panCVj5ea/9CXGqVlV2bqNE6ImBP2JDqcSzZllb9
	 +wgVl7AgA5Ang==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33BFE4EFD1;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:22:52 +0400
Subject: [PATCH 2/3] ASoC: codecs: es8375: Disable core supplies on unbind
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
Message-Id: <20261201-s2p-asoc-es-v1-2-a628a12e89ad@mbzuai.ac.ae>
References: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, Zhang Yi <zhangyi@everest-semi.com>, 
 David Yang <yangxiaohua@everest-semi.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152973; l=1898;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=7tWVoxCFyTLAzaafC73HUICIfYvS9ndetDbZJNLhfZU=;
 b=WrFV4zLbAjI+QqrFGrcr4UupGD7IH2ZMws6EZ0cuuqpouJpILeWhO9QZQjbprBvlvzmTPbwvu
 ur+kC3b7IO0DnVBj4Egd242xNf7w0mROxOZG+quR07trl3dVL+xTIml
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

es8375_read_device_properities() enables the vddd and vdda supplies and
only es8375_i2c_shutdown() disables them. The driver has no remove
callback, so the supplies are still enabled when the i2c device is
unbound or when devm_snd_soc_register_component() fails in probe. The
devres release of devm_regulator_bulk_get() then puts regulators that
are still enabled and hits the WARN_ON() in _regulator_put().

Add a devres action that disables the supplies. It is registered before
the component, so it runs after the component is unregistered and
before the regulators are put.

The mclk enable is not touched. es8375_set_bias_level() drops it on the
first transition to SND_SOC_BIAS_STANDBY after a card is bound, so a
disable on unbind would not be balanced.

Fixes: de2b3119f9f7 ("ASoC: codecs: add support for ES8375")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/es8375.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/es8375.c b/sound/soc/codecs/es8375.c
index 7bb6c8d3a778..14361e5fcab5 100644
--- a/sound/soc/codecs/es8375.c
+++ b/sound/soc/codecs/es8375.c
@@ -662,6 +662,13 @@ static struct snd_soc_component_driver es8375_codec_driver = {
 	.suspend_bias_off = 1,
 };
 
+static void es8375_disable_supplies(void *data)
+{
+	struct es8375_priv *es8375 = data;
+
+	regulator_bulk_disable(ARRAY_SIZE(es8375_core_supplies), es8375->core_supply);
+}
+
 static int es8375_read_device_properities(struct device *dev, struct es8375_priv *es8375)
 {
 	int ret, i;
@@ -698,6 +705,12 @@ static int es8375_read_device_properities(struct device *dev, struct es8375_priv
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, es8375_disable_supplies, es8375);
+	if (ret) {
+		clk_disable_unprepare(es8375->mclk);
+		return ret;
+	}
+
 	return 0;
 }
 

-- 
Git-157)


