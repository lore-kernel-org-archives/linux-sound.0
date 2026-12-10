Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905222;
	b=oXtgmBLWcipmtXfZN6nYk0x/hc4G9InBiIHLkY/FjdZzQi/rvD08KiFai1Dujq0bLyMc
	 2KW2Vc9QxEMkAZtDVRp0Gcnd1VYWt4PazRCvAupKFSma3OI0DIzGNaPzNvOEcApqvNFWJ
	 jNGGdG645Fm/46CYHYRuXXfCPXL0foqQ8EmhPvksM4a2UgF7BLGgXp1bWw6AuFo3ANUAu
	 IEtcvQV0wh1AUh5vHipbPNsM40Z8bB0VFvmFCVSL26CwoXOfszJpyvZNMMI4S7QglLdgw
	 t+oEVJ4btAWFpzNI7kdZ6LKuUTAuYNSvaCbTSt/h0H7axXmCmEwo7SWDFWRznmPtgRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905222;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q/FB+mWBvSMNU+iYTpHg5DI53oTHV5AOHVRPeWx70g4=;
	b=RylyCRmfRa8XpOf5srxZGqsMW7j+lJ/x2LZ2YY+XYYVAc4YQm2Qo09psMIXbsGehJb16
	 +OCcfYV16uGc3zvY2Rn4Rt3yBkiNXdGXh8RHXOH4dMTwPAaR31Q64Slp6KmRVXGREQCex
	 TzjBr1E13VKCJD2OTy3zR4pDzALvpVGhFzsBs+P0OXIDspmKgkxNxlSvA39CCg8NZju0V
	 ZeEGOQ3u1B3SZEM5W8qTnRnAFaIAKgR99rVW3kTh9TdWrTuuRJlIu09VHTF6xopwxb7F+
	 c3DwfWuqENOI38Gee1dX5lJwm3X1h8TTSUwpnrlidC1RRmcNKKXNRWctQMCWx4BR3Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Y+3eD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E92B606A331;
	Thu, 10 Dec 2026 12:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Y+3eD5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905222;
	b=uYbzIxpXb4BadM8NCn6/lM8JSpf2PecmvB+aT7zkNvj3+zaRTHsj9DD3MlQ5g0e1Ic2b
	 kv0kMigTresq6CcsoEHgGl79qQjZve9bRFpxjGErY8vCSPoG9Gd2H3VzHS3POhVmrV/ZI
	 jq1GZhKQriOtqklW1zdQgpGFV5G2bMFX+LUUuShsnS2l1/RvTKdwPMeZj/j0FmwRG+9wz
	 wcrEQa09sxUCNSwQiBP6UlIh/XcNqg1QrDyctVemLBLbkn0JiZhRv+bV/vEXWUYZ4a5B5
	 0WngUvVVjoZt79witCrdXKyIfahTvVPBk0nepTAWbJjzt8q4FSvKF+g+cK85zp8/OGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q/FB+mWBvSMNU+iYTpHg5DI53oTHV5AOHVRPeWx70g4=;
	b=cnfsa2ORm3VWzxChF8VTXnmzTtJXuMhYZ6tchj5fTaEOdgE80AqNieOE2jJCw/L41axq
	 RjFzKaLeVQgwcqGNWIzLiXZJTkhhIWbGoBM5QmZJkwSWc2wnicupipL4exhrkIss/ZQe8
	 S34a51B1ufWlDwTaU2E05PivzUbFothwZP3PVC+w8Tjl4IRKM/ddBpta+qMTdIXLxAuLS
	 14Ua9TJMMPQFkzGbvbNxQd1mJ+ae9tAaFaq19A5z18oYMD4m/X8p+imc7KgQBypCZ581q
	 QBfIEuDubjSmOec5hG68UOOceVj4rnmMxqnHMzPAcPiPaBE4T0RqIEqTf2YGJxXaDgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBDAD1F00A12;
	Thu, 10 Dec 2026 12:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905222;
	bh=Q/FB+mWBvSMNU+iYTpHg5DI53oTHV5AOHVRPeWx70g4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K9Y+3eD5IHw3mAG0V7rN9ua06oXwXVh00rB+w6Pc6vcPiVJc3qufEoJtGXBn7ljGH
	 r4520UNtNcl1zQ1+NXXCKyMC6GeMjcmeGZU0s1dzoGi1Bl5DmopHVY2DZvY7BGZx18
	 3TbFhv4+ikkg3SpPQfoZyr1T6w70nAz+V67S1fucb2UkTMJLn5EF5/vhIsSYGk2EjB
	 xqeLzst6+MloGWbHkI/6YpcaNerV+5H7VyfLaI4SS8i/pIwaXNORumu7TcLXyY3EXr
	 oiUU+nkobmgx7ItPXcJlifS+3q5eKHRhECXTkUiabQAnH/BtTluKFYsD/I0ri8YGBA
	 cpkyYEayv5OtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64CD452014;
	Thu, 10 Dec 2026 12:20:20 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 15:20:01 +0300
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
Message-Id: <20261210-tlv320aic32x4-fixes-v1-2-da719255f913@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905217; l=3790;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=U7P8q0bLtg9jiBWW84KwW0n0RDpVKAqoKozH4aDITn8=;
 b=SaJZmRMTqAB/9rL5mG55lZbxSAzMNshcSKBLbaZ+1O07mQc0EzWAeTwEiOjzLekpO++hStbT6
 N6aI6clWn4PBgI6GWZPiqvQMu6DLJSqrOJIMsTF06i7MSN0yCVJP3Vo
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
values in [1..8] and evaluate candidate (P, R, J, D) tuples directly
against datasheet limits (512 kHz..20 MHz and J in 1..63 for integer
mode D == 0; 10..20 MHz and J in 4..55 for fractional mode D != 0),
selecting the tuple with minimum frequency error via
clk_aic32x4_pll_calc_rate().

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 sound/soc/codecs/tlv320aic32x4-clk.c | 83 ++++++++++++++++++++++++------------
 1 file changed, 56 insertions(+), 27 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv320aic32x4-clk.c
