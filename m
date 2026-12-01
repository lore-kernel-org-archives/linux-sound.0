Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152982;
	b=YcLH0ia9tsUGmC3gOzT/J0gU9mBwSTNBVMQTJCzcvcXWO8qrWp56C8dbIftEcFMjwGF7
	 7kSMSc1r8rlW+N9QSWqlPDWWVX+wpQ/2Cd6teBEMWtc3ymCYxOadXRxmDQWcj0jKZfzD2
	 84x0y3RBGdQMEmQWqw8mDOKX0qkglG5Mmi6veIirQnRza9/LMT57Fldz/D2x3jnbuKtZx
	 z+ave0WVU+G+ATcIUWY6OpoZO2Kbvso84TwaB3bjg2HnhN2AKMw9vwn2N0D1MCSE8nYAR
	 +RwSlcWmbyJ5ejpIughJoAmsADwUX0HcifooC5TdK7EgB4xVVVMDcs2Ctvf0zE5o/uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5lyMRXpvrtTxta0aXwHhiWG/zVhxLpd/cHzUKvDZmJQ=;
	b=bV+ddu2c4TLy/PQJiZHev8A59Q87LUYx3zOLY7q7gCaqAGT4j8MHPFpC1WLFE1h+DRpR
	 ut+fUwkfVMcYPyUPvvhgFuIRDLpQN83rl9ne4L4Gfcz/vN1Oogx3Jv2TfpygcGCyg0hmH
	 /xprcYSSQBt97KHHOowF2cI4+elYy5iyqYxPNn6qIJSIZMceth3gG3kSBRpLfZ1wL8Qc4
	 R+o/IbNZ3KVR1tRuvr2/dTQcnVwEkG79DGlnOZ0gfk396mmT6tbrIr7fFfea+7JW4V1ow
	 eyrvH86VIi+EWTR9670afvmYKJad7RDucDc3AiiS3pIfbuMZ30SrYFBW0UuB9FD8F3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMQexfdE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9B0606A32C
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMQexfdE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152981;
	b=xhhG/uFJa4e7Q+TJHq5I4h6WnesW/bUXtnrvrUuGC7Rp4gRpgMFzyEgBDFhCNkbY4PG8
	 KkrJGmohfOXwj0x2gE+8KPUmquO7ZSVr1zqr3boPmrJx3UDo3F+NibvffLqYBEb5yB5RF
	 2OtPD9MpPhlPW8wCbU58Bzz/Hml+YTrgoe9q7KS7TshA6f2/8DhoZKGFk5lr+HMWmAVl4
	 VQ3LM0uWqFJXjkUxsQNpwMRx2Bx5Xit2b7gdBL7ouZYDlKHAHCO5MBbkXsd/WEbsfpLpT
	 /Qy7FeerV2H0U60qZh25EIcj+ANYW/eEYG9JXMsOou7xE4niytpLbf+m0PyMY/LFs4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5lyMRXpvrtTxta0aXwHhiWG/zVhxLpd/cHzUKvDZmJQ=;
	b=lB6jr2fwQhp/nbx09ghfHP3CMnRQz809IY6SoD2EIX+mLecWhJo/AApVx1Ib9Y+BAtgI
	 SzIaPsObPg95uHGU0/8csJOQC5MW0SL0Bv2rjw77MdAeIMo8jNND4904hGzdxe/KEcNww
	 wTuzRxgfRESr/6v9xOTqjWYMei4HW0uKH4glBY/jpWMd+9LknU5xol+l8AgZvXVSG8t0Q
	 Tb/BSbOZjSK524rzr0XJBDj1KRJtjn2b/nZrunYt3nqQ+oWMQ6C/dpIILJInBiU62VTRL
	 5qk+2+Wp7x5iHNN+3222QBwLgdYHkUHuAo+ob/tHaiiur8wLCnSzk/Hqhh2t3WaznaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 831E21F0089B;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152981;
	bh=5lyMRXpvrtTxta0aXwHhiWG/zVhxLpd/cHzUKvDZmJQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hMQexfdEojLJkKVKsnBi/H6RtAjE2oaCtEaDM/sfSerRYTBk3hyhzHzMo/hQOiFxU
	 xUIeqJOjBMZ7S0OjA2olfWJU3RMkayvDH/PtT95AVyodh92bVq/Bf+J9Kqg2iuMUP4
	 dnvARfWEd4flJz47FQjxkh9lM4oaQOepPVizkwKsP7Ki/2lDGi9cCQgfXA998b0o2u
	 AEwqQVDP9c5jsdC2S56um+Ml3f0EdrPyDilM+sfHoNR+D5QC15la5PQ7icMLIOOEvt
	 03SmciKwxLpYgl0bu+Fs5qT9dliu8PvpnfEsiZH74/KAULkYTbX2n54+eitFiPT4iS
	 viyMRz4Owm2Nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10F204EFCD;
	Tue,  1 Dec 2026 19:22:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:22:51 +0400
