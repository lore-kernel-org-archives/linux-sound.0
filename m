Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796995281;
	b=YKRGLrzwco7E/k/E8XccalKXbp/XMQoT/jWEjP1K1OJcqNcMd86bOkZDpMCQJaRiLnJA
	 j+6mdKfS7dGSTA1y+TILVwYv+qlq/kDYf4oLESmtnTpzvdRMZXGBN24NY1ukdisIJqEmS
	 +T99Rrc0epnJEK1vOofropK20mNNQv873YA/bm7eYdWd9JiA6gedPLDDhQNCvsxj1yEO6
	 CLyn0lAUwONVBH0TTzynirPETaK1P8o+stQcSwWdGldfQ49xs2D9RkdkS28snlXPOkoYL
	 Sj7gvZtFWmkmb+hZvV3Vy8WkcD1WFychhjTk09NVQlXBd0vQp8nRi3Cnku/p6CjqGdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995281;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R77QX9+kWN0OO3mDAj5N+z15PoIWTwSO0zaryff5bZw=;
	b=htapyz+yhB/44Wn8eI4pesP05bm9bGfm6W3ECaEKaKrvr5HzGb5+ofvzxAAfdy+sxdA+
	 sjjyla0uE0VgI4+FyI62EiKA8uepKdN97pV1G4VmDpjUPmd2HNC5280gxxevrbbSu/MB9
	 rInO+kk+ZW7VrmzFkRgCyRqm8k73ZuJEiWXS0TTqpLLaNRy/h6Zvm179d8BWrcs4RoumC
	 jxBI4PCuhbrDT9GsmzaEw25S3dSWsnJ49OCToIc9P0zhJC+OUNZIt1zIUtavcYyKjYqs3
	 ElNApHbD9IzIYrTH9bS178TEiZG5u49PnQUlCryOrDIgO55mS0cQ1cJpHvyUW5sbjZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me35ugcv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E770606A31A;
	Fri, 11 Dec 2026 13:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me35ugcv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796995280;
	b=BqgzDsdyg8+K+V2aPA1SxI6Wnp5FN9+IjAslKrH0kmjdbnx+MfoqIV9OtJWUDrPSw3T4
	 hnVT3cQ9o7oslKcPz1EY0jTs0xeGkT81Ves/zi4g48U8dgxlLQZvor3ZcIF6nnLzplsiU
	 SzMkEV6F2L8qznoSgge2jShW6NueN+7d1lb555oqbRWXJCin2mbOlCBpUyrvEOrJXjDyg
	 7eSjHThiv8lJTnVb7jE8U6PNmDIaGlbV4rBcL1K8t5fsYVB/CF3igpEnhoGj8YGbmLSIZ
	 +YhhWYnvjXq4A+IYtLAgMLfRzYjQYB1YO4TNwb7SHF78umS+ooJYRHB2pf9bJbUU/3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995280;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R77QX9+kWN0OO3mDAj5N+z15PoIWTwSO0zaryff5bZw=;
	b=ic3kjcWIlwePIhY7GI/GyPlsQW/cAyUUspBJHKt3TKaUU62No9zvl3zSkN1WABSWGO9s
	 RCIgfNzUEb4IK/7fsY/emK14cDGcpC9s0pTJjdLhE2F18su4LnJhky/xVd5Hq9GpRdkde
	 n4IUJVEQRfkMzeBonhb9mbfZzAZ41FF23hClutsoNducfGIOt9gUJfwIflY3SMh46/Qpn
	 W4y1jGLs/XKnWFjnqCIr51978TNT1YS5GZMh1rbPdyhA65nNyEDDtGAMgJMWub5In2a9l
	 HOgToyIGy+J6zCJpwqYThW3YU7vO3+llIHZi9WuOSoJQiGkohCR5TDHhSHFqwALwNwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CB481F0092B;
	Fri, 11 Dec 2026 13:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995280;
	bh=R77QX9+kWN0OO3mDAj5N+z15PoIWTwSO0zaryff5bZw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Me35ugcv2eHMM7vyj3co2kkIsUZn31lGv17oL+TYShc7FZ7qnMMlXSzwsvHmToYMe
	 aYIYzZW13S0KCKgSoJN/IkBQjI0cSA6Nhc1hkNKKk/Ndy8LS9ygCxKLF/WU4wwOqTk
	 o3XPMk7bz7r1BoVEzqJgS0aGExwHh3Tg7Yg9rWZdwwl7lSyd5DULga28CBLNpzKfOR
	 Eap3SDYp/mDxyRYxVFWmW/HImNeetyPCMgrltbfGVrKkFBgymOb6sFsypiZmIbU5sA
	 AfsGadREqcsU0COsxwEAMhcYgfwn8Z314WT4yqpucZ+dJH8J8vHKJzuJ9b92w/hsTn
	 H0c/d1pIeOkaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB99852801;
	Fri, 11 Dec 2026 13:21:19 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 13:21:19 +0000
