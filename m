Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322058;
	b=CS0LWHIn1dvdynnqi0AEpGHLJJ46WD+f7rWhGEpNGV0/RhsV4CV3IPYG36jCXcXkc6nL
	 J0C3jodv2TK7qmBFVbRp48hmR9jBr2FbttqxYFyu8GSdRsUjFscfu9iJ1zfTcmgLli6zO
	 ReJmUc5RCZjo5y9IcRoMpfXeffTWFGLVgnqdJyA/ynsVnH/JwwnJBeUfZ8RBFC/cTPxtV
	 uqc7Vxr4QbjbVfWCA60mA9e8BpkHGZZc6RZ8YtSr8BUayyOH3NU7cIfrKS8blZc09osEK
	 In2a22/OrAwMOIzg+2GjZhLGzeFxDOHPB6KKra7kDgYCv4zlmjwG2s66dIQXEXQmUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=U2/EgiZnqmKQpINA8MhtYrvHZm0LNYDgoY9y6dk8vwIW7pJsejTI8hQAl4zkyhqK0l9H
	 zlaeuFqoOz3slSMzC+Iu+Zp0W3jcgT8pLL0HZKICr4WeMqzeRsrtfX65eWcv9iZTdD+DR
	 KA6neiI01g91XxRqeeAcXlw0UfzU1rN25ZX05td2WPSCUdB3dWvNIYWwNK8Ac/tJv1XWk
	 UMMJcS4mdkGfRJA8rFc3oq7QPHFKazh3a0DiAdapxVMaPBclzYgUe3pc16s7990MU3k9P
	 P/gZCuYUilmjPjhxg1zlJi5G4k2LqKJwADM+Zy7Y8F+fj2S427iCDPlrKbBLI00CC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0fHzHTg;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFD9606A321
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 21:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFD9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0fHzHTg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so38942275e9.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322056; x=1798926856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=G0fHzHTglHaixfzJ1ARNK37h28hAJzdwMyuQg/wtqWWNqFm0MGoV6TZk9iiraqC2IO
         LktGqvd1SYKomF6B0emU72ylmT3dElWf6EDwfJnquW95tKL03UhsclzFj4JouRDciubB
         5SoOcXNTlQMkN8TUFrpOiI4ThZx26ZWE+KXOOOMacYHPR9nIjFo/KarlQz9jWaEM4Qwn
         nzXFbxyxoTqiRio0lo/MlOwY1HJqWC6nw+2mZn0E407lumYVyjRpumOUViQnt+eXWt67
         /+pOMow1SqfxbAULQzf/dHw3zuBW56ScYXnd2OlAV5eXb7AeWonw2WTamkeQcVtt0bQ/
         3Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322056; x=1798926856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=IuuivnxYPAvQyPwKHJOniE9DmSAhxowe9NjPVAQ9gIJEfj7VmJxPMuZeeQRzrIGODR
         5uNB1C2Gzt4X9HtjP2iitHGE9LX4crWX5M7N0hyAUayOXsYJ1IXMGD3wqQuwlp5SaEwn
         bZuRgwxz6jfmgugK3wyg+XG9KXbHlPFciUtB0Z2ai2ik0NJ+IRptQs0lf5nXotefcmlh
         2a7e/7CErL8nxxR+rdXHp0YD/t21sKdl4rCT7EcDJm/YsaZezrrfTBwFbEpZnyqXRNbT
         2YoXq+KEqAyJGEdTJdKHOUCYwm7SYxynreuhSkwJN/w1S3dLs6+QDCP8C1ohSERnsY+w
         gKVQ==
X-Forwarded-Encrypted: i=1; AL+hErFk2arETY45V2uODD8b7K5mXHBMGmVccwwccAG1pLjxs+5SsDc2+1aaHGzvtECWMEWQIOyclhBgdJPKDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyPup0e/h87Ygl3e1lZOddoI90L0UaqMkzPYioTQ5TIdxN/ndU
	lLsJiiOuJE3AD7qW/luI81TyZi4NiNdoTXk8TS/pIQ1e3QrJ3VRr1f77
X-Gm-Gg: AZFdTZceHsLwkIWCIUW/JZhcjs8v8PbtQ4KC4Tl8CL5TovqtJH5g5868pgkqYXCUSo9
	XzlwrU03CjLNROzlnW++sr3h4fhAHTstm8Pzyy11G1W07BE8mpWyoVGE1SGRFPIIYLkmtn8stJs
	vtuWwhDmAg4q7sQMY9k6ZCI2h3ZS4152pN58pw8NuFMHmX8WVCeMejGWrlcwWf47pN5orcXC9qC
	lVVXb0cHUhPiXoiEvcK0g6LBiLkIx2mNcmmqvpsaHc9fGAzGdtlb5Dp/SAGI7j5pw6cF/Q/2D8/
	srPxfEVW8GFT5+PQ61IfrL4SqL1ZHEBaHF/jCdhHoGFNkGYj5umCYnR2I48eAVoxckabH8X3fVg
	GlBZXajaaqODUILsw7IQuOqQvI+Kg1WS5iyrq+ZVjiy38AK9v00xiDzPqxv1Zp8iTZiEJXQKCYi
	wd9ARJA29ebwlpZlznNyLRrkcFO2wJWfWK/LW4wAxgatb0o+I7U9DT2yuQCAwcs7tv2BzAX2eWq
	OeeQ3Xi6aX78v1X4/xnRwsCf2Azqi82kovWoSnAUND6dRaQL55PVkp0Zx1QU3RjTqChCSkCe2AG
	TeiSaqJJ2eLsTIwCxRYFN6xPHX2FLwX/VOTVYlk9SfXTUS9KV3qPS/Ch+6JAdVsINJVemDw0jRZ
	+oQVucKLFjbEYHIBs1cqzFurR74q44zv0cVU=
X-Received: by 2002:a05:600c:1515:b0:4bd:c066:d4e with SMTP id 5b1f17b1804b1-4bdccf63629mr181180255e9.17.1798322055960;
        Sat, 26 Dec 2026 13:54:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm46787370f8f.21.2026.12.26.13.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:54:14 -0800 (PST)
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
Subject: [PATCH v20 01/12] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 22:53:53 +0100
Message-ID: <20261226215405.1641970-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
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
