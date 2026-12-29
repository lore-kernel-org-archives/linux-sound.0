Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521878;
	b=SWZMU+wIuKvOoYbcixB2VqOmSnz1EMdKzpI3YhKn7o5GBr++gPFmzVs4rtQ9+uAciWrb
	 5P8gdzw52mRd40E+cW39S+x2qy255BDzoYZQujFeXOYaKlVIPrme8vZRS4t8zq6TYGAlz
	 R1Md8I2IzFHBFdnuN3e9omliAWE9or21nw72vvaEneVTLcio6ZwZKCJ9u6PykQXwh36hD
	 T7qMHEXwjRpFan5DPbue+2soiny1t2iDNM94gzeeiGfBXxZk/8c95U+9hCDdbC7262L7G
	 SSRO5d7eWv41mH+nabeZN0WH/59Mc5TcL93/Dqy4md8aA0srAkjNfx6/E1OLkDfkwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
	b=X+MEKCWxS/Whl5yi1n2jMiKt+z/cwFyFBnSl4LWYTssQKM18kWczeBnK9Q9ujctSA/6L
	 JaTc/Ag0OdrXNqVHjqizr2ADdxXC2syIsbHBujgg2nRZPGB65O4CUPhYC0ebN+0t231Ej
	 cKwzIyd2F46YqvKYcEKnKdk3Tc5I+3U6BafhIm1bBtQ+qMTrMZGspI9K1UBeFuCRAGYFU
	 MMh3nGFyP9MYOGF93lhskdQ6JqVXaCLhJ8Szn+CNptvhJDcKVjCTXgsSud/nGwTQnSSqQ
	 HlXkXmvJcls7nJfXmYY3rCrtE5z8+3rthBZkvZtdiU9vooBYIAhOxqO4Q6vvXHURARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLU9d2vT;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E14606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLU9d2vT
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4120580b3a.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 21:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521878; x=1799126678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=gLU9d2vTjO2i4833qYIw1qDFxZTxo2jiVupP4uELF7u7dJUqmkdOH2dT2HDIcDU/fH
         glNapFxjy+yjo4crF21jQEEh+gq94GQq0xQbbrH0DeRfaT8aazojQY7KxhDxoRlWFxrV
         2Fgoaj0s+335G5tkru8ov6vffEyEzX7X7YeKoPEioH+7Vua0atH/2bG/2Vp5URitxc/O
         GDvPWRFh2T1fWYgDOehH/Z9Ls+mgj6OxGonX9JvZ3oAiwGq5YZXu4ms8RdbOZwGyq2g/
         zQPmCkU9e8b0BFGOn9DYz6C2F32pUAz+w392hN6NO3FTtpwPt4fHQcC+UZSsqo6RwoqA
         pMXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521878; x=1799126678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=o5zCTmiv9skwwo2Tp0HjL4o47twRliKAsmISyvqgEpgR6xSMIqk7+e9AVaWnxWzXRM
         eDsS0RrYfoBUiGMVwlIReXSmHbT/5m78/ckEsLNXIcgpYl5yjRYbLp2lwS9KHfqSzMsZ
         5xPskP+obTpC0heZVL3PblsBbAbk7lRRBQIjeG0ZI0LrOHtEDWHxmn8Jebzy1vjoFjr/
         PE/fZfPTEv6sRUMGEfRPN6BsA+BW+V7qesUAVkr1mhcEHdfOrbxH5TpjV/brsmVkKsAn
         o7YRVpekB6A5VtjrMvS7cbBoQtvLcNUyW5WG+MMercSoBW8BCmNIE4SpnwOWdYKwUdua
         fr/w==
X-Forwarded-Encrypted: i=1; AL+hErH2n5OoHauJ8ubJE9Ahk52kwNd/eoWrBeCFvg94QLhQgMypWyeCWpHCOvtpSKddnuaSjfB+UOj1a+Ifow==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwkAIKq3u/3gCmYjXmAos+bwIWinytYEmDZgIPs3XGjEVszoHW
	0/G0+JgFlwK/exi3Vsy9e8YE0rG3p8cCoaIOwCUq6maNCn5F1Pq5Mtra
X-Gm-Gg: AZFdTZdQE1WZozGBBIAcwOyUS4IbVK/weZUN57WUSu9tJZZAzcYLDDgNrBijUOJODEM
	+KwXBVbXK5eHXu/4MkjSh8IUHBy8OecbbIZExqIF5JN/zV5oIPzhhnCBgyPKwO7Y288KXgvEmWy
	e7x4zmZAT9GGgxtuMVaxQvH1gPePAlIiOvd+9bcj8Izlx25dRIB1f2R5nEpLrnO1GdKsMfawHw1
	QKxK8RbJTQ/0mXduHZRle9Qf2a3ymeopYsKAaS1l7uJD0cAcGRQfFjEyqjGNqgULl6ukMS7Z/lc
	BYI/H65FcF8XqlZc9WB67YDrlZ0MNsSat/YRx8yZpwGXVxuggRrc6g8BKgqsMV3aVO0p1mCUmg/
	DezIQcvD53UYSyp5wFjPFFa7wxdzYIxqNm/1LVt4+BDpchk5XjUzFind26FTTUIWMoTpBEEz+PY
	PWFaHqmnR8SrTcUj1pMe/li+0ZFtRRZScxXnkSJVj73HqUs+gcW3UkMWjNTw2OpEJWwjIbKzY5o
	qDTsqPhkAIpTSPvR2Zk3++4FEvZGBG6r7PlTiLOmAluFVIUB5gJOSntAG16B9qvS02+pGRdLd55
	HDqdqddClkv0pJUq4j6S1okTgBmiZ6LFjfSWckxsmM3KntUJx2FhxlBdIl9F7Q65R+FOG27YkX7
	kDl53/eO8vjzaWZk+sNxvBuo5r8R3JlgE7pm0PBqjEYL23OB5GM5/eWswuZrCsu1yXA==
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr17813937a91.46.1798521877574;
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm46177034a91.5.2026.12.28.21.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: rockchip: rockchip_i2s: Add a blank line between clock enable calls
Date: Tue, 29 Dec 2026 12:24:21 +0700
Message-ID: <20261229052421.17802-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Add a blank line between the two clk_prepare_enable() calls.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: 
This change addresses Heiko Stuebner's review comment. I initially planned 
to include it in v3, but since v2 is already in the CI queue, I'm sending 
it as an incremental change as requested.

 sound/soc/rockchip/rockchip_i2s.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0aa0c1410e29..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -107,6 +107,7 @@ static int i2s_runtime_resume(struct device *dev)
 		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
 		return ret;
 	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
 		clk_disable_unprepare(i2s->hclk);
-- 
2.43.0

