Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207557;
	b=jd4sHMq/8/vIYeiVerHYBSrsHv8J++NTuzb4P4vQGGD8LdZN3k7hFRy3rus1cZ7ekjED
	 tFoV+pKOCq3+TC/ytu2MOor0dJskElGllTKXDEKK8pcCeFJmSNBHWGLDTCGT6LHhYY3RJ
	 RuM6hxBspb83gSAPlNLXRv0Ks8iqro6GkA2FYWbkZeOS9/4Mrz9oyGqcIMEWcy76MB4IC
	 Zn1AB1+Vwop71XZv8v3+9NKIGG7TPJOszI5Qq40iJiuUkPMRrPsBTtW0wvDKasytyIFHx
	 BWfptGoshByAAMiY0VTcgx8LwCdWqvid4mXD2FwyPsU2IrnQ05xMhnrVas3IGK2/PkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
	b=nrWYcA+P6/zo0OWhyCDfDvzaiDMXxsriy31pGL7hcjYW1xQiFuY3I0BrvHeJ7r1+waDY
	 egbbNrBncLzQisbdllpbI5iAvAB6Y+EtS/CoCYADx/CsSEM65JdrpZotk87gYK2L6dxVW
	 zRhVOOkwok8dRfLzQi+LfiIZek0+VERfX+3LtUP+KGNvqc4937IZJYUA1F7ynfWs1XvG6
	 VindlNgFvKl5TbgrU/VcfirBVbTPeeBQijy5PSsYYi0LzbrZEnGkGBJCSw76VAMJSnfoc
	 3oM2tTn9iOwUfYf/j6ygcpMJ+LNyVK0Y0XqHx5IBHa7tIPGBh+qS2As0Kr64GoKhipA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70b54C2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A376A606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A376A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P70b54C2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f154008758so719878f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207555; x=1798812355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
        b=P70b54C2t5LHaGCmjVwIcQoj/pXursUhbV8qOlRlTxfeSbmCMVAkWYXmr6wjo+5zp1
         oiXlj/t42Tijss4gr2k0K6nyJP3VzpeqMwTjjvLbsxuGGZZDqWwFe6QyPxriqNO24VkO
         AM6T2+RpiG/HxW3NADcqW0tktkrweF4/tUhkgNoX8mWi3EiK5RNcuiJ+k63NBpOyEenh
         TXn31/rE+6NDhN3DoUegsfAbn6+d7G7fRjyKGjsrsvgRI9E5gFtA7F4t3uNbe8ap5qUp
         IL2J1JWygcmImqGKrbnzICDB+4gK3tHNQkyIxCugz7nFVFZ3iZQYLpqe5O7u9otBoVp5
         OuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207555; x=1798812355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a8zcNEgLFI665K0EPLsCAuTz1KUXc8dqTBp/KKK55NI=;
        b=2GDD31Amw5J5e6r5BAiPX3CTZpUD1f2l4kRSnMuIJCGFhozjUXFHlKGfw4021JC2KM
         ljqcNHw5y9vWZzIOu9vx57pPvax6Pm8FF7h4iF+i4DGRyV3dTE7p4pkfwUWZHmFnOYqI
         WxYyS38Qgr2Fcc0xXIGIxQmAQDA2LyDZF0bgquG3+zWq3LUTlvT//TItuJ9dT8BgGdid
         pVjqFrGW4SmdsTctjHPLVcIexizUZaVDCDGuzY41BJ3Ke338qVIDxI3UAsSPUFpLOUUQ
         KmQBefCPwvzNVTHCMfARiL8aF63sVSETUOPxFNphSbbdTCEq32sreOv4FiORU1ccyrzO
         SvMQ==
X-Forwarded-Encrypted: i=1; AL+hErHaqewB1qC7TtjM0Zn+0NKY9kQCjRbGa5143VJmaCD1m+CmgBkOF8iptiYUvZNF0DpUotRdTCU5X7JSEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Asm3DoWgtsfVxwCurshx415nrwALEOdUPxPslc5jyj2w2TO+
	wwm1A2hHgZvZcB50ex82JQ2D/ftRLmV+Ku2ildKrPpDwm+2LRXdaWXf1
