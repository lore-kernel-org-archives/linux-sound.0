Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829247;
	b=Z9iDD+dvmBieGusjaWOq4xufFxD1cRP+j72AU9+/pVuKoshM88JR8iefDKeRKglly/gG
	 W/w7oBE/KbfblyaM/VEzZO9XXloPQbu3M6ZFcrpSBP/goq+0lX/FgUGfIL5VBPXF8Y3KQ
	 cSR8zc2gQuxsPeJXHO0hJaFBnEmomh9LTYKildSabOf9O3Rq+KzgNJG+PdnEDASajxQAU
	 CLDyMXs2WtmkSqZ4m8pkkHef8RAJ3GbtwymacuUterQl1lgC1UCvpi9d5LR3K+n9OGouL
	 7wKcAZyR0XLdSaaAUkecBW3/sZ+Wkncj2GMgpT7makKlulG9jouog6HF9uLyYeRXtpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829247;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PFWemP//36Pef1r/8TC3TX8u260WhKgvy5XfDO8PC+g=;
	b=BnmTAF20eC9p+W0BYfwFBKhQEy7AHUJI30LTiGXM02M5RsX6Z6VpK7izv0M1lIvtcMKC
	 +G0Ku4VppCw0JkNTMVjzUPJHO8rcmBFbQr75w302Wtz5SN8juhwZA/Jo4bLP/XzEdzu5g
	 GXUxH1pZ7Om8FgG4aSU42l6Nu59S2KS0yctMT2Xzj3knjRzND64d/zohm6yVTRMj2n3Bj
	 dTPmgrxNXjgO+8ayOIWovqk0N/iVSPh/M9pFSWP8Xu4/np0EWU320+tj2wOd5XQrx8L34
	 ReIIpLJ6PPeKLmMOA0PgFkf0QWCFN02R8sMRFw1/oEKBH2dN7Br3C2CoiWslSP/KnXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9G4Hl1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38CB606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9G4Hl1W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796829247;
	b=fLaXNCFftEPw5+QGinOhk8wnL5/YD/WoL9LvNrYe1aU4YAhLJDMLV8bDf5pmdM2Qoy2T
	 qwqB2KTjZcVkDnrNz/Xl9ZDwJNKbAMKF4SmtmuNmaaWfG90UIpp0VVJD1SnMpFG6mcbQ/
	 Blnr3fZ22cWoTgoDyWAlRUVznMr4jWKVWWHKh1K8hDrAAtERdQrGeP9HlNl6FUDDthhzP
	 Abym4tLVA/v/sPS4cCzv7QBzYBYAxta/my20q+R+SL2yqc51+pou0QWQAxqPX+Bp7Stqz
	 RTLbcgqVjnZXnYYARhj/zMJTupwaKnHtiQkyqGE3m7wpI0K4Jw8WGm72baGRCXZESVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829247;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PFWemP//36Pef1r/8TC3TX8u260WhKgvy5XfDO8PC+g=;
	b=ygS7en6XKzCEnez6ybKWDAQsQZryIySdVUosYTG2f5sKfS+qExLyQSSulK/NzOO7exhg
	 xWcm/lp6egbcOpyzNYH45WgBvKLqAJBAwnXb2YX2WuBiy87gVtLlmcWwlyrBQtVh0zCsd
	 JwtowP8BdGrg48t7bWGGlzUlUgWHgkp8hXAMvCMTrF66VdbiZJPTps9Vax1KH785XmB49
	 lqKc3WYJdwmhD0oNOdL2mY0VwoXcjQifm+wlVcc/H8zk5DTjJy6sSbxn7g3mFmw8KmMII
	 /uaZguQ1n9dB8UYMK8oX+y2RACC10nfjLA4s071XoEi2hVsr9xGfY5cK/pDNrM2C9MA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C141B1F00936;
	Wed,  9 Dec 2026 15:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829247;
	bh=PFWemP//36Pef1r/8TC3TX8u260WhKgvy5XfDO8PC+g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B9G4Hl1W1Jet8WPLWJcbzyJBU3CkM2/k/33j5U7sqnzMJHrIwuVrR8BU1kj+LzM93
	 wkjOjBzFKg08rq3jID6Vosf+NPLMmyJv5K3pYjqlO40KlEQHVtRGFaSeA3aA2PXwqO
	 OTyqOcM14LKvZ4b8a5WuCB4i5F6SbrEiN5uN+Dj+rliQOtHd3WGDumxQnwJSCPKuNw
	 IGqzMfFrKMyY7SIRlAtMMg+7rdxRwJ2Q5VKbydXvTsjz7EiDW6UN7mkk58pwGnD0Oc
	 ujbZTeM31coLnrafh1BPkKtKJlnC7OwWiPzXq3nrrGRdWtz59QP/FlWhpQdfEYcSvq
	 4u14M+JnELu7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22EBA519DA;
	Wed,  9 Dec 2026 15:14:06 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 16:14:05 +0100
