Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796602602;
	b=4FH9RiYkScJv60I0RqD1kyf6Vokea2R1u1OZJLkhxNhNW9GDr3gmbKUS5KkjoE3MMHRJ
	 7GpDsn4a4QzXx2n1lq0xfcazXbGV2EZPbeBZBIMErLZciE/IxbP3Tx37AETAG/rHiMFux
	 vVbaglcLIw6eI9UZi2t50I5DXDRRBQZCouTZczIRkBwf3W2deAzUKi7MiEqspuL9dhwhp
	 VR+WWiz9+/RZqY7Koj9spJ1JrM02QL3YZs6JebhoanyROMT7C7vKct9cqkYKfltK5HXu6
	 CXr6ugi4K2NikNqscIrjTxYfxeuNpnL7VYAwfxOaSsYftRb01CfOdeS9taxxsqWawww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mQMsDCgJBfWiTo4444JSxq9Pyv8vQTC+BF8E1jnKkKE=;
	b=MnBDQhwwLQ8kmH5mgijox/kr4x3ECxNexVOR5/ikjIZJFfS1xPJddFQAmwxLoQOYMWh7
	 RgNT3e9e5xbm0gp0QGgvZ6V9AYlQEOQGVxYfS/XmGVXLnFGWDJSNd0jDluBLRDUgddmN/
	 m7Xuvw3mlfqQyFu/zgnvNBCXMVQ4n0UJz/IX+Bi/TfK8EWMdJKJ7M9T3KcqrI1T47XIDv
	 oMSfy5gwoxNt8P009Kkm9RKb3+yLyDzlG4BVDJVb+UEe0qHGeks5iUGl9f5mUSLVOtfE7
	 t+yc4DAnRBiBH6YChr8k7dYpg8aPTiCs1DaY1cZZRWAjFj6RH8vg1PMyc4evltPRlcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5UQGtcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F98606A334
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 00:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5UQGtcj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796602601;
	b=dyDu9WPRNDo/i2Yb6Gavlz+MeW8KbJNwRmae4vABjFqkCIWKrvHDaZwqEXiAd4pqsHnK
	 s6Jd8znVRz8AVNcwxMcG1TYYoe65ctbnFWLrIa56pX+r/N2Wuukq+qb9HezpnYDcvr2az
	 a7nq66Xx/1L+qv1Ho759PnG16tK0TgPMff1jTIpR6yhzwdu5pPTDZAZzNizlxiakhzdeq
	 OOZci+aAdYtcDVKMsvSFHf/D8E8bT46us5hEeAvLbzPBAKBxHDkoBPhHV61qKVeSnPi8T
	 y5wZvLZ8xwITazDKPiy+DgNzmTXXmloz5Qy1rIZQyPy5IFlLNyYGJuh0V7CXRyQnqTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796602601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mQMsDCgJBfWiTo4444JSxq9Pyv8vQTC+BF8E1jnKkKE=;
	b=YEk7isdrdN6IEXrVJlqizcfY7oEALWXQxCRkdjiFPG/Rh+JApy9qPRoxPVxKIEOxJRnN
	 +voN/+lS92IKZJQWHNaFT7xmHh0b1ebw2nF+PYp1h6DFD8Fcx5WT5yRafnvNpiH/N5bsB
	 u0KW190ynz8wULqwlMhWjqKCnqFNjOWNGW0e9DchgBzuThhjg8mhV6bfxFsSGJ39jy/mp
	 0e9+pZdCnFWVLi6ebyBsxHlvfy/KT3g9hJqoYfIkHz4SM9MWGRY5OtIelXszN0fBHfG6z
	 BwVgu2mvis6ApYsDOJi4lbR/K6XuPYA99uugmNph4JZaR5oRbvCHEO82IQ8hYK/Kdcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 427241F00A10;
	Mon,  7 Dec 2026 00:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602601;
	bh=mQMsDCgJBfWiTo4444JSxq9Pyv8vQTC+BF8E1jnKkKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k5UQGtcj2X4BogY1KCkRbJXH9iKMgbvk9SP6FkmukbUIL0q4mgws2fQ+or0azoFIS
	 2pCAtSiifCnfqnox4sAdSboUO0op6Kq2ht/dhR2BwAcWFERVQ+ndT/8kgXCUxoQajr
	 954+NRyiD+v3dcnF0a1IP4yD1Ge69dXdOwA6yKXHHrG/jqUhxnLSKcwi0xK6au+wah
	 mMA42RQo3iOhHgzqimmUxYC08Fu1uSHVXvkdSad0ZruBo5S/noIo+EyRl/TOY9kf0R
	 FxzGv4OJD2Lh1LPztH9PXmvV9IbMMWKY83LHMtrytFdhGYsaq0O24sJ1M5Nh6f69se
	 2z32m39MPgygA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF849509F9;
	Mon,  7 Dec 2026 00:16:40 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 01:16:36 +0100
Subject: [PATCH 3/3] ASoC: cs35l41: Skip PLL setup when PLL already runs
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
Message-Id: <20261207-work-cs35l41-pll-v2-v1-3-0ac348a53886@dawidwrobel.com>
References: <20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com>
In-Reply-To: <20261207-work-cs35l41-pll-v2-v1-0-0ac348a53886@dawidwrobel.com>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1616; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=W3AZa6nDOsu42qgiXoosUMzF6yeAaDfdwuSZTR6FJRc=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL/npeeOSPm/SKJ9cmcW/6Yy6vxV3L9fG8l7C38UFTz
 7neJR2LOkpZGMS4GGTFFFn00oL2WAW//P7uxe9wmDmsTCBDGLg4BWAiF7YzMhydOi/9lVi9yJOT
 m8Jn6r3xYnx84yankqFIK+Pjnq6PIvoM/z2XdTj82urruDqhhZfdQVAhWevYjNQzVhVi/7o6L1u
 r8AAA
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
 sound/soc/codecs/cs35l41.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/codecs/cs35l41.c b/sound/soc/codecs/cs35l41.c
index 54700b225b36..669fa7ec2a8c 100644
--- a/sound/soc/codecs/cs35l41.c
+++ b/sound/soc/codecs/cs35l41.c
@@ -811,6 +811,7 @@ static int cs35l41_get_clk_config(int freq)
 static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
 			   unsigned int freq)
 {
+	unsigned int val, pll_mask, pll_val;
 	int extclk_cfg, clksrc;
 
 	switch (clk_id) {
@@ -836,6 +837,14 @@ static int cs35l41_set_pll(struct cs35l41_private *cs35l41, int clk_id,
 		return -EINVAL;
 	}
 
+	pll_mask = CS35L41_PLL_OPENLOOP_MASK | CS35L41_REFCLK_FREQ_MASK |
+		   CS35L41_PLL_CLK_EN_MASK | CS35L41_PLL_CLK_SEL_MASK;
+	pll_val = (extclk_cfg << CS35L41_REFCLK_FREQ_SHIFT) |
+		  CS35L41_PLL_CLK_EN_MASK | clksrc;
+	regmap_read(cs35l41->regmap, CS35L41_PLL_CLK_CTRL, &val);
+	if ((val & pll_mask) == pll_val)
+		return 0;
+
 	regmap_update_bits(cs35l41->regmap, CS35L41_PLL_CLK_CTRL,
 			   CS35L41_PLL_OPENLOOP_MASK,
 			   1 << CS35L41_PLL_OPENLOOP_SHIFT);

-- 
2.56.1