index 8fa8e69f1f72..390d7c24835c 100644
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
@@ -153,38 +155,65 @@ static unsigned long clk_aic32x4_pll_calc_rate(struct clk_aic32x4_pll_muldiv *se
 static int clk_aic32x4_pll_calc_muldiv(struct clk_aic32x4_pll_muldiv *settings,
 				       unsigned long rate, unsigned long parent_rate)
 {
-	u64 multiplier;
-
-	settings->p = parent_rate / AIC32X4_MAX_PLL_CLKIN + 1;
-	if (settings->p > 8)
-		return -1;
-
-	/*
-	 * We scale this figure by 10000 so that we can get the decimal part
-	 * of the multiplier.	This is because we can't do floating point
-	 * math in the kernel.
-	 */
-	multiplier = (u64)rate * settings->p * 10000;
-	do_div(multiplier, parent_rate);
-
-	/*
-	 * J can't be over 64, so R can scale this.
-	 * R can't be greater than 4.
-	 */
-	settings->r = ((u32)multiplier / 640000) + 1;
-	if (settings->r > 4)
-		return -1;
-	do_div(multiplier, settings->r);
+	struct clk_aic32x4_pll_muldiv best = { };
+	unsigned long best_err = ULONG_MAX;
+	u8 p;
 
 	/*
-	 * J can't be < 1.
+	 *        Fin * R * J.D
+	 * Fpll = ------------- ; J up to 63 (4..55 if D != 0), D up to 9999, R up to 4
+	 *              P
+	 *
+	 * Per TI SLAA463B Section 2.6.2 (Table 2-36):
+	 * - 512 kHz <= Fin / P <= 20 MHz when D == 0 (integer mode)
+	 * - 10 MHz  <= Fin / P <= 20 MHz when D != 0 (fractional mode)
 	 */
-	if (multiplier < 10000)
+	for (p = 1; p <= 8; p++) {
+		unsigned long pll_in = parent_rate / p;
+		struct clk_aic32x4_pll_muldiv cand;
+		unsigned long actual, err;
+		u64 mult;
+		u32 r;
+
+		if (pll_in > AIC32X4_MAX_PLL_CLKIN || pll_in < 512000)
+			continue;
+
+		mult = (u64)rate * p * 10000;
+		do_div(mult, parent_rate);
+
+		r = ((u32)mult / 640000) + 1;
+		if (r > 4)
+			continue;
+		do_div(mult, r);
+
+		cand.p = p;
+		cand.r = r;
+		cand.j = (u32)mult / 10000;
+		cand.d = (u32)mult % 10000;
+
+		if (cand.d == 0) {
+			if (cand.j < 1 || cand.j > 63)
+				continue;
+		} else {
+			if (pll_in < 10000000 || cand.j < 4 || cand.j > 55)
+				continue;
+		}
+
+		actual = clk_aic32x4_pll_calc_rate(&cand, parent_rate);
+		err = actual > rate ? actual - rate : rate - actual;
+
+		if (err < best_err) {
+			best_err = err;
+			best = cand;
+			if (err == 0 && cand.d == 0)
+				break;
+		}
+	}
+
+	if (!best.p)
 		return -1;
 
-	/* Figure out the integer part, J, and the fractional part, D. */
-	settings->j = (u32)multiplier / 10000;
-	settings->d = (u32)multiplier % 10000;
+	*settings = best;
 
 	return 0;
 }

-- 
2.53.0


