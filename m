Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378801;
	b=NwwF8Hvz9hQmdb5I+CMC0c5QhQDapESZgCjGEbBBdCbAzT/GHimarR17j2ss6GI9u6b7
	 DM+cRH9AhregYa2dDDVCjZbwG7+VwRgXEkgkFLYzr4mnf9ijBObHjzSr2kbiagzRHi33r
	 CUwsaFk9ssfMoGHxzb3kmhBuBJgvgWhj/CKtS2N5H+qIIKi6nuYVQEBC36YQ8dwXGis1T
	 u236wcrhkoCEEwuGhEmdx3Mr4DN5/VYg8zDu/rr+0B+GESpzIUHZ3eNhY5swGewVBvqU7
	 xXW1TXYgZZV31jIKcqCiKOkCScfCVhIbOhlz95VjBo5DWn5/ZN0dwyj+xeKe5ldcang==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SXd54Q9rZPJFDxtTOI8aDcDdPXz6MmKoOGhPQYiFkWA=;
	b=m0+PxBWjoSZ7cdVuZSgky7fPFlYTaLINSbgqvfwbzLgNa7KewnVzm4Yuv6jNx27nC6o8
	 Vls6ckviRby1qIVt7eShd/D3rI3Mk/yBdONkcjCNoHLccu8m6dcbLHVqeWSPCEYxNM4JJ
	 3s9uYzxDW0DTMbXaCmXpwKXtSryBfa6Pd03If8Jui2kh394DWcaUtt3ChmWtVveeq1v06
	 81h759lqQygQMEorh1StSO1OlphSBS/vsW6hqEJrhYADErfWmePdlg+S/+DeA7u0oYSSa
	 bTyq1gavRpFnXfBsC2VM7scLl8/Pe7w4VRF+X7Jb9y70VzWWiLWhz/vx8BzYqGFrfHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OshU03W4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C5F606A326
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OshU03W4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797378801;
	b=FaZ4wFPFQiglwAMKUvZg9sWbz0kammUivu07cpJsem5BVK0Beb5YDRZWnUUoqZvTncc+
	 FyfuiTwSzpdHOz1Dbyx30w/HyXXr79e4Wydi+no/O9hGdMe7OYf7D+sp+aCciDJgZ3Q1K
	 ZChkK9Gd/Q/fsWX4OTX/uLiyWZONyMrC/XnMGFKPmE6t2W9K/0gtNkdTbD/dKQQ83lNaW
	 hz0ho2/V36puBHEsW6Y7abPtIj2fFD5KljIpiTZlsqobAZq7l5vrWy3KfZVAKuuggPXjv
	 p4L9HTqTeWxjtfGXgZAEHn4EVUotGKXSNHC3+32upPAUQaWFToUx5oob9wyfff0ViSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SXd54Q9rZPJFDxtTOI8aDcDdPXz6MmKoOGhPQYiFkWA=;
	b=MgmpGkLF8FvRyJLVsaKU12iQlzYvfhJ8BobMWZ5AICzBE/fFrOZ8k1ryrMTIZspAVEGx
	 5ciyq6lbvOMx48QZZ2+jfDN/Qj2jDVk8CQHNXNzXhNEjZQJSQa6PKO9gyDIuPSnMT3WoF
	 XbrbftTQXLqiL/Wh2cRmQ8R/YvbielMqvk+BGD+e7Lk6wkTWLePVgFacTN4qYD8VITKry
	 ePm51006DRDMkAteNZzQTy69zjA1zVnINd8ZYuFfr8kExVEn4uxY+kTAUdqlQU/tyFDnh
	 dWPG+09xwa4grTPner0XOT7soyPqloWzFyDqhg78puPwR7K3HnTJkoWi13hgQvPGDVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11C141F01566;
	Tue, 15 Dec 2026 23:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378801;
	bh=SXd54Q9rZPJFDxtTOI8aDcDdPXz6MmKoOGhPQYiFkWA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OshU03W4PAv/re0RPqnqr4Sc/q3LuGiHJZq9k/GHcgLoBTy2PxrKDNDSd7uIme7Z7
	 OobJ2TLufh6VYIkNrsFeRCFzEatymmFtutyle2ClaTkm9azq9gGBQ18vRe8GFnvbMk
	 DuG2Wh2cr8d66QOgKRlax0OpFI1ksBHVHj73TKsw5ACXVKa2mk+BTy/K3Dx48FT94z
	 Zer35plL/0B5L2UduUeBzVJTn55fi/KcLG6tiClvvRouUUAUcV9uM5iDmTOH09QyGR
	 jLok1YBcSIKb1S1WP33MjQDreJ0swXNHloHNOBUCPzx+dnc+LWuGYK8DOvaJQX0J56
	 OHys+b9dgJyFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9726F543E9;
	Tue, 15 Dec 2026 23:53:20 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 15 Dec 2026 17:53:21 -0600
Subject: [PATCH 2/3] ASoC: rt5682: Use the I2S1 data length value for 8-bit
 on AIF1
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
Message-Id: <20261215-kbug-l2500-v1-2-462996521f68@illinois.edu>
References: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
In-Reply-To: <20261215-kbug-l2500-v1-0-462996521f68@illinois.edu>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Oder Chiou <oder_chiou@realtek.com>, 
 Derek Fang <derek.fang@realtek.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797378799; l=951;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=oZq1DoeIvYr8/FZNLOATFm3TnNaIxDjqlw0sGA9K5O4=;
 b=ovkrXOv/6VINL58K+CEL6CDOwP5VZgBvU4KRnAhWKIBBSTt0Ouo+IzClMLUlABNhzn+PjaM2W
 mG7CeImwlPOBIg5I1WnNGzYkr53gXUQExt3KDa3BiJZQPYBRYEFJUlW
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rt5682_hw_params() sets the I2S1 data length field for 8-bit samples
with RT5682_I2S2_DL_8, which is 0x3 and means 32-bit in that field.
An S8 stream on AIF1 is therefore configured with a 32-bit data
length. Use RT5682_I2S1_DL_8, as the other widths do.

Found by a static analysis tool.

Fixes: 0ddce71c21f0 ("ASoC: rt5682: add rt5682 codec driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 sound/soc/codecs/rt5682.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt5682.c b/sound/soc/codecs/rt5682.c
index 1aceb08b280d..9a10025d6059 100644
--- a/sound/soc/codecs/rt5682.c
+++ b/sound/soc/codecs/rt5682.c
@@ -2167,7 +2167,7 @@ static int rt5682_hw_params(struct snd_pcm_substream *substream,
 		len_2 |= RT5682_I2S2_DL_24;
 		break;
 	case 8:
-		len_1 |= RT5682_I2S2_DL_8;
+		len_1 |= RT5682_I2S1_DL_8;
 		len_2 |= RT5682_I2S2_DL_8;
 		break;
 	default:

-- 
2.56.1


