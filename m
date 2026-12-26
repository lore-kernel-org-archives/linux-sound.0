Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298437;
	b=iTwRp68D7RM/Jbsen+mGDuWjjcZiBWbMroI+e7oJXm7z+mVn0SGisC4BKSaJxIV85R/R
	 ta/iZ3R2R2LJqIK2mva057G83LvDlC6DemjCwXsKlgKYngg5Qnskqfw8NLW+290pTStCK
	 K3hnGwbKywYtwr36DE3wimT7I3zJCL8SZB5GGHDW3KlZj9v+VjnA2VLo9TLfvO17ekmkv
	 3LSJSZE1OYqcoevig9H3diDdBvQf3k8F0Q5RgMUcH7ezwFpZbjPoEcTQ7z2QOUdJv9lbI
	 Hsdct5m3Vm8s2MsvrSYTx3T2p7UxSqdLwGskdoNe2cXi7KpAIKXaBHCwtd8AOIo+CeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=KosvqhX5x8Cuw96iMx8Xgb3XcNZunEw8kjXod+HLzwriSr8yg4+0hXJ71IkegW3WD6XY
	 mkZYb87SOZqJv3hHIwy2TrxfEoU2sTVNrcIWtbc4ohbOydAfE+3sOH5z+r6SP36l1z59J
	 NhGBZJiPtpU3weH5DdGwzfE+b/mtfVmXeHmzuY7VJxyifYxUYoNNjDWu9aoUNaU57o1au
	 fWuSbMnKUPgKTdlagSvHMR8e7Jpa5s0HlH97j7LKtaYCqDL7TA9l58YWSEMo71HgtIPQ4
	 ZSvpHd1W0HqNxt1DC0EplkmjOrruMcp7e94gWKxE5uYccIsynq+9vsrik2qjNJOV9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRr+QKA2;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E741E606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E741E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRr+QKA2
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38144285e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298435; x=1798903235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=hRr+QKA257nAE031bpBJMeyyxU2iHndBJzJ/P8MJALiUHyDDpQ/svYjsrOrqOTuTFj
         elmBl5pnrU5vBxKrxrJOl3ZxhqgdY8wdZR1GFkotBdSA3qpU4QGXcnXGkbdAlXgTnNr3
         22WAmnqoWGKvXMW7TTn1DW6NlJYrrVeD6azW0rxDRILPJWv/DUjqs9GIRGfm5jWydLAw
         ZFSLoPJdUQOVyHmPXuqAqyrm7f2nkYVWL11NQzLlMUtG7w6sNxYDlJYoKdKPaQxYoOpr
         CErrUNKCTsqdz2Zfgy4pocPGI2pAGZpVq/RJs8k5tN6W6ZakM7wbIbxxQNIWnpkDU+Mv
         ga0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298435; x=1798903235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=SwbqiM3Giv1oIsQYut2e8NXi5mTqAuirF+51XyIH62i323Xw0xGv6Eak+PRaQ14FYO
         B1WkdvLZF8GRjK/LiNgzDytvt+AD+705KwK1jkfAzKSJaSVZiDKG+F1QnGCUpuzWfDpL
         jlv6Y9YTGaYkhPPm9XpsaK488O3+1jXnX7Zu1jaSmqJi7CUXzKX7ZjnY4NJxtK4DuhAb
         w5vkp7q7+75mOM7W9edGJ4Yk/QppGlCukWE7C3vFBCo4ivyTep84sDnrzMASjxLtAMr5
         e7NHIRQrPhV6yCVHat9+yEjGdQPuGke4VbQdXVicQF1/ACaBrDACBjLbmA8qbMnv381J
         nwBA==
X-Forwarded-Encrypted: i=1; AL+hErHaQB0ofoaVt8xqmppKUQcs1pD6jn2427qThBgGzhX7xhyLzXouznkvd3c3klLHtqJLKXaUQe5+VHkkcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcyUrpUlPuF1zWxJYSAz004PtwtJMIPXpe3PgH7EOoeotRjGSe
	rYpZ8bLHFLzoV4AwMjriIJSO7nmDZayyFgwXOY9oBgdwIhF8QnS2BjCW
