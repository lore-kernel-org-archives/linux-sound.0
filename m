Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238239;
	b=zD+BD5P18tnFCXSxESAlrdXU6F0cR/+nV3vPPVKpNYw1nrYtNiAjP/f6LazIZx/Xbjkb
	 Pap+J+Y35Nt+zL0ToUWbkWd0w+6m7L5FZ+hTi0ZzLDCnA9BsF4IN+WDhmph9Vdd4GaCBc
	 V3Zz8/ngtX2TjeA6HLZ4Y7y5/BuJJF1G5wr6zBP9LtM5pxJAdPITY1Sem9QrnIU0jq4lQ
	 IDWMhszP2k0BP6hWqotaPq2SwKqWwF/Czg9JjoeuLicwwpmvsmgga7sQxaRilXVHfWXdc
	 FEkg1MDTqD5rp6N7nCHTeKWEFa95GkSyZVz2ZW/CGkcaDG4BYenJz131VIbAG++Zoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=XhL46bj7V7LvburYdtdnJT9gv5403tbdQcyGc90qYzhogj0kzt67xLgrWvF74gt+w+fE
	 nO0LUOYDj1TiLjndYnxLJBZ3+YdRRm5l5dYVMRKaECmEeQcQqyJhLbJ6zf6E7d0U3ajuW
	 +ocjcTxDNqQhmLrz66NNRKoHsOr4QM7AaGzumAjxHQ3O+71DVBObmrcqwC+BDJdtCls78
	 /7zxizaeVGKHwbcC3p47ykRuymWCfUXD+r41aMenkMpZj+uXceYfUNf+D1e7OoLJQTJAD
	 TI7JwPqetFsYhIbVy3VS3fsf6H3sM1aK0R+w60vrh1KoLqYjQ7f9QGhBEXGv4QIncHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYuezlo8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BEB606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYuezlo8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso23916945e9.2
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238237; x=1798843037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=hYuezlo8JhobZ0BWFmdFpp8HqsFjU9sQS3lUxgsOV9N3GCMlA1OZNVgD/RIhVqoKUl
         KmH23adVKyG6rtnnmJfhB/uhzTbqdk1VfQRCAmEM5Y+bwGLEcbJ97mxMRi5lPABkv1QK
         QZu21B89Ebrvj+8Iia7iDWyOW4qfjswWaTL3afTtUv9E5R8DIzmMnEq77LYwZgLoGsTt
         jLOM4KpXc12oUZSDxDua0LCAEq13x3hLGpt2rPqyxLGcnf5aMtMMMRYiJubAl2rpwfZy
         92VasD9Br6Ew277lBuQxB1X+uYRM5yuHp9TfjQKbxxIukc37s6KR2c8tKut+y3f1U72m
         RC0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238237; x=1798843037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=vAD4oIq88Wq6C18jSF1fIpGmnyRjbPy/NuO7OY5suotOD/O2xMSpLCu6Phedq9HDJ3
         /J0T8IYSyhvB53L6T+8z0zsDobry1ILZxUECF4NSIKXupNIp0NSZRwUdwclOolP57G7u
         tP1bLdDg2XzxsSRWBkiEEgbb8XMhkN2sU5p+yqJLZa8YKO7uxgVRChjxLfKvVrP1GLXR
         zxNeJLiTg/vNC1HwlYl/2FRExSulQ9eGRc/gahZEek58Gis8zEQYo9/s2thJ55bwfXho
         pepiBeblL5uAhRe6ZgR4c0NCKLBPOb4CMh+RsTp8e0iGdCviW8kW+2gMEpYxJ89wBzwR
         2Qtg==
X-Forwarded-Encrypted: i=1; AL+hErGWUoonsFnOyzGNI2ZAr/oMszDEpQOfHZfADLZdYH5nQBS7mUum0jmNsZi4VuGwi8NcVbMAUhDQteKhNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIpQl2cGcx77NEPLM/XT9EOyaZOoKtpmkOVYIl0EyJgDcl97zH
	dlr739Q4RdP/ISuGYcM9V+7SrDo82ZlnXUGsnljurhN7ZDgwrfI5XsSv
X-Gm-Gg: AZFdTZdIqmXke216lzXvH0AJyfAG8ZS6x4ooYVqWfrHfkZpSl12reyfy6pi7BTq64RQ
	vW7/L0dCWis8fZKZOO5GAjLRn9jBDpqpC09V5YgFDg5dR3dGHvtJOAWTo0AfJzQ7eJk4OGfjQbU
	+EyXZijoAGaxS1rB1dCYrOebOcPSYQj1+1sa0OcZW7ajaO7XANrADzuOi3cX7GZXkZTEAq6Wu0w
	Li/4MPJxTvgRWaaPCQcZ/4ajMHgOA/DeknN8W2fXwj4m0f2wi4jwnTjJK5/hfL2WD3VEE1LU8rV
	3HMcj8K0i9ayEBptegTxs6/p6dfsZzv3Y+bYaTC+YeEjFX5ZechAGUBHSJ+PSEusB9hiJV4dAat
	K9xn3kUPbWvC+N8VDuzyogUWqjxLPaOd89FbklgGqcdqG8MeDsgxwC8ay1IoNIDRHIhC/ShaOug
	1sR9D0CmzCYAzQ1/WH9QJSwsBRqtKzbOeJtl1PCl/yf9oho4v1AD0GSWDd9M8Usmiy/K6DFjzhl
	dWM/Er4ZznaZz+EFdA0MXv47COXkCrXEihq+R93t/WSceLY2vf2vM3f2BozZLwT3THc4/ipCVL6
	FECZFH/p23ZlK7maZLV7fcbnjte7kQMpbu6QIbXnAaHshneYTEmpYE91+fB7yxG7p/4Z2yqvLVC
	ME73UkcOrDaYHtBo27zXhME34lrVOt9Jo6BI=
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr203454745e9.14.1798238236516;
        Fri, 25 Dec 2026 14:37:16 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:16 -0800 (PST)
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
Subject: [PATCH v12 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 23:36:58 +0100
Message-ID: <20261225223707.128843-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
