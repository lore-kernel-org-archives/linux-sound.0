Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796603654;
	b=AdAcpBkfU/DK2y6JNbC4XJTKeYLAziLvo2uY1p35THWnoxo7aK/ODaZSLK9djiEtYXtI
	 r/HJl/vC1ujiD3NTWS5BSkZKO8uBG839JwHaVpcxeQeBi9P7cVzCxf280nuD95I/JbSlH
	 HsCe92a9foQXBqCni0B4hfaAUgpen35zyWevRC+mjB00keWTkiGhXgc9qzXekRg7amZA+
	 KyWikQCaRw1MS0jx9mJ4NiLusEB6bqjAG/Nd4CTOmgpnHuNmTG/KZQ0f2yGq5Rhj/mXhL
	 jb0S9GCKiIX6Be6p4HQ2vHadcEEjlfI2faJifcUG7BJwOne4POYUH9qKo0d8lwrEwZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603654;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ayrHTrKGWO52tDsw/IzSCpu1/njzfKyKZlfR2KRRNQQ=;
	b=1cNi94z0lGm5hsEfomwPSpXk0q6fYsO0egWAoXDRaCPhPT9Im1xq0i3/V4IUs0CptAxC
	 vBeNbXpCp61owrTlUYD+7ouYQfJ80+8AYS+UYZPkGTpz5zGB2Nus/y79Ra0yeDEw7O7I7
	 sCHRVM09xxg6RPQ071vSYRvpbrAJJU3wISAxDppL5DdndS5z7gtSF44u0tuDctMeo6vPb
	 hInohxnghbNJl1TQVlPX7SVfk6fQ5cw5c7AHDp6AZIpeFOvlA8I5YaavXd5H5q7pyiZkU
	 BQXsnxuDRxkLoffWYKpI31eN982/W2OlPD/8SWVt+FRRG0FjMu4adXLL/dap/vTUUdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOPc5Zxm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347D4606A32F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOPc5Zxm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796603654;
	b=Z5zG5EXjUVAaOJbuOMgZb/+vcI/pTtvYsvHoV/TTh0MGnvkPRAf+G3D7hjLogE9kfXFO
	 xwnl8r3yUdQPvU+T96WFJfHN3RYl96GSJcClsRrw2XxiGDXxkEIi8eyekkwaL5GNwEkf3
	 NrtzRvUwDuDpgELJJidT4OJc7SKlwLmth/DVBJGPbKdbSJYtirssiTGvRO7YjO/R/qIEz
	 ai1RowxxyVexKcS5XTYw6zc3sFMCRIdutphkwSC57kuD95uMjdAjO9zLlenZ/lzcG/z+Z
	 rrBI7BHFbfLaLG1AhHEMsPnbguu53qLbUJRIVJ9PfB65sEYslnU2yB7OXXwXm1BkMvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796603654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ayrHTrKGWO52tDsw/IzSCpu1/njzfKyKZlfR2KRRNQQ=;
	b=XXB4Y24cO+KHc5Ypa+fPWbGC9AcB7Nzk2iBipz3wGFkg4o0aOdwoW5OuaBuuU3kh/h1/
	 0G1c9R7UW+xVzqhCxMSYWEszSew02Vkfncn6++1/dU7sNwS6zwuFkGqydI2QMPZL2SCvO
	 UuuhjazEHeX0XkfhmPPt9EZxHM3OCHMGBKRfdx5pEeKDddK4kHyqey3HS86ysx7B4KyGz
	 MH2LsIXaHk3/9aBPXw96mKigYdfVRaTvjZebpdis5lrrn2z+c8h0Tu+Ex41o05UuWEepj
	 aW8wF+heLI16OyRmMFsdnYz58O/l6ADroh83hA7d0KRoQXk2HM4ayMjpzUXn14sLjcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C4251F00A10;
	Mon,  7 Dec 2026 00:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603653;
	bh=ayrHTrKGWO52tDsw/IzSCpu1/njzfKyKZlfR2KRRNQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WOPc5ZxmgKzSC+r9mCXnf63ax9EQBz08aL7hgs+6fBYaTFHhU3VQBajdy60obNW9a
	 saB68n+r7TL4XaUOmEbXHIT3UFwmIEoXvnHuCqeKXbmlTRuNMm1XlYvgGaAIh2lnEB
	 zFKB8DKAV5jsYyo0LCVnAgIqobyXkJW3jIcnrsj9OEND45z13ys9zOJtDMTl5CwM6J
	 8/gi7uK3TXBEEW4wYD3y/MPPXXSodqo4uSrlDG7s9yXJMWHVrmr7ByKWvfy34qDouh
	 5U2g9yZbqS9s6j7ggnQj3VtQESJPPdmMm19f3dTyzxgvpbTE2SVn7bY+TNDHOLXe2i
	 yxBT4iaf4xjcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8CC0150A0B;
	Mon,  7 Dec 2026 00:34:12 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:34:02 +0100
