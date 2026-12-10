Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903463;
	b=3aBDAqPNqi57JW8skafYfqBohudwYsAM2h/6VTsehOfeiFHuK9fvTxekHCvnKDgXMoGB
	 rp+bHJGYc4KLttxGhnygNaODQIbeUTGRzKp+R5CZB8o0IUz8f1ev5GaeS+iZha8CMcP8J
	 hAnxVGvYTVdIxKwPRghjbEiS1dvxDcJzvUh56MMW6+914qgZ3FlQ0PeEr/wu8w33zGaAU
	 BU0Fqgc8omSzwTtJ3pE7gkcUOFdW1gHV6pnzX53wDcIXKT7xCfBkdp5E6/wTxP6b1cYWO
	 VOkou95dQNDxlvXc1lAPouTCNAAVytut26kgQw4i2jVN1JZXIt7np8HS4kdDtGbK0ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903463;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gqrdL2tz7O4D5ArbVTjsLiQEfGAnZ5b5xBEbjtv4J/I=;
	b=FjmWvaQPJR1Qf8qkXhs7zC2D1lN+KSzigotc6NRFKgMO8+pV7D50YrD0hO+iCJ1hPo2W
	 DcE7q7/luB0NXaWZwSRzEoSmj33j1n2tzcZPYMlIc2ZVy1dfiRZgz5RKjsPT7HVewNVx3
	 t35JtojyUIhHF8s+DowyViW21AB8bQnTNX3Qox7yEREWq8H9Jtp026AvGIqSkiWOaYbVP
	 05OTISOLqBsb9ubqjhXfhDctNdGlK0r6GAYYKhIGB5NpEycPW6nVBoPXEC3/PQzULR26R
	 7Bt4HD0S2QVzwaTn3vXw+1TN4xmA7g2zAeBGL9BiwiihJito1IV6euuNq+ZIYIQZG2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzsDdAS9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7917C606A31A;
	Thu, 10 Dec 2026 11:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzsDdAS9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903463;
	b=engUdeRbeY+qT3CvAgwOgm12//IEhtayxw4akr/whHkIRtSKhhhEZTHLh4LZavwqBNgS
	 Gf+HP22T+1Psb0r1WE3mUl49Y+tZCQya5m3Fl4sFn7aCXRzTUqh0W658O5KbrUOc0Vo7K
	 hr4zsQCnzOuJ+rGVAIH1K8MZT372MTqK3ha15/cMZK+MihmUiNxLX+nzYgoZQOGgpGQiq
	 P30kZdIKgWQozE8nki27ALnxxM9goz1o493SrHDU/3QUE1DU6quv83p4UKD9OFnlzBNrB
	 3rR1PkpwVshz0UXlRjP/K0tLhf7jZx5jhpPysEu4jgogltLUKDUFIQT4z3dgVI/k6EQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903463;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gqrdL2tz7O4D5ArbVTjsLiQEfGAnZ5b5xBEbjtv4J/I=;
	b=UECRuC4dCZANdMgDPOiUJoJHUmZMyzb4goPazFl6FJ8XqFyY/IZI0S2bLHxr74PY6phQ
	 vzBt0fsRbm/SDGbkMo633my72A0y0ONhMAH7AV0YTa0tOmxTTpLoqyf5+T2KUg0fQ6tcH
	 W4VdVkzCSOwKUIRztZipBgmK4eY6qAtrp6nX538AN1iO5uqRmRyWAJvkaQy4f2v/E7PkZ
	 XEWKpuB/Syzy5ajAae8iAB+OcFpidFcyBnHSlUYAjQ6hdznjry4R5FsW9Ed7BeZw08sew
	 JEzSXTnG+SVZoC57M1WRnY2EBc+4IceQTPrNbAiKExoaXimBLihO9zP+qayrdaHOOEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 985701F0092B;
	Thu, 10 Dec 2026 11:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903463;
	bh=gqrdL2tz7O4D5ArbVTjsLiQEfGAnZ5b5xBEbjtv4J/I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OzsDdAS99NO1Cs6RxcvA02UACj7CX9tETlyNhCcsq1H9gLdgE22Zfc+ftkaCpd2fN
	 358VL9a9aDcEMTPIk5eSngM40Gg9YJzf5h67IJ5zjDyuK/mL2C0LZY9pm/22dv0VyL
	 xx+8EKx+E5cxTmEH+0o4ddHjMb+E4cj7vCGOlqQZ0QTeGQfiEj7s07/HVSLl1Etkx4
	 4Wuyh8pdzyw3tcRoS9RZup8eF/zXm8XSN8FqEbna8g+j9Vq9KiCxh+DmwKiGcSpoKd
	 6xdmziUZlxf7EQYgX3K6WRds/kB6iI/Qws1PstGEsiJQMUMDiBiNmofoeqHpg1tlWC
	 BNgkXFCTHRhCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED9F551FB4;
	Thu, 10 Dec 2026 11:51:01 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 11:51:01 +0000
