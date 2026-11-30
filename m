Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077774;
	b=1rugTSY/dPRTQkuVDt/IX3O03O+Y1VCT/meet4kzRW3uZ8q8XgCXHRZ54L8Ji1ckix2/
	 4IDvPWSkUZP7qT2Mpfgfuv6Jb/bajMW9a9mVOMAu5Tfe1zzWAsxNOyS/IJnS6nrDis5mq
	 2hdRokXHeKTQt8bL/uXxe95hd+t7sWuhzgn+Tw98ZLPL7Cr/Zp9Rd331gGvzs1SzEzAAR
	 vZmvxWGOhkuwVFIhGEmbI34naNC15OsmyKqYcZICYnV9XMlriJNHIUtMaWHPoH4HqPPl+
	 EVAPb5vNEW3j+Ac26/LgDzv73fIndloU2MHebRhbu4IF44KHQDaNEawgnU2PWwREj2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4wVRR8PvroYISRnFB3J680d53wXshSfu/tOI/QS5RY0=;
	b=0lbdPpbtwt63Pvxc9MicvW8gAnnsb8XlFGwfx3X6WxQxpLqmvR1a+OXYMQ/gPpaVwDdZ
	 IqSZM5MIeliJxGxZPYpKSKbCD+fRfUiknSY/9Zwgii5XH1tMJQfJnTn03cIiR+byFdPWl
	 oga8J5MvyssIu3p42adAWDKGNvVG0GEfZjLJZqwqX26T3xfMzYWJqyn+9L9wST50c6ze+
	 /e0IEoiApI87C6Q2lmtvYOQ0tzrsbWbejYm6jfQjgYhCEye7pW09SPeATct3bzydZ1rek
	 dV97Tj8jqmi/usk6mR9cK9HDvffSzJncQkBeHfcqwzwx9XnWdvu1OnqACnfksMdOU/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6AeDFlJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262EA606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6AeDFlJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077773;
	b=SaPWlTDuuCx2Na9roY+yDwOJtZTF9XSqgUjMU/7HNqapj5pvUwYPlEiOtpXyedchwdLi
	 2gqIVney/bpsK1sEx1LD8WBnhaeCj03hcztC8cgbGGXgCguUR6APPUGlW1PMMGnBY424e
	 XGgSjn9fcbYcaimkIsobC2BrVXIbZ9R6yUVypZFeZdw/ic2/31Gch/4vwzFIER3jte5tp
	 Jy6LPGPg4WORrQrcNbMdRuc1GQOiaLuEf+KcDqr983T3roYl9+JGJAzML/xdEdZ6uftLD
	 0Wspltbg/d8lNBzQtyNBx3Lztigz5v27cP/tgP/15E+oxbzMuLbvDawnmGRhCWiDvFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077773;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4wVRR8PvroYISRnFB3J680d53wXshSfu/tOI/QS5RY0=;
	b=CjNr+WD+zwNN/5m/besCw7s3fXxDEtWqbjPjEHYgPa6JiPUcNRVooQoqK3v6a8iMHCHw
	 6ftDDywcwS2KiA7cfsop+O+JSSZyp458HHR+OC+0ai4B0CUHGPJaZkPEqVrNq5fR4yPxU
	 fPyj0QN+RTSss+PjRbIoZ3Sjkj0pcazsvicbTJg8O2Ilt1sI4CgPJyfXL/OqjaQE4qO98
	 JY32MrTR7i2HWEFsQQI2Enm5q04FBV5vxsLw9jfNKHEZc8QSdgNxxgp8BsoGD7nGGNlTy
	 Xh8CQbV7oi7BF128a7eytWz3pTprUFQeHAtZ8nV0rzptJOLWv5IWkz5v2cwTEnphpaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B47311F00897;
	Mon, 30 Nov 2026 22:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077773;
	bh=4wVRR8PvroYISRnFB3J680d53wXshSfu/tOI/QS5RY0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=n6AeDFlJQSddoreaRRINxEE+oyv+QynhhPG4h9NHdQqbui7Q5aShr/shlu/pql3hy
	 FSq/9gmwX3ZpqzTmA6/OzPj88XTWAcXn6JGNswRX2HDbjdpwx4NFb1+5NQo8QiWFmU
	 Jfis3/SdKmZdm16J0EHj2kba+yFDeaDXE4TMoLJ3jQWHGfwlKsLNGdWSYCKp4Y7Q/4
	 PneEd1Wr2HOmRzwOsl1PfMC0qqHR5RRDlCOamB4UwWdTjsk76Fwdo2YeuUbvQZFpRp
	 gVAjSizng+nt3sYM3aMGbwZCgRG9X0UBqAuuMvkGgOMSawFw7m4fWWa+BlaQQ2VAvu
	 1k6GSD9pRzdyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49CDA4EA0E;
	Mon, 30 Nov 2026 22:29:28 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:29:26 +0400
Subject: [PATCH v2] ASoC: wm8994: free only the mic detect IRQ that was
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
Message-Id: <20261201-s2p-v07-v2-1-80d13362a61b@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw6CMBBFf4XM2hKmpDxc8R+GRR+DjIlAWmhUw
 r8LuHR5knPPXSGQZwpwTVbwFDnwOOwgLwnYXg93Eux2BpnJAlHWIshJxKwUZaVQqc7IXDnY7cl
 Tx6+zdGt/HBbzIDsf88PoOcyjf59XEQ/vvxpRoCCX1xaNqwpHzdN8Fs2ptqkmaLdt+wLhB+pYs
 wAAAA==
X-Change-ID: 20261129-s2p-v07-785155fb235d
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077767; l=4461;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=k5Nnfkcu1F4iHoTZJxpIeJeeJ0pVWVrwttx3/qLKUEI=;
 b=He1GQssic9DEtFp3wTi4foAM+LitiohjMWfM4eyNk2vIt8DMGxI+NGS4fzjkqd60sZG2cHuNo
 DnorBGcsCW3CfCucL3zmOJkRb2gQxBuoQq8tKuz7WEGrZ0MhErorne7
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
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
Changes in v2:
- Fall back to the internal MIC1_DET interrupt when the platform one
  cannot be requested, and free the internal one in remove() and on
  the probe error path only when it was requested (Mark).
- Drop the Reviewed-by from Charles, the patch changed.
- Link to v1: https://patch.msgid.link/20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae
---
 sound/soc/codecs/wm8994.c | 41 +++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 59a5e7f9d4b8..6090b5458a1c 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4280,23 +4280,31 @@ static int wm8994_component_probe(struct snd_soc_component *component)
 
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
@@ -4336,15 +4344,18 @@ static int wm8994_component_probe(struct snd_soc_component *component)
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
@@ -4587,6 +4598,8 @@ err_irq:
 	wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_SHRT, wm8994);
 	if (wm8994->micdet_irq)
 		free_irq(wm8994->micdet_irq, wm8994);
+	else
+		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET, wm8994);
 	for (i = 0; i < ARRAY_SIZE(wm8994->fll_locked); i++)
 		wm8994_free_irq(wm8994->wm8994, WM8994_IRQ_FLL1_LOCK + i,
 				&wm8994->fll_locked[i]);
@@ -4622,18 +4635,22 @@ static void wm8994_component_remove(struct snd_soc_component *component)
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
 	release_firmware(wm8994->mbc);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v07-785155fb235d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