Subject: [PATCH v2 3/3] ASoC: cs35l41: Skip PLL setup when PLL already runs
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
Message-Id: <20261207-work-cs35l41-pll-v2-v2-3-da06f19d6e5c@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
In-Reply-To: <20261207-work-cs35l41-pll-v2-v2-0-da06f19d6e5c@dawidwrobel.com>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1709; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=SJA7pZRMuyHYhSghAKGX+wV8prjXOShiFRRyoGGDa70=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/md+ei2rVOQg+0/VO7UsSil5LTtmKwhvsnyYqRCsL
 ebkZZfXUcrCIMbFICumyKKXFrTHKvjl93cvfofDzGFlAhnCwMUpABOZk8bIsHKr63f3ic6H1jS1
 /Ox7eXvW+2jLneYiV9eeXLyramV0wAOG/zFO6jIe2lVqBupRl02/ZzefaSsxPuyrlCyUqPZHYNN
 hPgA=
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

Since "ASoC: cs35l41: Program PLL from DAI set_sysclk op", both
set_sysclk ops program the PLL. The Intel SOF and MT8189 machine
drivers, however, call *both* with the *same* clock, resulting in the
locked PLL getting opened, disabled and relocked twice.

Return early from cs35l41_set_pll() when the PLL is already enabled in
closed loop from the requested source and rate, similar to how
cs35l45_set_pll() does it.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 sound/soc/codecs/cs35l41.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/cs35l41.c b/sound/soc/codecs/cs35l41.c
index 54700b225b36..321970ca647d 100644
--- a/sound/soc/codecs/cs35l41.c
+++ b/sound/soc/codecs/cs35l41.c
@@ -811,7 +811,8 @@ static int cs35l41_get_clk_config(int freq)
 static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
 			   unsigned int freq)
 {
-	int extclk_cfg, clksrc;
+	unsigned int val, pll_mask, pll_val;
+	int extclk_cfg, clksrc, ret;
 
 	switch (clk_id) {
 	case CS35L41_CLKID_SCLK:
@@ -836,6 +837,14 @@ static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
 		return -EINVAL;
 	}
 
+	pll_mask = CS35L41_PLL_OPENLOOP_MASK | CS35L41_REFCLK_FREQ_MASK |
+		   CS35L41_PLL_CLK_EN_MASK | CS35L41_PLL_CLK_SEL_MASK;
+	pll_val = (extclk_cfg << CS35L41_REFCLK_FREQ_SHIFT) |
+		  CS35L41_PLL_CLK_EN_MASK | clksrc;
+	ret = regmap_read(cs35l41->regmap, CS35L41_PLL_CLK_CTRL, &val);
+	if (!ret && (val & pll_mask) == pll_val)
+		return 0;
+
 	regmap_update_bits(cs35l41->regmap, CS35L41_PLL_CLK_CTRL,
 			   CS35L41_PLL_OPENLOOP_MASK,
 			   1 << CS35L41_PLL_OPENLOOP_SHIFT);

-- 
2.56.1


