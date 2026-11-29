Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937295;
	b=hx7Bf54WKiLLzwmpF4d+eP/3J3GUECiEV0CYxxTMZbi1Ss4wb/UrCT1bwGNfsP54p2Jf
	 ayyey2fEgZNrrTPR6jgMB0yUvrAMuKFBeeXVaNtDCC32ZwBPFDxCzHNen+LrcZ5uaYxL2
	 ADTnvl1ft5I0M6qLbTQIdkmcztRZWh5/2AmGswfuwdA6o1AqLv8+S4J+sWfEwFzmPZ83K
	 bw2TlDlaX/LkyMza84+lM5ApPt3pfUiqNxFs5fOVpjIOnnN0YnPfcATHj9qOy75DHF7vs
	 t9h91A1UoLHlXiveoLROs/wO/H2jO1ZZO/6BsUXGihYnhxz6gibNgLNcI3UJS7P1hYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937295;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VWyqHdXG2G79alq4jwGcS+yi4SMeYXvcg21aIFcbhXA=;
	b=rHgx27R95qTsxAfFfrNcSWmkpJiB4eI05+CD2TIuiIHe/JQ4jFFrnk9mEhFtixWazUgr
	 SCumMJfc3k9OSvxdePsN6G7eRpvQ9bPzfuufWfO6UdmqH3WJzwf73jxdv0LxtGiEb8C8P
	 PttrShax+OlRJB8WZP58L+nAdFhkQBRNnPMxQbBzUe3YRoW0mr+DJAvJ83nwV65EOTyx5
	 56DoxlzyQjUIPY8VLizp8kVcEFXwS+D9lgwwRYMY/mEPLckk0pT/9UTou6v+HTzymFh2c
	 UGc/YqWIG+rIe0nsj0Mk8jHccYm4G/ZrQF1zv1Z53FRhut93lx8woKcHo2xuFDGlKyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOjoUUWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8839A606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOjoUUWg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937295;
	b=fjMxO3Lp72+cBp7cIUrPcRcJhWcUn1P2I/myJqZRXkmDBkEBiJsMfr/3mAgUGXB70aPc
	 ZkEaVIdbdtHKyMixm4YK8GT2LjcLKnOdb/IfHtXO13ZoLrVofuIgYNpV+iueHa0Z+sb+Q
	 sdvOTPJ5uy1lKx8eADalCgMV6dmqSculrhPGrcE2OYY1BuilLE4mOdS5O/aOX7ESkhayl
	 G9qEalnz0D2R2bIYfOYj7ureG1IDe8OdioW915rZBIA+ro8ECVPGbYX+KUmQ3OcpTIgN3
	 l8NOTRfy6zpPyslDmj96OVpmmLiRIDm9/BDw90OrFi1/g+3Ulautqp+FXk5pfECwuoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937295;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VWyqHdXG2G79alq4jwGcS+yi4SMeYXvcg21aIFcbhXA=;
	b=geWHiQXujGiw/XuHGMJ1F9R72o7NkUhQnUJiBmNj+z0tCHMiXdTDRxHGByyHDQ6a0Slt
	 2G3F6alrY7LBc1Zt6NrNLsZZE4NfPzwS19HYhTyX3dpR6lGKN6X/cUkvrlmhvSqE52WV3
	 rVs/b5D/Y6frL4zLE7oAFRsdetuSJWdtvGORhLUTJznzTP+Z73/x6BMYfpYX+D7+i+CND
	 Ewjt936NikcWD3VwNfMCnEs3opPMq9C0ez9WVLOo0XPTAYb+T1C8d5O+mN6Bu1u03KwWC
	 PwlEkNjekaKUcKlGdbiXj4elLF0D50ktaTEcwcUdZ4W5wFeL5Zrv3WV3P+khMfIZWaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 296001F0089B;
	Sun, 29 Nov 2026 07:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937295;
	bh=VWyqHdXG2G79alq4jwGcS+yi4SMeYXvcg21aIFcbhXA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dOjoUUWgpXfGXFqVskZc9LXa1jTD9YQLHkZMIKYLvpHXCucXdfpa0uXLgVGIteP/B
	 I4g6hFZW7S1lHxha18wysAypnTGT9bujt4th4rBjOaGgvJ7Qb51f8x+Jw/dk6xPtTw
	 nJzHVcyYPXje4TDe1peZa2C9EbApmAatJf5tJHqeEPtARjEPHWEGJmff4ZvDAE5vJ6
	 PqVlJ4jJjW9aFrVESmAmrhZLiKuo8BLEas5T2eARmwPyl6uTyfxvLCWEV6w3keqOug
	 1cK1sZr+w8kipqdvcBi/W9UVgjOV6FmlFkFYWi1MWJRf49fAdRTKbagZ84TTgYw3pM
	 jlZjMKf3KBIDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABD6A4E387;
	Sun, 29 Nov 2026 07:28:06 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:02 +0400
Subject: [PATCH] ASoC: wm8994: do not free the mic detect IRQ when its
 request failed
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
Message-Id: <20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuiI1W8ili4TBkLpINIxLsrl
 l/yn3OBkGcSKKMLPB0svMwBOo6gG5t5IMV9MGCCmdZYKMFVHYlVNjfaGNdianoI9erJ8fk9VfV
 v2duJuu2dw30/7E9HYGsAAAA=
X-Change-ID: 20261129-s2p-v07-785155fb235d
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Mark Brown <broonie@opensource.wolfsonmicro.com>, 
 Liam Girdwood <lrg@slimlogic.co.uk>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937284; l=1916;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=v1Jrq6LoYTwsiI1YHZU04GyY+fkcccWpt1PWI0mK1LM=;
 b=MCrvY2cTWCGV+iFLdQbGZgZC75h2le1CMEYV5B/FCX8+Par9pkiA9VM3MK98e8YtWvixEEGId
 pZduDJ9ZCqkAaYZ6JB03dHu/LPhbcTadz4aXGppNeR8fGJgar5d0DU4
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

When request_threaded_irq() for the platform mic detect interrupt
fails, wm8994_component_probe() only warns and keeps going with
micdet_irq still set. The probe error path and the component remove
then call free_irq() on an interrupt this driver never got, and the
IRQ core warns "Trying to free already-free IRQ".

Clear micdet_irq when the request fails.

Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 sound/soc/codecs/wm8994.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 59a5e7f9d4b8..a6426ef3ca17 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4293,10 +4293,12 @@ static int wm8994_component_probe(struct snd_soc_component *component)
 					wm8994_mic_irq, "Mic 1 detect",
 					wm8994);
 
-		if (ret != 0)
+		if (ret != 0) {
 			dev_warn(component->dev,
 				 "Failed to request Mic1 detect IRQ: %d\n",
 				 ret);
+			wm8994->micdet_irq = 0;
+		}
 
 
 		ret = wm8994_request_irq(wm8994->wm8994,
@@ -4336,10 +4338,12 @@ static int wm8994_component_probe(struct snd_soc_component *component)
 						   IRQF_ONESHOT,
 						   "Mic detect",
 						   wm8994);
-			if (ret != 0)
+			if (ret != 0) {
 				dev_warn(component->dev,
 					 "Failed to request Mic detect IRQ: %d\n",
 					 ret);
+				wm8994->micdet_irq = 0;
+			}
 		} else {
 			wm8994_request_irq(wm8994->wm8994, WM8994_IRQ_MIC1_DET,
 					   wm8958_mic_irq, "Mic detect",

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v07-785155fb235d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