Subject: [PATCH v2] ASoC: soc-card: Finish the deferred resume work when
 unbinding the card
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-asoc-resume-finish-v2-1-a04dbaca2faf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM74G2sC/yXMQQqDMBBG4avIrB0wgUbpVaSLJP3VERolo1IQ7
 960XX6L905SZIHSvTop4xCVJRXYuqI4+TSC5VlMtrHOWGPY6xI5Q/cXeJAkOjFMaG6uDc75jkq
 4Zgzy/k37x9+6hxlx+57ouj4T+fC9dgAAAA==
X-Change-ID: 20261211-asoc-resume-finish-e1b0567b66a8
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: perex@perex.cz, linux-kernel@vger.kernel.org, 
 linux-sound@vger.kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995278; l=3351;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=zeEBC8hO4wyxy2+kkeUxWVRm1T+vmwBG++n9xHdjMyI=;
 b=VyW7f+RPoRpY6DGm9olKzC4sdaF4Ilm85zj5I+//LphecTTzimexOWf6IfY8xmXdhE0p0YGJs
 R3lVDRA5ti3Ce+WyNLaU6+EcYDaUP68KZGsrhWuiaSeIYr646G/cqUe
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

snd_soc_resume() does the actual resume of an instantiated card in
card->deferred_resume_work:

	if (!schedule_work(&card->deferred_resume_work))

The work powers the card up, resumes the components, calls the machine
driver's resume_post callback and syncs DAPM. Nothing waits for it when
the card is unbound. snd_soc_card_unbind() calls the dai_link exit
callbacks, removes the components and frees the snd_card, so if the
card is unbound right after a system resume, while the work is still
queued or running, the work uses a card that is being torn down and a
snd_card that has been freed.

In snd_soc_card_unbind(), before tearing down the card's resources,
flush the work so that a pending resume completes and the components
are no longer marked suspended, and then disable it. snd_soc_resume()
does not hold client_mutex, so it can still queue the work after
card->instantiated is cleared, and disabling the work turns such a late
schedule_work() into a no-op. Do this only for an instantiated card,
since the work is initialized when the card is bound, which also
enables it again on the next bind.

Found while looking into Sashiko's review of the rt5651 jack detection
teardown.

Fixes: 6ed2597883b1 ("ALSA: ASoC: Don't block system resume")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v2:
- Flush the work instead of cancelling it, so that suspended
  components still get resumed before they are removed, and disable it
  afterwards so that an unlocked snd_soc_resume() can't queue it again
  (Sashiko).
- Rename the helper to snd_soc_card_resume_finish() to match.

v1: https://lore.kernel.org/all/20261210-asoc-resume-cancel-v1-1-4c18ec211ad4@gmail.com/

Compile tested on x86_64 (W=1 and sparse, no new warnings). The race
comes from reading the code; I haven't reproduced it.
---
 sound/soc/soc-card.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e858e91aee40..cbe4703c5398 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -97,8 +97,15 @@ static void snd_soc_card_resume_init(struct snd_soc_card *card)
 	/* deferred resume work */
 	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
 }
+
+static void snd_soc_card_resume_finish(struct snd_soc_card *card)
+{
+	flush_work(&card->deferred_resume_work);
+	disable_work_sync(&card->deferred_resume_work);
+}
 #else
 static inline void snd_soc_card_resume_init(struct snd_soc_card *card) { }
+static inline void snd_soc_card_resume_finish(struct snd_soc_card *card) { }
 #endif /* CONFIG_PM_SLEEP */
 
 static void snd_soc_card_fill_dummy_dai(struct snd_soc_card *card)
@@ -893,6 +900,13 @@ void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 	if (snd_soc_card_is_instantiated(card)) {
 		card->instantiated = false;
 
+		/*
+		 * Let pending resume work finish, so that the components are
+		 * resumed, and keep snd_soc_resume() from queueing it again
+		 * before tearing down the card and its components.
+		 */
+		snd_soc_card_resume_finish(card);
+
 		snd_soc_remove_device_links(card);
 
 		snd_soc_card_cleanup_resources(card);