Subject: [PATCH] ASoC: soc-card: Cancel the deferred resume work when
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
Message-Id: <20261210-asoc-resume-cancel-v1-1-4c18ec211ad4@gmail.com>
X-B4-Tracking: v=1; b=H4sIACSSGmsC/yXMQQrCQAxG4auUrA3MBKviVcTFmP7ViE5lYqVQe
 veOuvwW783kKAanYzNTwcfchlwRNw3pLeUr2LpqkiC7KDFw8kG5wMcnWFNWPDj0rSTZbw9dG6m
 Gr4Lept/0dP7bx8sd+v6eaFlWFHZQkHYAAAA=
X-Change-ID: 20261210-asoc-resume-cancel-0f52a2748d51
To: broonie@kernel.org, lgirdwood@gmail.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 perex@perex.cz, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903460; l=2597;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=knOimejFWlPdpf3pfhvaKaPC2Fwo85zffayAUTEddVM=;
 b=+Z+bPcorqg7OKYxNpsIYFWycHRSCaktKuL4Sd4iJolM/qY4e0jr9bR1PW1pzQwCCpO4La7Cyg
 GVhNp3UNRy1CqbK3iAl2zpLyq49xhqhxL2sgngh4IY5exUoyqKYCtC8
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

Cancel pending deferred resume work and wait for any running instance
in snd_soc_card_unbind(), before tearing down the card's resources.
Do this after clearing card->instantiated and only for an instantiated
card, since the work is initialized during card binding.

Found while looking into Sashiko's review of the rt5651 jack detection
teardown.

Fixes: 6ed2597883b1 ("ALSA: ASoC: Don't block system resume")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1 and sparse, no new warnings). The race
comes from reading the code; I haven't reproduced it.
---
 sound/soc/soc-card.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e858e91aee40..927e87d7fe3f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -97,8 +97,14 @@ static void snd_soc_card_resume_init(struct snd_soc_card *card)
 	/* deferred resume work */
 	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
 }
+
+static void snd_soc_card_resume_cancel(struct snd_soc_card *card)
+{
+	cancel_work_sync(&card->deferred_resume_work);
+}
 #else
 static inline void snd_soc_card_resume_init(struct snd_soc_card *card) { }
+static inline void snd_soc_card_resume_cancel(struct snd_soc_card *card) { }
 #endif /* CONFIG_PM_SLEEP */
 
 static void snd_soc_card_fill_dummy_dai(struct snd_soc_card *card)
@@ -893,6 +899,12 @@ void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 	if (snd_soc_card_is_instantiated(card)) {
 		card->instantiated = false;
 
+		/*
+		 * Cancel pending resume work and wait for any running instance
+		 * before tearing down the card and its components.
+		 */
+		snd_soc_card_resume_cancel(card);
+
 		snd_soc_remove_device_links(card);
 
 		snd_soc_card_cleanup_resources(card);