Subject: [PATCH 1/3] ASoC: codecs: es8323: Remove mclk calls from
 es8323_set_bias_level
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
Message-Id: <20261201-s2p-asoc-es-v1-1-a628a12e89ad@mbzuai.ac.ae>
References: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-es-v1-0-a628a12e89ad@mbzuai.ac.ae>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, Zhang Yi <zhangyi@everest-semi.com>, 
 David Yang <yangxiaohua@everest-semi.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152973; l=2504;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=xRrAuXpaNd2WZHin357ibHcA7rSRlTx6Cwc6hgrdv6g=;
 b=H7346Q66jZq0OQMY8zmFp9+p6EGWW+CDDjEogyhNQqVj8yxF+QAJAlYnz7dL3UQU3Yx4VMnT7
 C1c+6LUuTa7Am246Pva2+kF5tEFUES4/F5c306PS4e7bQybRtEPJCuE
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

es8323_probe() enables mclk and es8323_remove() disables it, so the
clock is on for as long as the component is bound to a card.
es8323_set_bias_level() also enables it for SND_SOC_BIAS_PREPARE and
disables it for SND_SOC_BIAS_OFF, and these calls do not balance.

DAPM passes through PREPARE on the way to ON and again on the way back,
so each cycle from OFF to ON and back to OFF enables the clock twice
and disables it once. es8323_remove() calls es8323_set_bias_level()
with SND_SOC_BIAS_OFF after its own clk_disable_unprepare(), which
disables the clock a second time. If the card is unbound before any
stream was played, that disable has no matching enable and the clk core
can warn "already disabled" and "already unprepared". After two or more
such cycles the clock stays enabled when the card is unbound.

Remove the clock calls from es8323_set_bias_level() and keep the pair
in es8323_probe() and es8323_remove(). The clock state while the card
is bound does not change, because the enable in es8323_probe() already
kept the clock on.

Fixes: b97391a604b9 ("ASoC: codecs: Add support for ES8323")
Fixes: 3c5ddd56aa93 ("ASoC: codecs: es8323: Enable proper DAPM widgets for chip power")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/es8323.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/sound/soc/codecs/es8323.c b/sound/soc/codecs/es8323.c
index 4cd9ddc48412..022d5c2cef57 100644
--- a/sound/soc/codecs/es8323.c
+++ b/sound/soc/codecs/es8323.c
@@ -686,17 +686,10 @@ static int es8323_probe(struct snd_soc_component *component)
 static int es8323_set_bias_level(struct snd_soc_component *component,
 				 enum snd_soc_bias_level level)
 {
-	struct es8323_priv *es8323 = snd_soc_component_get_drvdata(component);
-	int ret;
-
 	switch (level) {
 	case SND_SOC_BIAS_ON:
 		break;
 	case SND_SOC_BIAS_PREPARE:
-		ret = clk_prepare_enable(es8323->mclk);
-		if (ret)
-			return ret;
-
 		snd_soc_component_write(component, ES8323_CHIPLOPOW1, 0x00);
 		snd_soc_component_write(component, ES8323_CHIPLOPOW2, 0x00);
 		snd_soc_component_update_bits(component, ES8323_ADCPOWER,
@@ -707,7 +700,6 @@ static int es8323_set_bias_level(struct snd_soc_component *component,
 	case SND_SOC_BIAS_OFF:
 		snd_soc_component_write(component, ES8323_CHIPLOPOW1, 0xff);
 		snd_soc_component_write(component, ES8323_CHIPLOPOW2, 0xff);
-		clk_disable_unprepare(es8323->mclk);
 		break;
 	}
 

-- 
Git-157)


