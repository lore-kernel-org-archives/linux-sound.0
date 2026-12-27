Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385214;
	b=b2PK3qnmAyCz8akE5jCfKL268RxOioOrdD/BSkEz+xk7gxKCtGO2RchTdy/afnTBOpHn
	 zJvdY+HjVhNRMSvgnC9OSrA27ol0KEvM6gffFp3zaXkktvJxkXtxfMpuulFNpyLAYukpU
	 TZ9unrTg3i85dudTcD8NGNNe+6gjAuNXRf+KU3jqmrcfMFIqcYKgTc45WWgrB5SSjkWoy
	 3JtG81Ri2KOSHD09qd0Lb2n5JcBOUlnVvhPc5SQygRp/tnVXimxypD2kRaJvvbWiOev6x
	 p+al1lOsRpWBqesyproSJ5d1eHx7ewL2Yk6sEiJWJEqPHnRRfIpdysmDVYn8y0i7bQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
	b=YJ0cdFjlQxIQNpSCvIoyAH/+zq/9n9dhw6vuR97K/nM7KVT5fu8A5+FzZ6a7lcBke3Ng
	 CHYx8VOqL5746aiFcUsjaKzov3ZbuMjJA1g4ykq34btWbRdL3m1fRG5efLf8kzP0wSSdB
	 oZvZI/6W3KbmyPjD7lRVNpZiSimyWdgWxbHG+q3HtubweUrbexrFsT5slVX/Ag3wYVM3j
	 /m7uRHPkO1DG818wRsIKk2bnY6Vok28mWe5nIe1nhodC2vjE9A1lrwpwdBEKs8LN+IFts
	 +Ba94NT4E6CRVw6bNqIyTt9lPPb1YxZd9bJ0JyDMe66+A7tZXt1InSRD9CFSL58WFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIuRpmYz;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE643606A32C
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 15:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE643606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIuRpmYz
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf3073191cso4327015e9.0
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385212; x=1798990012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
        b=JIuRpmYzggAw/71xrNUe2YhnaltmGWxQiD4IaPdaIOobQOtlsSjB/B87Sw2Qw5DKDm
         18yFC/KCvzJC+r5bQbHeaaTttFZi+qfNqsaT9iP7v9quNtdEalG2w4cQzzzFB3R7ERzd
         zvTW7cbj3k481CsEUieQ4v5MQbCoGHYuOb8Vg6NCk0QRjZyI8pit+qI6lvV0KHXLeBbA
         plEP3g7HRwsatR5cA1DPCY/OOYac04WwXZC9dO0o1ivGfKo1DWHOj5kXIDVPEdugs35P
         +DX8WupvLdmcBSDLXMDm44D9T4/06jcms40sI6SEzYzSes40xiJ0UvStTWsHfuY0g4Fe
         jA3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385212; x=1798990012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
        b=Aw/N9U1EzFl6T79CDr7mr21qM8qLkra264yUEunEGnvSVuaDAuYt3HNE3QC+mPG0Fs
         j/JEfnYj+1vyQJ6+95jnES0keu1Mp9n7xmf6nQAyzDAs17Lm5f1FdjNTnFcpipULJl+5
         WHPzKT/DBQn5anRqpYFc/tGbWEJPtxDWTZD/d6UTL/YBUlZAzVJDPh4P6H/Akf3kwvIY
         BmKbbdsf/ifdpYt6P2pkIwmnT7uF+X/N1tKeQ4pepMgUJ6krRze/cJSOXsaRN9LhMsDl
         T7X5CpF/Hhjg9LLQly2uUt+P2XekOD3W+8+dTAQn45wKljTkLD1UmOKa6hxiqEtPzeNy
         jCEw==
X-Forwarded-Encrypted: i=1; AL+hErF4qoU1KrkorgN2v7aIjIboAiZxC6oQFpv7tq/2p6K6i1ffr0wYCLl12WsdF0cFAfppncd8JM4Q5gsrJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNRQPY1/2DaB5atbKAY37rlJaPBHjcV+BGwTTebFu9CckUHXoW
	dFZlN5yi1JPJ5Wze/VXjgvgNAL/a9vr/83c9I1tfsEmUa8cB61jFbESI
X-Gm-Gg: AZFdTZeCMH+zU5dPBS50NqwWy9zdNiN7pRo2536dJk0B069jnM9sZ0v6edRsp9h+OHU
	GkdbtWt3gYB1/+hGmAheNgIYhsdaM8Rre2Nq51+rbDERWmLbTbcVUtV/20Cx6l434EeGefpsKU5
	WMlpfVvM9/CSE40uQCvsMyXMmTG+MiY8Ln19zN4twOilcsJvhIkuibVPmEYIKqALQrS5vNT2OH/
	qrvm3lygw0dARPG7dU/b+XlMX9JALvQ6Tnpvtg5w7RsTuuZ3+UNqkNgtCBJkKWnBV5Ac/7aALSp
	YH+Lxxgxsf9AoIFjYz+HNfBM6Ypb9OafbA2eBkc8Ju8uDYtFvHqCCkVIMRjfyMtKJlm4iNdi7y3
	27qGq82aNr+hJku1wWaDS2/rXkU6Pw+U/zZnG5VrBDcW6ZMUPKD4TaKg6g9NiJRHasWMzV1J6FR
	+Ij+E4MXz+S4Z9cxJ50Id9mD6p7yBvWlfTSgZQw12V+BBBfTDlNXRXhbuvPSofEjZeHBoaB6C6R
	OMrbIzP+QpUMQisqcMIdyCVMOeod7uVxfCztcVEwfgtW70UdAkngH6pE4bvJzUbHy8mV4LleIZk
	Ul7ohD58nFPPv5FzzjF8WbcHbP+TjWQ5FBkUgFTAMXceZh5L7QUkYyqT+K0IowXDGuZd0NK4SQq
	M32FlpPQeCPxfCnCgwrNjyTpxiIo55qIfxA==
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr30390239f8f.15.1798385212108;
        Sun, 27 Dec 2026 07:26:52 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:51 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Sun, 27 Dec 2026 17:26:29 +0200
Message-ID: <20261227152631.2812750-2-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227152631.2812750-1-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The last write of es8389_remove() and es8389_i2c_shutdown() clears
ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
from address 0x12 instead. The address pin probably depends on the internal
pull. The next probe then gets no answer, until power is removed.

Leave the register alone. The codec still answers after all the other
power-down writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads, a warm reboot and
two cold starts.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 40de047d1872..9b24c7fc609c 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1101,8 +1101,6 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
-
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1147,7 +1145,6 @@ static void es8389_i2c_shutdown(struct i2c_client *i2c)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
 
 	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 }
-- 
2.56.1

