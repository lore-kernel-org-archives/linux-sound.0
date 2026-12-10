Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903190;
	b=XREVC+1b8YcCI47bmuAHWWlY8Z1WH+3RgG9dGrxfBirlYBlu6ZmHoV2o7ChOo4/5+Djc
	 rXE1oWrMHuMDTe5Dwe28jdFqMNDZlY6LJCynm63FBIyNJUhOnuJOJyMz8k3Bs+P22vg/m
	 yjmY9O1jN5b0Z/mWrYIuaCn3zC4QJkzNMwidqjfLpJdyH0iJ96PDDxOX53tJC5enRVb/9
	 bEJ3OSeGHd0qxmujcqlRZ6i0vs/qm7/ugBJfJbthaYunnWrbdzFI62aNDjWXaJThLnsHf
	 BLJVcYb7yW5NorNfdTvUO8JcfFAO92MlvCdFT6ajjpfrvtzNMrfox6xp7pOkziLKBLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903190;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=utceXF0V3EkkZyuy1ZWnIKxYb+Pk6zaCu9C+dISL6Bo=;
	b=qxbOumfGDcs/6Sww/Qlg9urkcs0uoP6rtgxDQMrp8WFAA4paUYQLakkAHCd2KGMdnD4R
	 tMoTi3c38uZnnCommo9PY7RdOpJdDAPcibyf0A3R9wAhmR0vPjnxErEZh6PxD5JhX24Tg
	 i2YtQivemMozpv31lfnejt1HnLMoLBnqWwSmCvXVbxXLVmUS8jrl9Iu14dIIf9HCZ7n7I
	 sdrXVCePZKEh3AU3X4nEssoQ5bkAxktxdjc/H1LgYwuXdf8dJ2klzyBD6XJmLA6RxpSqU
	 e4W3BhHqPoM2APkwjVWPeGZt6hHVtRFytCtNd1LNSgF4zd2RaO4RqWquTgKzsleO6fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXw5rYgS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCFF606A32D;
	Thu, 10 Dec 2026 11:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXw5rYgS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903190;
	b=uD6XWr0kRujd/9N8Ypx/9ImXbM+3x/tAhD3T1gHzrM6yR8uoPx7RZBrBaRGu3dei9Rx8
	 xqng1PIR7CDVRVvAo+Xg6ZKjt9saCFeh1O4dihooPz/w7BAxugYOdI8E9Y07xeU/CGoau
	 KIHZ/pb4Ai3ok0SrBz1LapmRIPkVf0wWld/S3dOBDEisO3Qmj4dNX3LIog08Zq5Gh8wck
	 lTa/cEyI3WRWq++zPg48MoEKdMlCORwiVF1Q+4d8DeK+QUr4XCDJ8myBSWFTSk2LqQ9Wr
	 tQyd/Il9vGB9GGSraSgTQcb4RLw7wKsgkQUAZ4jruKXuuEdyhsQSoia0sRvD8h/kHNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903190;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=utceXF0V3EkkZyuy1ZWnIKxYb+Pk6zaCu9C+dISL6Bo=;
	b=QZiX1EWpE8e0rq/sOA2M8RZqRjV7KVuMITwuXVoCg6ZfSpX+4SBRptC11WLAjw3VmJLE
	 kKEFM0RqKoaTB3EzrHU2yY9DmcVLEEbPamVBb253gz7x7VL5yJb8ej+AOD+XzZ4UoN3U8
	 qChrX7P50TDwNjxHMk7QwqwkGgJMHRns1jZ6z7bSgIRletk3zw/F3lurM1qc0u6YXZbdS
	 5zjgtGUBvbrKJToaTt6jo/bFtEEXsy31JI++rdq4UCW+rXQpcc8NtiLpnZqz8kUyCsfRy
	 NaiOy53Cr/0/7Jm/+5VgwJLY9tLSKO3T/A+d0bKL4pGC10Rm5OSa9GK8decbwkP3Hwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20C001F00A04;
	Thu, 10 Dec 2026 11:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903190;
	bh=utceXF0V3EkkZyuy1ZWnIKxYb+Pk6zaCu9C+dISL6Bo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BXw5rYgSzuqzpZPeeEAxUzmgCM1xHeKGR57KZvX6EfcFIkttIR6tGT5fyYQirobU4
	 q4qdXsvIYVcl33A3f2phjWE99jP1o5z+P4BFUs7qnUQI13dIat6zWzA1yYcm7jqLM+
	 dSqU0bA3c8ZEPdxD+8ps5OqMaoG9TCj9sFGbp6CpCnzIiUIWCbk9p/jz4mhuaeZtsS
	 crZ4CIdG6F7NAdqmlj5NkfCcD4Lk24uKAUJQMZK9ZryfbBScLzxIWKjDFUnjEBl1dJ
	 E5TC3WgvTFcSVrf+CfTbkZ2/ZH6h0kErO8CGyxJ1MEn15dv+LRv0PGvfzztQ9ZleRu
	 dFBzplOq3RyyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B2DB51FB9;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 14:46:20 +0300