Subject: [PATCH] ASoC: dapm: only warn on widget overwrite when falling
 back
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
Message-Id: <20261209-soc-dapm-overwritten-warn-v1-1-964b9e4b0aca@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQRBD0KuIimf7qCCZlEluh9
 O5GXX6L91aqMEWl07CSYdaqJXf43UByj/kG1rGbggsHH9yRaxEe4/TkMsMW09aQeYmWWcQjpOT
 cHkK9nwxXff/e58vf9ZUekPYd0rZ9AAjgd9x9AAAA
X-Change-ID: 20261209-soc-dapm-overwritten-warn-cc1e2bb003ec
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796829245; l=2792;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=GMHvoilO/UoRuNsfp9HA9oEJ6f6UIn09qNMLHWXHNr8=;
 b=AKu/QV2HUdub9jevCyIoeSN1vklakCr+emyNUardz20OeRJPx7eKBLYD/9UHoXR582VIUxZmX
 Sb5rbPrh8lgAwoXoV2b6wlM6izzhHOCrlp0pabecAVpSn16iOvIxUfK
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

snd_soc_dapm_add_route() searches all card widgets, preferring a
widget in the current dapm context (wsink/wsource) and keeping a
tentative match from another context (wtsink/wtsource) only as a
fallback.

Previously, sink_ref and source_ref were incremented on every name
match, including when a local-context widget superseded a tentative
foreign match, and only skipped if the other endpoint had already
been found and hit break. This produced order-dependent
false-positive "ASoC: sink/source widget ... overwritten" warnings
whenever two components legitimately shared widget names (for
example PDM_RX1 and ADC1 across msm8916-wcd-analog and
msm8916-wcd-digital).

Only track wtsink/wtsource and their reference counts for non-local
DAPM contexts, and emit the overwrite warning after the loop only
when no local-context match is found and the fallback widget was
overwritten (sink_ref > 1 / source_ref > 1).

Fixes: 411db2ab7df3 ("ASoC: dapm: Add warnings for widget overwrite when adding route")
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 sound/soc/soc-dapm.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/sound/soc/soc-dapm.c b/sound/soc/soc-dapm.c
index ce2e92d4d..bb6b3655e 100644
--- a/sound/soc/soc-dapm.c
+++ b/sound/soc/soc-dapm.c
@@ -3169,38 +3169,40 @@ static int snd_soc_dapm_add_route(struct snd_soc_dapm_context *dapm,
 	 */
 	for_each_card_widgets(dapm->card, w) {
 		if (!wsink && !(strcmp(w->name, sink))) {
-			wtsink = w;
 			if (w->dapm == dapm) {
 				wsink = w;
 				if (wsource)
 					break;
+			} else {
+				wtsink = w;
+				sink_ref++;
 			}
-			sink_ref++;
-			if (sink_ref > 1)
-				dev_warn(dev,
-					"ASoC: sink widget %s overwritten\n",
-					w->name);
 			continue;
 		}
 		if (!wsource && !(strcmp(w->name, source))) {
-			wtsource = w;
 			if (w->dapm == dapm) {
 				wsource = w;
 				if (wsink)
 					break;
+			} else {
+				wtsource = w;
+				source_ref++;
 			}
-			source_ref++;
-			if (source_ref > 1)
-				dev_warn(dev,
-					"ASoC: source widget %s overwritten\n",
-					w->name);
 		}
 	}
 	/* use widget from another DAPM context if not found from this */
-	if (!wsink)
+	if (!wsink) {
+		if (sink_ref > 1)
+			dev_warn(dev, "ASoC: sink widget %s overwritten\n",
+				 wtsink->name);
 		wsink = wtsink;
-	if (!wsource)
+	}
+	if (!wsource) {
+		if (source_ref > 1)
+			dev_warn(dev, "ASoC: source widget %s overwritten\n",
+				 wtsource->name);
 		wsource = wtsource;
+	}
 
 	ret = -ENODEV;
 	if (!wsource)

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-soc-dapm-overwritten-warn-cc1e2bb003ec

Best regards,
--  
Devon Openheim <devopenm@proton.me>


