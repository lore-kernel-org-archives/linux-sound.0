Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453513;
	b=xoF98d9ZYnyyhnZXgkuF3gl78TMKlwRHH2p0UBHVxzepB9oK3Vxa5s//MVIdamomFqyg
	 BFSIqrraWqD4qw0teXhPGzFLf2I3FZj7L20g32e0T8xQQdPqfeKUO8Bmp8OCgSlJ345it
	 wAytlRVDetAvRANDctMNsB1drpkGvAGzqWpYzMDLXbOrYD5g8/xtyzOu+dibU+xYfr6hE
	 Ns+bqEgKMFLxeEreGgoIeU/cjfp2Jzxzz7Q7d64btKCsJl9m4p3GQNiWJeJpuM3Sk5tEz
	 hrt3+rpwUBytCK67MBpgmNNfF+HV0TG60b2gqBb7d1zCBnHOSYMqEHBOVo6JVqKoU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
	b=ZDgTDy/AeJjDfM3RlmjykDDQYcMkfwp33x66yf6BXotVZO1/x2ABOTLShkmyMGu9rZ/B
	 w6Kxfnjl/qE8e2ODhYucJDSSiyL4/j5DV2fqnlZGCJXQ3oa6rST9nOmT4Ypb4noQIrrju
	 9xM0Gnw+7QqOyO/8UNL3xEXcu+jdHM1+/eOC5F++eKnXri/cNbTXh/uLSXeD068urUkg7
	 lB2+NseBSVk1/ULNNch/TygxiHsTLoEMBgfy5T9wXKeopCj2d1PBK6P60dG1BJ9s7r2zE
	 ZIfzeOY4fgvFB94KsAg15aJCjNTAniPWmEEZNdTWv8aOSdp7MVSAer2uKonNRB9r8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29PqvbP;
	arc=none smtp.remote-ip=74.125.225.134
Received: from mail-wm2-f6.google.com (mail-wm2-f6.google.com [74.125.225.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21E1606A6B0
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21E1606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y29PqvbP
Received: by mail-wm2-f6.google.com with SMTP id 5b1f17b1804b1-4bd8a3db5c2so19101995e9.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453511; x=1799058311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
        b=y29PqvbPQ9epxE64a0tCwZc3SnjEMMnxWbhoIVVq09qB1pdKLYNBqD2N7Nca3Bcbdr
         wpTbF++sniQWuneHit0QkrZIT5EBKUg9ZtojQOi8s4su4rvyy8eLSMrmFRVXlutSzonS
         Jc7OMrHnLM96Gsol5SPft8iw5hSWv2IdlEHSiRFZBoyxpvmIiKvW3/69p3ZJVdSQ10qp
         qFLxu0jEGaVypBmb7eByiGdlkG7j8elOfmhptke4f6I6FWzEHxSHTWQDpsiEA75Zo0rc
         GR/4SsjHcRPoXfW1jxrIuc4qk9GBpZ4h+72jbCkuaKtaRYiXj6E0Yu5yJocdiU3LhMaa
         AMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453511; x=1799058311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8mVGG/2AGk9b8jfxJxnmOWTv5e7vif3PSQQAE5jzd0=;
        b=HISMxAMUNSqz/+715YeMtF3cUA4fL2amEmUmzTGSNmlHBS7ouJBDZeMCIVkxCkfcw7
         WvpBQ9TCzRlmFpVnOvnqJUXCz5UiZszP4sslSVnLqYE8OnBornDrDz6SGewKf6eDN/9Q
         3CF7Rjehaj5zCbjhKh+9tYnh+shCmj/wJOOaiX/5gfUeMWUR5cyoKSVqCO0j18F6a769
         GKck3hSk46sOF66VTJ7yt+23IPJcGdKlMvwiJYaY7QfV3wLFCvOEkPABv4ftHLOb8K6o
         jjufDYzXtcNp0UmUgP4zvfWR8KK8o3oIA1uENwkhzXGmosOXnO8tFtY7FT8UbgUQxelM
         phDA==
X-Forwarded-Encrypted: i=1; AL+hErGF6iHrCMDFHnjwxA1ZVZxkmI5hHWxCqnzeis4E8D7UoBvVCmgTtobtl+SDbnBIrUSynWczvKFrJxR8QQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKBlgpMYQSrmj4/6rxQbBW0vf/8+O1E0vVY85GFP0ppQtrXu0O
	Pdesz2xxdW95bdZ3R/jrKpw6eTn1FDc/LtI9IhIxhK8mCMLyo4JtmVfi
X-Gm-Gg: AZFdTZda8MvqdbdK0Wonb4TGjUfi3Mguj2hUk12p/vWrp8SVRiarl0VA1TAIYDjsVfQ
	rNuH82qPct/WjXNd6PbR9k520NdfoCkasOsHx+Cd7wSpJcZc6LSQ7YdexCG7MAhtyjHo7v5QiLD
	yje4fAw+uBHz0FSSEEEmLfv5rCwV0BcA6+kveFdbuWAE9OOICWygCCkG+Me9OD5pO60RfRPJ/3m
	rW5d4Rfc9w8lCaN7YPTFizpw49kDegvpnHRQhr74sOHp//6DeW8XNn/SMbe0yyMeRKJ/JW1WFni
	I8KWvt9sPiaOrz9kC3q+26CL7v4hevxE16Bfqxv8bNJ/ib/OmIgr53xEmE4r/NOVfJYx5wyGCts
	sH+kVeJEHAXF78mL9VGVhUJ8IK6Vf2kGQoizDBkBU51iCV9TwQqJhgNkE8wpy8WyWjuLD354Mos
	/l2pSSpab/S5ksngi4LbxUxY+IsmyRRWUF3+2DPxilmkS29/+MoPBG8RM7Y/yzEGy9moLHc5wbM
	dirgJB/FmqclcB74Rx4W2ewAE2DRt5NQKQ8qhsTS60xZ3FNzzAdGTHE/GL7BuoW0jgRlIdC6D8A
	9tVP2zJBL2nhLCtj5Q3fsO+fpi+yZkpt+LMPQsAeYjamqTRo0En5Fr6H+lObswjv5X9fyKs7cBn
	1+66vwn+bdubLHHfE2HYdkUo//8AVoJ3v
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr299007205e9.31.1798453510987;
        Mon, 28 Dec 2026 02:25:10 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:10 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 3/3] ASoC: codecs: ES8389: write one register at a time
Date: Mon, 28 Dec 2026 12:25:03 +0200
Message-ID: <20261228102503.3804047-4-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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

The maple tree register cache combines adjacent registers into one bulk
write when it is synced. The ES8389 does not acknowledge a second data
byte, so the sync on resume stops at the first such group and the
component fails to resume:

  es8389 3-0010: ASoC error (-6): at snd_soc_component_resume()

An I2C trace shows the volume registers 0x26 to 0x29 sent in one message,
which ends with -ENXIO, while all the single writes before it succeed.

Tell regmap to split bulk writes, and bulk reads too, as the other Everest
codec drivers do. The driver has no bulk reads today.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, with suspend-to-idle: resume no longer reports an error.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 13c749c6ab10..afcb274d329f 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1145,6 +1145,10 @@ static const struct regmap_config es8389_regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
 
+	/* No address auto-increment: a second data byte is not acknowledged. */
+	.use_single_read = true,
+	.use_single_write = true,
+
 	.max_register = ES8389_MAX_REGISTER,
 
 	.volatile_reg = es8389_volatile_register,
-- 
2.56.1

