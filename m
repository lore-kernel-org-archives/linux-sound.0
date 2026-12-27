Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410922;
	b=MaljX8pTj6tJPrdXwuKWlb9yIl7bC9vyQUfqlr4oX2FzDkAxx5feeVd0GtwitIzjVUSY
	 lESHxP7qlmpCo2x6IE6/N5iWFffHwQIqASVse560RfoveUd5InJuBPAek/IT3jzNcQLts
	 f2vhbYZXPKL9cNUXrlOa32ozbAUzo3vf6Y/OnTEji2A9GjWIBYMOlhQWh1KkjVrMp7Lmz
	 XfALsms13yJ6JMctvc0aLPbH1lGWC7bDrejcBowYsMEVY7sK29IP1Curxpr50fEGw5Bap
	 TNJ7YUVj5JwWKCQDtEzX6w622DIKfBhTNRrWmSnH+oUexLMqbAzjuQmSMLcWUhi2bBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
	b=mdyN93iMLbxCuDgVrBMZxy1/C/n2F1OGRdrBdslYvS/IZY75CnNMJE5C52ACB0lSk3V5
	 6SvZHduOTxw3ALDGH5UiQ6QYpH/kGBoYJxfQnD/Z+ZThps2QxS6HtZWldQbDixsCRYH8T
	 xwjKMnGUaYkr4n0rQsFfxwePvkGzYZAy6NletturkuCR1wfUdPCL2iA/p7GWurC0Kfv9r
	 8lUuCLn6/KaDNLC8rV2qeB1prsvW/5YQKOtSEb3ZHgupD9kKXlbZrxZAIPmB9uEE1U7x6
	 lXRBhIjhnmzk051R26roX37jyq9y1SWRfCJyOzJjEyB7NDM9t5PEe3w9WmVkdvIhi3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAqI3IKw;
	arc=none smtp.remote-ip=74.125.225.135
Received: from mail-wm2-f7.google.com (mail-wm2-f7.google.com [74.125.225.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CA4606A336
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 22:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CA4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAqI3IKw
Received: by mail-wm2-f7.google.com with SMTP id 5b1f17b1804b1-4bdb3e9cdfcso16317275e9.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 14:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410920; x=1799015720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
        b=rAqI3IKwbjdodeQ24szJ6gz4YoOA3Tqwv2LOuXtP9hmTghvS0KLxv6m1Y3qySDGuyM
         p5xxeR+fMNOOGhNGb2S/Fgf3M94i9YYPZlzkD7PmxH8xnQeRoawLdK+p4PlqpaINvleY
         nOFckbjBLxCFAeBopfF4saYKjCrlI7H1mM0RMs0zVoz0bh0cq7clEBBG2uwA4Ckcptpt
         V7Nwj9/Oqv1JATUC4bkf7bnfBDF3DcbQxNM2DXOWbAXTsI3GNC2odNlRlZ3gwS06QIKD
         DBImoHkaFS95qEgaBbFtuPCRY5lQ6Ob1yyboBNdn/0eLhk0b/iWEoY3FH39XzkBJJXPO
         VKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410920; x=1799015720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
        b=XYpmxMmk/WLJ6js1FEbaj8Etp+6nYMZUBC+YgERoIT/ionnmgXwXgjIiammiPMTbSR
         9ld3i3vq9wd71XgYyAwP1bTJChE6V9JEEHD3WhoURoSO7XS9a5XrkQu7JaMDrAi1/JuS
         j4+rulMrpRcivg8OBQnTEFd/dZzsX0VlD0NxERFdRL5InGgqBUIY1t4eCAqVWQlXjiUo
         dFWpV7YeHbJluGYLAuJNslHqVhhz0mQ+GdDdhb1ns3WmUXhHxyAw9qNO91e6B+e3P4bw
         lKT46K3n4ryEUpWQB41OWACbJOvGftnuWF06lGx4PNQbdkfvYqWuvOS4/fJws6DVHe99
         RmCw==
X-Forwarded-Encrypted: i=1; AL+hErEoYmaD09rVkwBTBvrJ/X7hpr6XFPAwTb6DQg0g4HEBFUvaunmqaZhwRfG0hFLLz/YFldOcSJk0xwAaew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdklF3RGAZT4GO0sBhIbzf+2rW/BwUDYzjtNddN+zKRCPEcdtg
	TdgyMn7QrCRbrR38w7xieNZUUrNg6sT+qDwmKKmTCYo+3umwx+2vdmqDff/5YEJeobDNRw==
X-Gm-Gg: AZFdTZcKiFfRkROYEFEGIpF7ux0LuKxhW4CRsn4vbXit74YH0DmB1gDjFI6CW0IrI8M
	rIvsJaEGmz1ErEeNQK16Vl25X4uv4jE5veG2Tbktg+DsHvPIzUqp9irXjSQ2r5KjRb3iuaA5NLo
	SOuTfVkv5K+pbR81qTCOdaeLHc2Obo53OEBKlqIdxixhCL8xihd41oI4+ELduSJWWYleuAcW+L9
	0BvUDcU3AmXJWYV4W05Q8SHDyD2IeC4jwIhu0fB0ev3mRwAIepOA2evo7WXFxrdGG8s7loywtvY
	rM69YMjovpv/LFO8kObJY1PjcN9KPQLXC7pRenaFW695IvgeJCjbdwsSkH4+UdVs2nlRmxifnqO
	CRODuR2lig3TDC9M8RIeSGiEkvVo8ouJ9DQ7/4Q1AG/5zr5PxTBt87ivS7zlNW3jZ5GSTN3tR6m
	1DCRUwSfLTKgqCxePVUhOwvuZrj01komkxkQt9yu4e66/P8jmwg22vJhMbs5SRcp1HCAgrJ0f3Q
	tA/s4hdVACSUj6WyULDqothOim3s2aKX0i5rd3qxV4m3P+iJwP8YbuCMKTGeGA7pTk7Dj9IEs59
	vLsIwL12pScGhEczVomzFpPbDyjwlO/BG2DtcTHi7bJgb2z1ank5Y4TeS4F0dXwgjmO/+mlMaWV
	wI2rLxKyV9CIx+iD9ekLhQvfxpdHTptWt
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr215311025e9.35.1798410920013;
        Sun, 27 Dec 2026 14:35:20 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:19 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 00:34:48 +0200
Message-ID: <20261227223450.3282818-2-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