X-Gm-Gg: AZFdTZcWSuwskhpZSMNVFOavMGJt98Z4rSovWtgjc4n/WJUZV7NT5rdW4Km/Q0HuWr3
	YsuCqfqar4o91wsJERj4s8tDpKDNrTOgrR1qmXAxHwmzdSOrZwnoJfwuEtyg6a4qYD4WMM8rgd4
	FN/cn1XXbsGvEAB0CaZ/7pFPPzposgLD4rrMZNbkTAojZ4uDAvRiknYujW8KYuO/gEc5upHMV2J
	UFQtxp/LLc85pPykYc1ceqJEX3bTTk+hQop1LV+rE/fSGuNvYBVdX1A19U1J3EIcrHO0ZFv2Vg4
	DVlqA2C4tfLOYgYYkvGRfaVEXtJhXzv6KjEMeOZ1j8IsOTdm/xvsPqUmx7xCHVIGuXc+GCarXc4
	gLcMkVKuxhYb27z4H1cl1RC7WZbzzvJ/Rpmfjacc0PbQp2XdeZ9MTQxh4egT6rIMp457NXKbD3a
	HtafVkGPTkGXCJsv8V6qpqXLUc/6KlC016HgGQVfbdeQ0EkrXl4lrL6u7lKPNOJVCoFunwnAMPm
	E3mWPcSWoXXABQqDRSgetZFHKFAHaFw6Am+UPTff7pJypUBW+C5BvB257Y1P6X0s1E0YXiv8YXL
	pS3G8lNW6BGrCBbDIX0q0e/znstKv9pXXRsUd+da6c+b+7BHaOB8Nlp7J7785oqO/kC8M7sWwdG
	XKAxjaYX7bhwOMJGT0s7T+rAzXRzhz0y5Vw==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr231104695e9.15.1798298435328;
        Sat, 26 Dec 2026 07:20:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:34 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v16 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 16:20:17 +0100
Message-ID: <20261226152027.1039334-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A jack worker started during ALSA registration can see an instantiated
card before the last bind-time DAPM sync. Waiting for the registration
lock while holding the jack driver's lock can block disconnect.
Trying the global lock also delays jack detection during activity
on an unrelated card.

Publish completion on the card after the last bind-time DAPM sync.
Pair the release with an acquire in the worker and clear the flag
when unbinding. Callers must still serialize with disconnect and
keep the card alive while checking it.

Sashiko flagged direct use of the card mutex by a codec driver.
OpenAI Codex assisted with the implementation and tests.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731952f4d2f9d76d06a2b351c2b358..cabab99c4208f803ff2a02b9a69cc69e4656733e 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+bool snd_soc_card_is_bound(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bfe283f95b2a7446e4650cbc27813..c4ea38e4727f63f6aaacec31363208615c2d3599 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,6 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	/* Published after the last bind-time DAPM sync. */
+	bool bind_complete;
+
 	/* bit field */
 	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca8ecf3ba202ade4b403ac2e721a3..ec79e51b6641db4feedbe17c2de1b299b52dce6d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,6 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
+		WRITE_ONCE(card->bind_complete, false);
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
@@ -1107,6 +1108,9 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		if (!snd_soc_component_active(component))
 			pinctrl_pm_select_sleep_state(component->dev);
 
+	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
+	smp_store_release(&card->bind_complete, true);
+
 probe_end:
 	if (ret < 0) {
 		snd_soc_remove_device_links(card);
@@ -1225,6 +1229,25 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
+/**
+ * snd_soc_card_is_bound - Try to observe a completed card bind
+ * @card: Card whose registration triggered asynchronous work
+ *
+ * Registration callbacks run before the final DAPM sync. Workers
+ * scheduled there cannot wait for the registration lock if disconnect
+ * needs a lock held by the worker. The caller must protect the card
+ * lifetime and serialize with disconnect independently.
+ *
+ * Return: true once bind has completed, false otherwise. This does
+ * not pin the registration.
+ */
+bool snd_soc_card_is_bound(struct snd_soc_card *card)
+{
+	/* Pair with the release after the final DAPM sync in snd_soc_card_bind(). */
+	return smp_load_acquire(&card->bind_complete);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_bound);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -1299,6 +1322,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
+	WRITE_ONCE(card->bind_complete, false);
 	card->instantiated = 0;
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