X-Gm-Gg: AZFdTZd/uufCYSlP90fwXpBMVCBScXuP61vYVAu3T8IqREUXaxyof2PoSEx8m0nyXe3
	zC+PA7SjpV9IbCG+440U47IRDXZO77rwm+OoX9is5NYZO/9kM3xl+hVgvGsKfwtO/kQpStb2aLg
	tlB0l/yhjWj7PXYQxhpd9o5kUGum+57pTqD6t+zyN1WD/s8Cw5t5cOyKQa1jR9FpT9disptrzZs
	AUPFlh3C8BswZcNYNmYg13+H8CKGn+rwW6273PbQ0fRtEJ0iPYt6QnfzT0qhpyT0jrOGmy9l1Bj
	+eSJAQNeqpjXyPeAiwMI7VNDsJygUUgz7vIdkHNok0T1ier63ZzyDsIVeITw+qn7DxnKMn7mYc3
	4ZTI+xRWjmGK/uuvdyMKWt0ilQubrSfq+cFm93ZTkRFNvMvAVzIABB7H+LZdAsPT9NftbSDAA+d
	9RHCIZ/Y9uaMU3FGrmHhaCiaaYjy8UmzgT6yRKbBuKpfq+VGCm6T3vbwfBghDRnMN/611N2grah
	pBTx+6zxu3d0B42Kk9UsIIftN2HHPZEUdwnfTcwNTcvKR0eUWitoKaqUaFKIAt9t9PZg4owzd0d
	o59lWhdCzFifat8HcplSnDZwhq+uVWVAzHjWTGCDEbR9G19upNZBlJZsp5b+KMmHXShXgA0WtcY
	JLkNI3MmDRp7JQ5vqXaquV6XupeAnoRElkS+3Onz1n7fBcew6zZgL
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr19351956f8f.39.1798207555010;
        Fri, 25 Dec 2026 06:05:55 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:54 -0800 (PST)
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
Subject: [PATCH v9 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 15:05:36 +0100
Message-ID: <20261225140546.445667-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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

A jack worker scheduled by ALSA registration can run before the
final DAPM sync and pinctrl setup. The card is already instantiated
at that point because snd_soc_dapm_sync_unlocked() needs to see it
as such. Moving the publication point would change what component
callbacks see during the final sync.

Use the existing instantiation check and try the card mutex once.
Bind holds that mutex until setup is complete. A worker holding a
driver lock needed by disconnect must not block on it. Contention
with other users of the card mutex can delay the initial check, so
let callers cache success for the duration of a registration.

Keep the check in ASoC and use a standalone bool with READ_ONCE()
and WRITE_ONCE() for the lockless instantiation test. The caller
must still protect the card lifetime and serialize with disconnect.

Sashiko suggested reusing the instantiation state. OpenAI Codex
assisted with the implementation, tests and commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h | 26 ++++++++++++++++++++++++++
 include/sound/soc.h      |  3 ++-
 sound/soc/soc-card.c     |  8 ++++----
 3 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..8c6b0eee01414 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,32 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+
+/**
+ * snd_soc_card_bind_ready - check whether a card has finished binding
+ * @card: card whose registration started asynchronous work
+ *
+ * The card is instantiated before the final DAPM sync. Bind holds the
+ * card mutex through that sync and the subsequent pinctrl setup. Never
+ * wait for it here, as disconnect may need a lock held by the caller.
+ *
+ * The caller must protect the card lifetime and serialize with disconnect.
+ * Cache success only for the current registration.
+ *
+ * Return: false if the card is not instantiated or its mutex is busy.
+ */
+static inline bool snd_soc_card_bind_ready(struct snd_soc_card *card)
+{
+	if (!snd_soc_card_is_instantiated(card))
+		return false;
+
+	if (!mutex_trylock(&card->mutex))
+		return false;
+	mutex_unlock(&card->mutex);
+
+	return true;
+}
+
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bf..9d1e99e8440be 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,8 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	bool instantiated;
+
 	/* bit field */
-	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
 	unsigned int probed:1;
 	unsigned int component_chaining:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..1a0888fc6ea2c 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,7 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
-		card->instantiated = false;
+		WRITE_ONCE(card->instantiated, false);
 
 		snd_soc_remove_device_links(card);
 
@@ -1098,7 +1098,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		goto probe_end;
 	}
 
-	card->instantiated = 1;
+	WRITE_ONCE(card->instantiated, true);
 	snd_soc_dapm_mark_endpoints_dirty(card);
 	snd_soc_dapm_sync(dapm);
 
@@ -1221,7 +1221,7 @@ void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 {
-	return card && card->instantiated;
+	return card && READ_ONCE(card->instantiated);
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
@@ -1299,7 +1299,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
-	card->instantiated = 0;
+	WRITE_ONCE(card->instantiated, false);
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
