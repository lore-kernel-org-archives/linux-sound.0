Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161430;
	b=LvmtIne2AavfU5wp6qLcyuBkPuHoNpGHw14iVcl40kVL+T4D5CbPlFDNyG+FYYroLb1b
	 Wf1WhxuqdjqkCtvsV7pHc9ivBxKY20y52Kp4oSsQX2vP93k66a9iDAjT0wPlkU7femlcb
	 9K3/lBgIdejjMBQ919CqD2u/yjP8v6NE4OQwzFCY9j8cwuPlw/HNsb+asiJCeFu8NwQXF
	 5H62XX6Er5hH/3qx+Nm2NKRIWJ/gLNPOcXnLNNgIHhR4UGdAqOHyOO7xSEL4gjmD+a+S8
	 0nd6ALAFjPrq6+BKUirkW+ucU9OLvkgd48qqo5vEC328WKHLfhALKITOAXhI3sjrRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=KbFb6TqRbVu+7SuSoPpuuHNpvdsVygktP8smc8EX334vJb7/3XRmD1ypeHainl1jy2UG
	 5wu5Ut79Qjb3p184M631sNeIpZOoYlFGUnVx57JIKnBF/4l1KPpJuRxZVoqz8QBzYWF3/
	 S+WxckB7yvrsC9EHagTG8DN8eE4NL+NwdG2oeLxujXsNqDJFkHV7tCyqROByYSybkbvYE
	 1C8NfJDe2sFew38zVku8zwkSFgGUSi/OSnohWTzjte7a1qSvKkvBcJqAFCUROtGCiW8VL
	 AxxIeujtaRnE2hmx8rJDQrzFOhYc70lz7XeBT/PQp3VhsRcjOmy0QXY4YVf/dQMkXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0hjaJ29;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9361D606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9361D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0hjaJ29
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23409545e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161428; x=1798766228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=k0hjaJ29DMjhJivZcXCOdL3Pb8A4dOg6R8/bG01q1NW/ip55JA4D+0jkpngmIjNCs9
         75v92owMVf31/jLPUrCjHQ8nHlXhh/c50JT/UddAVSxfSVJdEDRklAskqbVg5h7GKo7i
         QqV8qIJ8yMSexpPo11Q6diGFANV/ldkimy+oFyWjXYOTqFJWHeoDls4OPlv40QRz/4rm
         IS2AKoeAeTIH5GnivEnNq1o439Oi4ItcIjjJSLY53LBv8+KKYYXlgZaJvwDww8xqboqB
         ULeYsXAg8r9gurrRuJxFG/dskukk5pHBwClOE7hRGP2IfB19T6lfHLDwM99jLWb8oRtm
         zfjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161428; x=1798766228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=OK4uhONVtSkWDP7SScZXEys8Gsa6vEr9KTj7Gr6PHciKqstn4aoFJm+S1UTUmMiCYQ
         6bPxWqgjRKwQsXxxOzBRemnGPqbC0AA1q8f/WqWu48SEil0Tvj0J2TW7JA9kGw8ppN8u
         771hmjkZjr7JWbNzJDJVXRTRZ51zXK776MQsRxK8caatz5AlSeI2H40qtWprNyUy7ho8
         RMloGmW1gjphGHF110gcTVhgmYGzshOjUuSmwESs7lri77tTSBPmQv9b1qhFo3rseL9O
         T9ue8UOttJ792zXD39kIe/n6d14KJNj+CKbe51+/81qfeO3YVmT0YRms6fDXwDZG8uDG
         LLog==
X-Forwarded-Encrypted: i=1; AL+hErF7FFqjuWTrxR9N3WHDgAAkmOgNgfl9WIycTxozexXH0oDcrndIKHEHZBP4qsRU/xQgkxfux10CmTBUoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCPxL/PFzL0GxVrhhYS0byc+K5ABuBC2uZkO9PV0STjvOQBFwm
	3x9Uju8ChgtxXxhRV6b3N1bBZXoW0q/VuP6ZIifAX3df5R903DStOj/C
X-Gm-Gg: AZFdTZdD64IFWCCz18nKOXSYbnJptXxuiE1jUZYBhAmi/1uh4cX8x+IU5SFJ1jGOwn1
	gng0JdqWGCdYItTV0B9ydOi/PNS1O1XT2713kd65+zJFIZsOx83+5Q73xCzDuFSXLEhnPMBoXFX
	zLB7ozIuM57rf04PRpfAagAn6jp8bKsy2ZBoo80dLvsBxctYSemyJ8KloszdddfoUroaA3OKILe
	Ga2MJsi4jOKxJJcNwa6peCqRqr82b9Vfe5386jHmf97OdPQ0a0GYwKPXbehBLACf2qNTDGCI8RZ
	GcNeC0FTjpidTCmFyNo7oggWxWL3qj+JSfFup/3oeHUXk5fBmwSAvwtXHQwTG88dz+Mera1obMe
	4urP8Y2yviadBTDPEUtLShBSToDH2+vaC35qGqh1yg2nC+xUZZUbzDBCfHuZdCOdb+73HHPsB4Y
	zi/LlJY4XfVQlzfUxT8vY1FE89/qLNu/9NbCMaYri/nIskdHs+9Qzj7F8cqVYlIoeMBaRXdLtkQ
	hSerwO3sxGFuVMKfdFe2gIKFlUhZHOGtkRwIeK4LWIqAuIgpnfSd+QWKV/BBXZlLTCCc2deOd/h
	2y41j36eW4zvSw0lhXWJkF57+quYMXHkukpTpZGYXIhjbLlWv6hrDchcC9FeIxsahmOuWX+8epZ
	KGHhTl074ZZg9849vT+CCtzUV2Tc6Z25LI6w=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr177640205e9.33.1798161427740;
        Thu, 24 Dec 2026 17:17:07 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:07 -0800 (PST)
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
Subject: [PATCH v7 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 02:16:50 +0100
Message-ID: <20261225011659.702203-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
