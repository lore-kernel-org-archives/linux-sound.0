Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234037;
	b=IjMF/yu01JwGYD4aLNllgvizXTar++sKL4QK3CNw7czBQ5h5OQrsF5DAPtavXGNr9C3x
	 kAe74WhdM2SgTAeCM+P34JQ5Mdjd/rGi/tg53wG0y3uVB2ZtB1Us+CE4qKwAPMfJ66Qa2
	 +ilIbjY0K8YhqvogkWzQFcVJYJB8uW2b9ZmZtgaoSuqv2ztTXkmdXbOCaddCz32tCHVMe
	 xwFaP582HTC46TrcKGB4Z8xra+nPPjThW/2nbTfbJGeD2BUqXb8/1uYXcktVUjQgzrirv
	 6zaL2KjeE440OC7kRVrg7F/j2Q6eOIjoOEqPzRR4RF2UKD2aWA8YCDVlklq9nPcsYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=vo0JYQV8wT8xcIxbe/dR4noTA1+nT0VW+6gJwnFmNVoRmrzx6PXSaPSKhjiheL4duopT
	 0mUngDSYH5mmQxAEMefx3IDN2QVEnhxwOHtICvZ9gC1plrP2SMWA8H9b45t1o1kD0WyW1
	 vxJzWG5UyW8KcsNYEI9K0ASAcf9FS9MEJqpHUTGDIdVBCD4EoSV1x0c1QTdE1wFipswFU
	 KDvKMwr8awe347WGYQmh1AyM8EyxTUbrRv77bYLTaK0k6A4DoMmxAd/DDOfdcqMdNerqr
	 Tn0D3zuaO9RAQbXwcBLYTXTCkbEoju43bQUzfA2uWjnDGwjVpO7AF+j2pbgiQVAIDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXN4dPt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF96606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUXN4dPt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso28661175e9.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234036; x=1798838836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=SUXN4dPt4SLfUgrVcjmCxPQ1OmMTaOlDpSLaFelHIW10En4gmtFKZfOF9KZEVzl8J9
         GEuFYim0hGLfsfToFwd7Zg5NOVrdaSZ33ZXDZzFgsumoVGhePiGZgvR1mw2GLmPw2deK
         TA27uoO49fW5F3ySQWSox1/520bp4a/TZcaXO3LIed7UK3dcy4Qzy5z+vKarRwwW6TrH
         AsadOvws8Q/7v/jqX7wvatmrGG7CZycHgMxlp378MK4Fe6W5FKQcrsZO80xLfuvxrmDf
         kzv0UWJm0m/7x7bi4xKIi80cBIT6wUifla6xqEuWvUKhfoYhoZ6DwQmi+wtU2/0WmDkG
         1BZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234036; x=1798838836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=o/F7i2Hiwk/PVbvpvLaT4clAzgNMyjwd8vlkmUHQ2HfnjwqF98i8Iwq6txyGKiLpFM
         k2nqJK+KORKlqJZyErSF2zs7CxPK071JZHmSzxGIsKsXZ/dTEz1C3BubcscblxezPJr8
         RpRN52mIUrMFfxh6+irwyi2UmQlsjpbkpLF9w+lpogR56oENw+SGSvt50iD8l3RMYuI2
         0tcSBFfbtQwIicdmxUF1/trdp91M1Ed+wUBzcYwRuGT3XZs1JRlPw50JRPIeJzMMx89/
         /VrRQrcL23tRSvdtI3TDoLdObkumHq4V+lMAxAIL6O7i234sBh2Y4S12bl/Wksijv30c
         I6Nw==
X-Forwarded-Encrypted: i=1; AL+hErG3vVBmvrYxeLGpOPqVYMjHbvIuTqGzVMbUEbKVHDq+wZ7M7yp8ZJUcLuY9NKU3D68PZR7eIGnNQ3pY1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHLdR4jtMSzeIAdzRYL+1hRpyMILY4lzWVUz/CZ/JSeSAulbwC
	ezA/RlA2EWAw2drykJASLt3Og9l7RL7rnXxY+RKq73RhKCTpQY3xk8m1
X-Gm-Gg: AZFdTZduTcY/w9j7npe6h5WPm9O2V26AL1l8g7iNTo9PK+Yb6qfv2MOd/FyCZWi8TP3
	QGEivR7y5oxoycallx0dScp4vFlf/jFePgYDl5wOmasOa2IWZxXgYz5neXDK0SJ5ttr/vrnKhcv
	kOnhcQX4+kqcA9L+jt+iG4z4apMzKOjcVq52dc1KtXFSdhZEqDd8jkRlx+jeHQQc1sj9QpPpBG4
	9wlWw2lol9JOv/fR3+O06mTnA5Q4JsO6IZ6KECaTJTAiNun3LMKAK+01fpaByxGjouzLkPbORi4
	DpWXJ+3WIyAcAqRNMwFDQqPj2vfBP9tje+UcyeHERsdLrrOHidrCkj8uC9TyxtUWyqx54wYUu/v
	3Qca3Zx/66rJnslmozBhel949DaqJAJPukvLJYPJXual1N6FkA9o54zFiPJqmp5QyFp4kp8YPzb
	KXBtjPeUiBOB1x4XmciVRHMcWmHczA4Hgh0b6dFqV/vQkKeZI1//1EcEyrvLKPhNfVwxCLbjs5W
	JqL1/C0E9QfYSU6iGBKUxIzjIgIrfz7L+FcFdqs57SAWoPIS+wOXemPXdIhgFAXMwwkENejASJb
	HN6gTJjOhBBLtZwQHJrY3iNfybu9RcaKuxSZwOdxiyCoOnKX/lYUUl8KHLrkjOC8M8+j774fFqR
	xB8+iQhn8NsEaQXGXbunvt5IdLNDVIKq3Wlyq9UkDVkEoV2LBHZDE28tv
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr213162995e9.31.1798234035909;
        Fri, 25 Dec 2026 13:27:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:15 -0800 (PST)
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
Subject: [PATCH v11 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 22:26:56 +0100
Message-ID: <20261225212705.67862-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
