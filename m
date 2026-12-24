Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156301;
	b=WsPc8c5JoZ2qxlV9rv547dPoyC76mxu45O6HtQEwHBi5sLP/sK4o9bKPSabsZKG0LwLO
	 Fdlupz9MhmOldbv5jsYsmAKIwwxYq5n1rx8KVG06XFzWDk1lDQNY00iWjTzvI9mmEKUSB
	 SgnXMm5PANXGGoMX/iM1ov42WSTMxgyDyTpxoKzrTHy1WlFWE/yinSqRO1sPTmO40y+AN
	 vXarcuyZB/CkMpArt7/NniTIlgzy+klgWrllkz/NgKJ1m/5cnAyMvE7TKxmMmtHOH7ye0
	 brJeuMG7DvYN7sAxY5M8KC0S6pdbetLm6cH8xPnm7C3zbZPy1EWVFT5naoirYp1fO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=QWfzHhy+x9KYJMUfgHRhRaqF0hTA+IK1h8MJX5Egu66PX+6fZmC4wwHWGLV9vfsIR2Zp
	 MsG6I3mhhVUcjwU8XtYDVpmmvhlx+E6x5vIz1bxaRJzNfhjzIJCb553f7Up+QqsTkvSFo
	 bRf3s/Njy1JAvRZEubx0Y/7fFRk9wphuCbI5G2Q76GPyFtAvOp9A1S8XEvGSKJDUCuBim
	 yNHnOaJgdrp3VDisqVsls7dj50avKT4lHnsZrWIu0rWYtLwNkWGCPNCgznQ/fXzyT/tVz
	 4mYd98tD3lCg3p0mvwBUrP837sAh2qTkHuuryvkRW2bJBSi80ICsog57yiSpTC7gsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdgc5Js4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C2D606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sdgc5Js4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso153953f8f.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 15:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156300; x=1798761100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=Sdgc5Js4x2nalHycr9gHInUECcazrPilS0o/DsIESRpEruEgANZG5dNF/TzHFe3ONq
         StMFk6vC0YaSk6tf6h2KT08Gsk6VM1q/Q57PkoFG2U+97Mg0qgGCKk4sAZ2BDX8SQN3N
         vO8NhItsU14yz7Tu7QcUsmxjE6CQJfhXkQfxdunIlQq+BQcZodrXRKz62AnwO8WyUzBO
         +MXLnvAGO1+gIHT5FvicQEwdg8ff5hulx2e4Yqn+lNhL6ESnMhzm2HU96P7FUIGvmPow
         ATyzEO7ULC5fqq4XKBr2ljGPRyH1vc73tQFKtaAtqPpCggwVY+rEmjV5m2cFyW2f+RTb
         TitA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156300; x=1798761100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=2hIeqNnq9V3B/6N6GMdCnLCARJdTIgb9vk5O18pDKgVxCvoc856ex1wueiWCmnjegN
         wIDFTpDRBxFGHs0699V2Rvva2mA1waaoX5dMUWDaHF5dCxFrYljMvlcz+VXiT/2k/yJa
         DGG9O96C6XyNcRZQ+0XaSpV1lW7JHtEtqc8MqZsicxsv++A8n3fo04MBE1YAVkKqz27f
         0EP3NgGDzsPL2+GHZFipUETbLi0DNo/ghBIBiflr1HCi4H9cMBuAL9TxA0Rj0OqEGveU
         rNq/VU4V/CXf5PtYCgN9Qz9I066F+8mWyAl5tuFu/LRPEHPSiW8OSg8h0sch5cbVFZZy
         m0VA==
X-Forwarded-Encrypted: i=1; AL+hErGaK/UdX0Wya1mS+ruWM0go3ayIRyZs5KsHgBcGL/latbAcDTncPKcJ2NCu9H+gdWyTFjcSKv6fBgS72w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGP4mxhoLS89oINPcCpRBIPF7fSiZO4FzGak5h+wqjjdEgMF9nD
	pAMNj+9/JAg2tNVCfcCYiENt13bSlrvgGXXJgQDIjijPO294XW69uSAu
X-Gm-Gg: AZFdTZd9/MJRd+h4Fo4UTFQGWHTFiSleIQpupWLOPGhn2/NE6Ag4zwCeZ7PSpKFqBBB
	a44BFzk0Ic5oNzuaRIpAKtFXyqDsR5Tprjd8tJ3CI0V5aJ6ME2LmLPjjH7h/kpVAQZy6ccQu4Og
	VdW15dNLU46WI/7xvA3pD0jeUZ/m5hRiZ3P9L43a+vzj6EmvkQQh62Ee75Y660R0UezIhLgzwcB
	QmvbbODRsixKoz7vU0fXHmWPq2uXSCyk7G3N/aGUKD+DhvMnXs7+pFL+UbLkAvP6+oyk9pvtjmf
	ss5vyke0i6bvdlcbq3WyXp4KNVYw6m+tYG6jU1aoCJo8FwqHrJFcCiO/3UTeIrU2FYRLM8Y/4Fc
	gtLVPqQP1e3lX44KmycZQjtduluyQMSxEEDhE+ol4gr/FgqvsWT3K+TQ0h9Pi6GPq03otWp4A5D
	TtKg98yYWcaU+DWGGtWcq7cL3ZPxi7SgakLUu/j/2k5TkS1hDAuE8pXKDqbw5o5T5DlvDPBMRRU
	NCY/p25/9U5pFfG48/tkEfqyKXY7dfekaLqjD/FHd42D4+dnO/eBqkj4cWG72aa/D/CzRkSMdH9
	TEHB4kTqGqRRwHHH4Qqoy8mhuhPey9wPy0GFeKXL4Ii3gg+2G8xKVPtQyJF0fRReNs8k+IlDjiV
	hFWxeQeKI2hE03QgZbvi+Xh/SZ7C7f9EGe9E=
X-Received: by 2002:a05:6000:29db:b0:4ec:fa6:2944 with SMTP id ffacd0b85a97d-4f00def08femr12574620f8f.42.1798156299764;
        Thu, 24 Dec 2026 15:51:39 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:39 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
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
Subject: [PATCH v6 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 00:51:21 +0100
Message-ID: <20261224235131.607267-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
index c8d0cacbee731..cabab99c4208f 100644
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
index b8703e4ee66bf..c4ea38e4727f6 100644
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
index 5cb6d11ce60ca..ec79e51b6641d 100644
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