Subject: [PATCH 2/3] ASoC: tlv320aic32x4: Fix PLL P=8 readout and optimize
 P divider selection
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
Message-Id: <20261210-tlv320aic32x4-fixes-v1-2-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903186; l=3459;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=5VLsDgGzQQX4JhXAUOENU/X3zJu3DhxuJbl5UMgxP6M=;
 b=dcpJi9OscvdiMQLCfnOKI1aLPDWyWMCTMAoLnX8fuceclq8QwwhELLjrDVLCJL5h12+ZYw/PL
 8i5o2Lc45r1DzO92mqFByBmPNbndkckWSKKdcFkmQgfem6mf7Yeuld8
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru
Content-Transfer-Encoding: 7bit

From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>

In Page 0 Register 5 (PLL P/R), a bitfield value of 0 encodes a divider
of P=8 per TI SLAA463B section 2.6.2. Handle settings->p == 0 properly
when reading back PLL parameters.

Additionally, instead of always picking the smallest P, search valid P
values in [1..8] respecting datasheet PLL_CLKIN limits (512 kHz..20 MHz
in integer mode, 10..20 MHz in fractional mode) to find an exact integer
solution (D=0) or the smallest fractional remainder.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 sound/soc/codecs/tlv320aic32x4-clk.c | 65 +++++++++++++++++++++++++++---------
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv320aic32x4-clk.c
index 8fa8e69f1f72..60860255ed5b 100644
--- a/sound/soc/codecs/tlv320aic32x4-clk.c
+++ b/sound/soc/codecs/tlv320aic32x4-clk.c
@@ -87,6 +87,8 @@ static int clk_aic32x4_pll_get_muldiv(struct clk_aic32x4 *pll,
 		return ret;
 	settings->r = val & AIC32X4_PLL_R_MASK;
 	settings->p = (val & AIC32X4_PLL_P_MASK) >> AIC32X4_PLL_P_SHIFT;
+	if (settings->p == 0)
+		settings->p = 8;
 
 	ret = regmap_read(pll->regmap, AIC32X4_PLLJ, &val);
 	if (ret < 0)
@@ -154,35 +156,68 @@ static int clk_aic32x4_pll_calc_muldiv(struct clk_aic32x4_pll_muldiv *settings,
 				       unsigned long rate, unsigned long parent_rate)
 {
 	u64 multiplier;
-
-	settings->p = parent_rate / AIC32X4_MAX_PLL_CLKIN + 1;
-	if (settings->p > 8)
-		return -1;
+	u32 best_rem = U32_MAX;
+	u8 best_p = 0, p;
 
 	/*
-	 * We scale this figure by 10000 so that we can get the decimal part
-	 * of the multiplier.	This is because we can't do floating point
-	 * math in the kernel.
+	 *        Fin * R * J.D
+	 * Fpll = ------------- ; J up to 63 (55 if D != 0), D up to 9999, R up to 4
+	 *              P
+	 *
+	 * Per TI SLAA463B Section 2.6.2 (Table 2-36):
+	 * - 512 kHz <= Fin / P <= 20 MHz when D == 0 (integer mode)
+	 * - 10 MHz  <= Fin / P <= 20 MHz when D != 0 (fractional mode)
+	 * Search P in [1..8] to find an exact integer solution (D == 0) or
+	 * the lowest fractional remainder within datasheet limits.
 	 */
+	for (p = 1; p <= 8; p++) {
+		unsigned long pll_in = parent_rate / p;
+		u64 mult;
+		u32 rem, r;
+
+		if (pll_in > AIC32X4_MAX_PLL_CLKIN || pll_in < 512000)
+			continue;
+
+		mult = (u64)rate * p * 10000;
+		rem = do_div(mult, parent_rate);
+
+		/* Fractional mode requires Fin / P >= 10 MHz */
+		if (rem != 0 && pll_in < 10000000)
+			continue;
+
+		r = ((u32)mult / 640000) + 1;
+		if (r > 4)
+			continue;
+		do_div(mult, r);
+
+		if (mult < 10000)
+			continue;
+		if (rem != 0 && (mult < 40000 || mult > 559999))
+			continue;
+
+		if (rem < best_rem) {
+			best_rem = rem;
+			best_p = p;
+			if (rem == 0)
+				break;
+		}
+	}
+
+	if (!best_p)
+		return -1;
+
+	settings->p = best_p;
 	multiplier = (u64)rate * settings->p * 10000;
 	do_div(multiplier, parent_rate);
 
-	/*
-	 * J can't be over 64, so R can scale this.
-	 * R can't be greater than 4.
-	 */
 	settings->r = ((u32)multiplier / 640000) + 1;
 	if (settings->r > 4)
 		return -1;
 	do_div(multiplier, settings->r);
 
-	/*
-	 * J can't be < 1.
-	 */
 	if (multiplier < 10000)
 		return -1;
 
-	/* Figure out the integer part, J, and the fractional part, D. */
 	settings->j = (u32)multiplier / 10000;
 	settings->d = (u32)multiplier % 10000;
 

-- 
2.53.0


