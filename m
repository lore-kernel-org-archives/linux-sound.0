Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294634;
	b=Qvrai0GHvYanKuF7nrkNty74XVMPERlGo7xzOqWhZkb9zun2Pukuqfgh5zI4Jsrd/Z9G
	 tb6oWlsEeb92wGH/paJzX8YGzoboeY3PCfPNGgIJ9cHTFf1/sCY04+hI6cuqIPVc/sFh+
	 6k3Jz3HSlyd5vCB4S7HnpXONdAr68qVLcOCKc4UGWcf4Ys6ZB5/AIKHSCdPZRsAAI9D+C
	 tEYqtUNiDLdlBBlF+iw+ArWyfVqjAQRprBg+HzAGK2Wxy/C7ei+h1kBM/fPleCJMHx8Kz
	 OTT4cnGpWV5grYxGxKiQx+T9BGO4zluWArFkvNNdNkM0KV7DMBuzP8ND17F/SseZWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=OaVMhQ9YbxTOAOHiTjdGgudCU9Zzl/O2kdMU6jIgBHOF7m5Q19Fa/D+4D+PMIOhEgEqr
	 PFcC1Neaz19m0jRzE4BPwNqAneprS62yyiaYiSMEBWKASfkCgiLjxoSiCgCaxyukHKSIE
	 OfcrC4QO5bWz/Qk9PafO4Yz8Rfq6bpYfv0ejDpHn7KRWtcFrgYhSaZZtE7g1Udi4GNrI9
	 mm3ae33JE2E58e4fb1vOLegnmMGEYTnlz4+NfZMlH1I7X+7GnDiDWArR/QCH9Xh+8GAju
	 EqJjb2FN9YYwEtlVaUQg0tOeZnR4KkFT62Efjz/EqqGwcRp3A+cyHMfZbjkw1NoPZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLWZWqEU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47877606A33B
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47877606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLWZWqEU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso37011185e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294633; x=1798899433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=KLWZWqEUqdWl9aCBwpf3AMr/uMyhL9ab9UfHReszjvbdx+YXW3vAXHouw2VmKnYUWf
         IMi6r/CEJGwUvz0Ek6ZqZ7u9WUCOGFd/CeRZn2S5cpizSWYyAfgq1/W3i5wB2AWqfyXC
         1hB+RcLT8M6NbnefoRFjERGOXHwUrIvEbaGlwtnzRsuoZLDIfb5/zUV5XoMnr8U/n9X8
         O/6PTaOHW+RFTYUhdr2FQb51TBRTa//k5k+BITah417ThEFrr9bCEKlbHU33zadIersr
         DCckTbhy5OZ8kkX3gbZwc0ILF8qMH9RZBsiEaJ8eQ7j63qsWvHcK538GI0Oei1ASY2Kd
         4drg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294633; x=1798899433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=dVuDwtt3mtcEzoNP//Q0lx+/YlmFGyrb3gnCmiyvRurtXSfXm5/kX7BWTd36NGpIRd
         quIdqb+KulJMWD9Ra5mm+/61gQRxUne7G43HbxO3NR1cVnLrxZRLe+dlTg8yHatrYV6K
         P6blCtzPL7q+hIHxoqHtl8lOyd0+RoG5n5BiXgL1JazDRaKTIZeCPguwKG1YJpzGoVGA
         HX3Y1ioAHlWHgzZfV+7qg8/2A2go/CxEjtszFculdIO9Iu63kcvvI+N4mfZTCg8m/EOg
         QZnlWzH7QC43lkWvEQygmGMG85UxFrob9U8l6qPs/hDsKQubz+Oqp0v9Aog2gSADUoke
         Qdrg==
X-Forwarded-Encrypted: i=1; AL+hErGTh24s1Fhi0pqXKerOqah2+vb0FGI/SLRizAQXh0j/C+sAIOfAUaCYzlcFNKIwiI4NFz8NaMUIu25vig==@vger.kernel.org
X-Gm-Message-State: AB4q+uFC//gpW7EqdS0ipt8LpyH6dLodgfq4YZUgO4ZJ/pbh/2YSV2cc
	ktMWKAJtcEGmaQoJSdJqu7+JwDiwoxrcpMfuHA4gW22OGW/B3gE64OGn
X-Gm-Gg: AZFdTZdHQVq7VKWgWloxxf4hbEnbxPYOlWfekv6mv5CS0cASjppnIjI3sIXmFirmYKD
	ZqRsVSpRkaRocXFILEiKA8HT+bwvopl52sWlO8KnqWmzXb8A6DgVf21fI+liJXVyJwP9Yas7xME
	EwdgkjN07a0qZyH/i+0fZMsVgQucmjpmOYzljBrt6KXKSNnX7C1Sboj2rFP0ZJ1JuPlu4FOmg1c
	RUySK69996w4QGgcb7m94jQlGkaxabzL6626jFiIp3WkrQp4xbbA7Yl/Q4oUnUtYZrD4hy6wO7x
	G1Fa7s1Rfk+4+FTVB1sWsWqgDYLMIvKYmFlFtsxRjf2W1BPo9IBVZSrhm/JKOvNDmodcrUbKa3I
	MsXSPzUliqbRrGzlMfWirh6K0w8HDESVrZGwOGr09X9Iu9tIoJzI71V2uVdS0gAXg9Jb4D5LXuY
	QvtfncNRZBivn9TJS5PtPRMAqoai/u9v9iAWYLFwvPwNIdL/r5Hi4LGeGKlJ2If3ce1ssnvWQkb
	2nGxFZ9s8vW4xXKmzPMxnwG/xuClnQC9bhYmhM+V5VfQQO37aGbp/B9gh6hJhlyXWwIZ6bJHCxj
	NDikS0nHNDZ/U42qdD1JGYpqBDizv7w1qMRkl0bGW2UQ676h06xjZmd3SEuD1FBgbqFcKVUO6N8
	aUJZD6kBhX9rKpbbmZvzyYZLBm+vCzCvUJxKxm2skugGNWAG5BXqGqeQ=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr233104475e9.28.1798294632648;
        Sat, 26 Dec 2026 06:17:12 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:12 -0800 (PST)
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
Subject: [PATCH v15 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 15:16:54 +0100
Message-ID: <20261226141704.961205-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
