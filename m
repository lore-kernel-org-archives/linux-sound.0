Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244035;
	b=FIZ2By4Rrlr0d0bOBwULkb53w0ORJ57hc/mbRiwSSJmSrVt1rGbwB13CwjKMbarlUqFB
	 4Wnt80VYbU8wAdKkr4JetlgBSpUl37i/QwcrqcBsys5R+oqhsAcWfiCu+9CZ/a3SyqtWb
	 C6h5djtcTWVViSncGHUy+QtFvZ/aGugQMPx6UAa+ULzSjL0NW8DH9kHxf5pqKLKVrO23q
	 OI+hYpPjMyJ5HkMeMecrC/Mhxp389sPnmLbAs9Ewb2anAfpgQHlRZbn6PT69Gp3KyETGv
	 WmedOlCb2gX++Uc6VyJs+t9qgmP0ord0lxJSnYMfzLtDdkPmHOU0TKTK9OfXCfOx0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=KWRtPidbHeeZJa9fkiWSXIUhdiAEqVOF6SJXj5SbdXnX6p79Kg63BHADmJDz3dZ571Yk
	 wh3H6SI8vex+0HAAuHfVlnPZS3yN1e5KLThlsYZId9UexROictLqBUej2WdUl6EgDjAsb
	 2vWVHUMhna/HtXDMZt6jufkfNumIy8Rs0qECNAndAg+BBy7YNXA4ISr3bmfDuHoMBqjAe
	 +3w8s05kbZysYg0GZkjXbFUOVjrzxTPof9SbB1xU6VCCa0ho36L1X6MMdDRZnsn6jPWlr
	 3SPxz4mrk0AKJ0zRRaSEkrOn7IiheD0yNHVFjLk/kRuZ3efNokEZGyDfJDSIKX+Odog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWbjglOh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1869B606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1869B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWbjglOh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3354224f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244033; x=1798848833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=IWbjglOhe1qdt9XFxs1r3zQhncO8WM+fhu8HdHz/xlgKZl5MWftM8d+gF5W7FdtYu+
         VpD116YqGVCQeLA29OQU+X1HriZAB5VVryD7oc1wSMqhD9Gb6vLRgpGsPsW+H22MFdzE
         iGzhJw1rTl9ENc8WunS1uLZ6GTDLfoOe18nRQoO05BGkk26xi7y8esK/l8Q6svB0F7Du
         BFLs6BDJV1yNjME1vqXDRqndNwIyn4cIhAIoI+hFlSbunw1cP4FMfmGVK46esA4WvKY3
         J4eDpCuIYWq5PzZWTrffLvIFf+rnGJQbMHfl+/r/wbJtoeZ5vEZzQOogEMWeGhI8khnP
         6FNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244033; x=1798848833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=VVFZoCkEJ0TdL9azCScC6sMOIKWMPWnsY1mkRZdRWxp+7ziGfBLVebIoot5z7q6+Vn
         BWzUt483bbfcjatYCJAsYN82cjeSoqlwM8dOV7rnYbOQVS9WDYLQ58KMCguPLQ2cfUg3
         EWMlQUyM5TcQTl7b4jzK3dYtfgxhFoEdAC1UY1hv8GtGAEvtM/072irb0hYvP2pxVuOI
         049itCCmgbvCI1sWAPze2VzRCbd3K0F53zYit4VMn/2gaNjSNw09EiuWjtYY+JxtxM2q
         1NVrhn5lAWEvgd1g98g+VfsWO06C17f5cIZENkmySTU18hd0HU6Ks1mxfRXXXxTqTW9J
         yZ/g==
X-Forwarded-Encrypted: i=1; AL+hErGaepI3/qygH/RMwPff633UYfm8MknwDRqWMQiCUYv41+Y33slfjyO/fr34qsRCOzKILIf33WAixpMucA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKuPHjFwfrneN9J41udVEPwZzawbnoKSefSOD4d3XYLu2Vobk
	ftpgPKYjuKGW7P31SpF2pj8bYtSKqyqJ2vbhVkLtfa08HzX3X0B2Nw8E
X-Gm-Gg: AZFdTZcf+cVQ8pm0C0mnUYua2DB9R3meqG9nkL72JQlXtB3FbxI3I9lEXGetFTrWYPg
	PZbX2AjPVp2kzGRFdn9DDHOrUhFusI3C0inTGH411e/tPcg2wlM5PY650Anj6BDGs2HeraH2jzB
	pHL7Kv8xiVStdSY+CtGKDG5es7nRotBVC7UF3tmI8CUQsJWTU0ybt5/OeiFCzYzNIKQ2TRBl/SR
	YCuX5ZEP0Q61tE7lJfjt8VKO35+CUqvDWZ+31fo1HL40o+IfdkjaNl4cM6lJsM6rg7WMDJq/9oa
	M5Sj4hrnmVatGOEb4T7y/IerkcuxYeN+ytEANeFqXDdfuYvzudvGZgAk3n31RbqPoh+tFqNi+9n
	iOQB0vi6EaRWgfapriaH8WUps7s3LfRzM+jFBZOjnykwaScV7GNdN+umuLEqtVxGf3sJV9nNWBL
	neT4/LNKiIwk7xbWY+ODqRpXPrrDIzupNTzzOE2yuBlB3Ch4ZbmQjF2fXVsrK5XouHtYr91DOr1
	RogwLWTrqFvuVtNGnfR+Fg9zk9SKK/QZFa73a73eKmouBaYgUrrVUgBAOo0DH4UkdStXK8zlNI5
	ZO3sQGwFyAw/EJgwlLThVtzLtZTEGcGBXQcVAqPUfAGUgv7BEmSOxneB28UdJ2wDk2sOgDe6yCM
	X859oywoVWxWzSuZC0fc/fBuj+UQ8iqXtd+s=
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id ffacd0b85a97d-4f016544d5fmr23056443f8f.50.1798244033379;
        Fri, 25 Dec 2026 16:13:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:52 -0800 (PST)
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
Subject: [PATCH v13 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 01:13:32 +0100
Message-ID: <20261226001341.211005-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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
