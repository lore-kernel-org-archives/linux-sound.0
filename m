Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153131;
	b=mhtSO1Qk54R25jw6CgFYkVySrF1+rCjjAB9O67wIDvorCf89Teb0hlkucB6rMPUzAhCa
	 k4bIFlya2jCy9Nuwxgu5Y5YWm94vbc5Tx+HnV3WYx2p6SH3DL254ZANWyQGQQOy7Orwr5
	 A+K6aXu+2OPqFBoZmF6uwy4SEJvCh17E2QotcLbrIbtwxL4NOXyNV1eCcQAmRO2pJN2U2
	 hfOOdJn17l49aBlBHciX0J4dwl9nJSafRxS8WMbsfPkNnoJo/N+HrOyMRxX1SxnBtMA6q
	 JdyDCvrHvoDMhNygglP+P40VehvzjzdW1gcp0rkZO+6A9QDsfMpWRXbn8C8EryORRqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153131;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P8uhhMNw15+5w1hkvaN4pukJQ5Uy9e/gZb3ELJB5/1I=;
	b=5Uuh0TTfbyEvHuhQ4Yt/C9A2akvve2y2bVeMZqf3sh1o0MOAEDe1h+TXuypYMhYL5x27
	 0xS5SVBsPcinm6jhRcyESei4edyGXsc7z49le+Yat/K7ZacJbajpQhyvmutMyP3UDH84M
	 BOBvBnI21TPATnBtVfp/xkssBC7rY5aSnFtdq6eOLdhR4sMa/dE9AEf62xBKdwNulg+Wr
	 YuV6nrN9EY+0F168fCDvrJDIdRNARH9fDyEcbkvr9bcyy9MZ2Ui0Bh9/ligqdw1sJnQ82
	 YS0p5wiqLtzGhnGVaqJ71kptnsW/pKx4Y4uLVF9F6XKf64TdVoZqO2wHX6vnUoQxLBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IaCWKD/I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F47606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaCWKD/I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153130;
	b=BRwdKc97OGkuZtfXEpya1I0f075DnsWNhstHUoz/V8EacwSDCwk8c1vnk/1Khwhp6pY0
	 PBnJlhXUUtdin9J12enh4YfpKVkhcFf/c/8zZxkYXhyRGcGfz65M/JStfa/PBfrK7Ea2k
	 tJS8hGDOlj7EwLdCudRLf+5qazTPgy688izLYf+vGbdfzh/PdOyivoG6e8bqmlp4L2L2J
	 +6LET/1Y6M3P3MAfjFwDonM8/7QQWaa2j1pd9UkjPBRzdsiml8+1l2V40ShEabtL+kspc
	 u2N47BcVxNt7IEFQnoSGkvorV/Zc+VlSHwIuiCHfntc/d9XFq3g90APq71zsEEkD8Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153130;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P8uhhMNw15+5w1hkvaN4pukJQ5Uy9e/gZb3ELJB5/1I=;
	b=IyNLLFc92lR+rl5yCdO4gf5PQy/lZWKRN/4KOmwUTf5qA/GTz525ecje+g3dIYsyaweK
	 CWli7gjYWzC9nGpeXTdm+go1fjLQtrtkR+BW3eQaTNAfqpcsLm5wbaScaWrReCE73hv2m
	 HP2a9DabSpXYdY01xbgBlC2r+3RBrJqrORm9x9q1Jgg2Uledwm+Q8MvPBZ+moiBaFSqL0
	 RoVnMK0v4iNnvJ2UAU2mP+oJQOQlBMymwclGoPJLB+zrQ6lp7EQJybFNrtLL0YemMb77J
	 MImh4K6n9R9MsrhZ3OyAo9f99nRIpjNi4H7kmKytk2ty0oWHFiNjwQmmpr7Sr/QPusg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4EED1F0089A;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153130;
	bh=P8uhhMNw15+5w1hkvaN4pukJQ5Uy9e/gZb3ELJB5/1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IaCWKD/IoYDVVAtUun6/JW9VG3m0JChLIP9bo2RLnVlzSFO5Zn1jOZF9sToA4dywd
	 WPgzemagVXspoqfgFWPRlOFZ8o5Ws9SSGpKDQxpoyZdlLXW87B8ro/Uw32ZyGLLW0G
	 8izl41SmrIEZjJwiM1VYE4D5vaaLzr8lHc2ZWw2dISZn9DorpGG9kf3tqJc7q6wICT
	 tERFfhAW2r4kgsd/sF5O6boul26MdEf/8Yw3SoqjfFRSoDzRmR2+VG5I+G94/FvW40
	 +ogy6TM3jeR0fQydkVrfP6H5yzTtkjxs8MNyLUT8ecoUaiy84IoCszMsVsgOup4VdV
	 qrKnRZi4QCDeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 471964F008;
	Tue,  1 Dec 2026 19:25:26 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:25:22 +0400
Subject: [PATCH v3 1/2] ASoC: wm8994: free only the mic detect IRQ that was
 requested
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
Message-Id: <20261201-s2p-v07-v3-1-c6f80695b6dc@mbzuai.ac.ae>
References: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153125; l=3829;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=3qV2Y7G23+CBLc++dFmxWMj/c2Aq8uODKyRj4QSmSzw=;
 b=On6DL6qMLEH41njMSs56a8AYf67GrUcMXDsRDKAOvIy+7rVTUt5UaXJM3roqhlFIqmCYyDfsr
 hIiZ5xDD4aFDSYhPwjTIvJcLXM+ZHSjg9+3IWWD9kXBD7mnuCr5t3Ox
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

wm8994_component_probe() requests either the platform mic detect
interrupt or the internal MIC1_DET one. When the platform request
fails, it only warns and keeps micdet_irq set, so the probe error path
and remove() call free_irq() on an interrupt this driver never got.
remove() on WM8994 also frees the internal MIC1_DET interrupt when the
platform one is in use, and on WM8958 and WM1811 it never frees the
internal one.

When the platform request fails, clear micdet_irq and fall back to the
internal interrupt. On the probe error path and in remove(), free the
platform interrupt if micdet_irq is set and the internal one otherwise.

Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/wm8994.c | 41 +++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index fcaeff208eb7..20b78dc56fca 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4288,23 +4288,31 @@ static int wm8994_component_probe(struct snd_soc_component *component)
 
 	switch (control->type) {
 	case WM8994:
-		if (wm8994->micdet_irq)
+		if (wm8994->micdet_irq) {
 			ret = request_threaded_irq(wm8994->micdet_irq, NULL,
 						   wm8994_mic_irq,
 						   IRQF_TRIGGER_RISING |
 						   IRQF_ONESHOT,
 						   "Mic1 detect",
 						   wm8994);
-		 else
+			if (ret != 0) {
+				dev_warn(component->dev,
+					 "Failed to request Mic1 detect IRQ: %d\n",
+					 ret);
+				wm8994->micdet_irq = 0;
+			}
+		}
+
+		if (!wm8994->micdet_irq) {
 			ret = wm8994_request_irq(wm8994->wm8994,
 					WM8994_IRQ_MIC1_DET,
 					wm8994_mic_irq, "Mic 1 detect",
 					wm8994);
-
-		if (ret != 0)
-			dev_warn(component->dev,
-				 "Failed to request Mic1 detect IRQ: %d\n",
-				 ret);
+			if (ret != 0)
+				dev_warn(component->dev,
+					 "Failed to request Mic1 detect IRQ: %d\n",
+					 ret);
+		}
 
 
 		ret = wm8994_request_irq(wm8994->wm8994,
@@ -4344,15 +4352,18 @@ static int wm8994_component_probe(struct snd_soc_component *component)
 						   IRQF_ONESHOT,
 						   "Mic detect",
 						   wm8994);
-			if (ret != 0)
+			if (ret != 0) {
 				dev_warn(component->dev,
 					 "Failed to request Mic detect IRQ: %d\n",
 					 ret);
-		} else {
+				wm8994->micdet_irq = 0;
+			}
+		}
+
+		if (!wm8994->micdet_irq)
 			wm8994_request_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
 					   wm8958_mic_irq, "Mic detect",
 					   wm8994);
-		}
 	}
 
 	switch (control->type) {
@@ -4595,6 +4606,8 @@ err_irq:
 	wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_SHRT, wm8994);
 	if (wm8994->micdet_irq)
 		free_irq(wm8994->micdet_irq, wm8994);
+	else
+		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET, wm8994);
 	for (i = 0; i < ARRAY_SIZE(wm8994->fll_locked); i++)
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_FLL1_LOCK + i,
 				&wm8994->fll_locked[i]);
@@ -4638,18 +4651,22 @@ static void wm8994_component_remove(struct snd_soc_component *component)
 	case WM8994:
 		if (wm8994->micdet_irq)
 			free_irq(wm8994->micdet_irq, wm8994);
+		else
+			wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
+					wm8994);
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC2_DET,
 				wm8994);
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_SHRT,
 				wm8994);
-		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
-				wm8994);
 		break;
 
 	case WM1811:
 	case WM8958:
 		if (wm8994->micdet_irq)
 			free_irq(wm8994->micdet_irq, wm8994);
+		else
+			wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
+					wm8994);
 		break;
 	}
 	if (control->type == WM8994 || control->type == WM1811)

-- 
Git-157)


