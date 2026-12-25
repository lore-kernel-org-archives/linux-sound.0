Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161432;
	b=BFKvxhJ2fZoOTFJg6SVud7osBd2y+UGVS99Cf2y4h1yQe9rnBWQvaCUrAzHQz+yl6X0L
	 r9/5/wxIVUJXnpHJsTxwAGS1ZI+EIy/mpRC82nO+UC7DbKfLWhLrYQV+4bUkIPmvs8B5D
	 pRnIOGFeiMy/3D7BJEf5a4tAV1vi79iE8BJUtQk3KvQXjkrQYcDK721aClaLYMgTTgyZ9
	 jdy4akbXI/xj5tGOuc1uZxx7PB2vnbMNlZLEhCLuudpCu4Ydc9lofTfRClwdspy/r5kAB
	 Gs7xKQlQzPThltgSqYkLwSob4VUE16hNurNWBajsH+GiMnb1owmc+ug7/lJhhKTAJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
	b=pTZ0Lv2BW0tozn0uSKMvDLBCJFds2UpC8s5ll6z6QkKLDB3InzwybiMBpWMo5/Z2AwC1
	 4g0E9vbWs59vYhJRJYWDO2jfEd51D0pl8J7EA7ZM3b+JcPuPpsxlWIq2v4ddIfaP8teWD
	 jpE3OGuyNNPXlrT85NttRziUwm7xw34SNXP6Dft5D3reJyEHShmSn0TEJRPe61MomDyvR
	 4NnReMV1imARLLYJjj3PBIg8zMCJZwnVNEY4SoaUbQ7hUkRyqG42lQd/45RIFpgP76koA
	 35Aovpxuu8VJxp9TJSvFUdgXxQKGTQg5xlKz0yjBoJIwXJwmG9UKIJGT/pwIh0OGznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2bG26Re;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B021606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B021606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2bG26Re
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2860868f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161431; x=1798766231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
        b=X2bG26Rey6N3QLZIsBctzronfwYEqgSMaxUcA2THcGBmYysSIyhONjv8nH6YpoAxtr
         tgwb3R/1aAmMI6g6BoMV5b0Qr8Jbb49eUE4XOZxIkS4wgsRt11x3/RfJ/ebnDn6zEnZs
         lipbDFpt3qWOaRE0R4NM8uEyQIz0uDbNaufAF6nFczkKN2G+D8ZEZzjbGxqZdAZ8GFMz
         UN5XpxpSWO9qFxlEdnH/EQh2PnsJhxDa5tzopsff2OmvFxp/KXjbS25l2bgIt/CtehIx
         OkjSd5MeRlWEmk9nQWWoSAA6fjFMP1Xyug7qHzYJEHRnMhJdUyKZHA73dNeMtM1f1iCj
         frog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161431; x=1798766231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=78mVFXebcRVkCn3ESKSkzPlIqVNhsh/CojsC0XlsXWY=;
        b=guWCx3OjyyKWL0mqAAQrQs7d0RT1uQD5XEzQG1Zg/49dyr9omMPM/7g9UeYWvtDgEf
         C3Ss6bgVbvmhuHufABBbZDnpVPdfvGtcfe2GLHVfa4Wv+VC36C4u/GoPCXpEoIDIKorj
         qL0soLoKP0Cb7zxDUSyzWfCMvvAS1z1psZgoe17UeU4u/wbVQaYmb2ntvLAXWYF+PssE
         SKFQlGr+OvuAAifLt5QvGBiWt6+m2a5Mlkj/ghEMSd6NQJ1j+7289m53VCDrNQp9FbVG
         IniP5bMlEarHoXIzHS2P9GDlPcTTWWEjI5PkNzxwHbyUL1W4ueJnJ/8tGOk/CjrWKDWS
         MDnw==
X-Forwarded-Encrypted: i=1; AL+hErEvUsS5XjhGagykT3tA3OFre0vXh3/6m/mw0FAKRkKGvpE3Qri224u9QGptc8rOeJibqUeTJBK7MIDf4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeXhyClHzIGFODelmDmvR3AxEx2+99UK5YCsAJQMuzoiulwtyg
	8YVyuS9oomcdm6619ZutXGtecgJfm3zCE/3dbdnA0F1E/pOoZQo55DpC
X-Gm-Gg: AZFdTZfEp4ijvpdwx+xrxNO+KSaHnjefuTn+DJWgbcoh1T7MGgCrowowZWPkYdGW9DX
	/guDIIy+t7jrc+uZ2Lf681c5dysfCoa+/GU1Y8OcBWJTZ596Jg0aYHYweOsrg1MIabgQ8D63I7B
	ewuu9/nPRwIsmK4FRsIOSV8YKZdajZ7sgz9mBgRdMT5s7iH+tr+JrWXbbQ+wy9/L1pLY+FbOwRj
	hQuaKuhGgQYeshc/LfZDvuKEuWOuZCTCaBHqB2aYiCGzg4jZQRSo2SVMgMIiD+Az2i86eLO4cCT
	sqwcqEgHeseAAfyXSKhGWIOu6nrkybJ0xP5pdvDqCKXSBVL0kUZNmOgNQ1MC7hRg1LExhNUkw55
	vrqH9TvWJypKbXEctJ1PN++EpAboTCsHSixz3DLj6SfIYDHfbUBuCWsIUDSWc9P0Hb5qjNNwhuw
	4q35hmqiWQXZE6dbd21Kok95HfAkQos4aXRE0Wy+XxjLAfQfa2KejIAwfmFANyYzg5pm/5ZdLAx
	nexUvYDmp/NB+GbdSIMZZm3j0WRl00+bduNy+RKZL8PBdVxIMWlCSGyldo0W16syPciIgWWZR3s
	UK6TOg9Fgv0W11GdvU2oJb2oi7yhX7O6gvC7V4FuOQxuRWcDHS5Rdf5ciDMradwwnZg1a6ZT28K
	wYyghMEjfetEDWrnwG6fqLnbvXIo5VzznCIU=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr5094481f8f.41.1798161430947;
        Thu, 24 Dec 2026 17:17:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:09 -0800 (PST)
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
Subject: [PATCH v7 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 02:16:51 +0100
Message-ID: <20261225011659.702203-3-mauriziocasciano7@gmail.com>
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

A button held across suspend needs a release even if the machine
driver has already suspended the card. Reporting the full jack
state also runs board notifiers, which can power up the microphone
bias and synchronize DAPM again.

Allow a driver to clear its button bits under the jack lock and
report the resulting state to ALSA without repeating plug events.
Trace these releases just like full reports.

An IRQ thread can pass a D0 check and then sleep on a register
read while the card suspends. Add an opt-in report helper that
checks D0 under a per-card mutex and holds it through the notifier
and DAPM sync. Drop the mutex before calling driver PM callbacks
so they can drain IRQ work without lock inversion. Existing users
of snd_soc_jack_report() are unaffected.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  2 ++
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     |  4 +++-
 sound/soc/soc-core.c     |  3 ++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a2..afcf464278615 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -89,6 +89,8 @@ struct snd_soc_jack {
 
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
+bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask);
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask);
 int snd_soc_jack_add_pins(struct snd_soc_jack *jack, int count,
 			  struct snd_soc_jack_pin *pins);
 void snd_soc_jack_notifier_register(struct snd_soc_jack *jack,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index c4ea38e4727f6..a45f34a41cdf9 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -966,6 +966,9 @@ struct snd_soc_card {
 	/* Mutex for PCM operations */
 	struct mutex pcm_mutex;
 
+	/* Serialize opt-in jack reports with the D0 boundary. */
+	struct mutex jack_pm_mutex;
+
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
 	void (*fixup_controls)(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index ec79e51b6641d..4fb7f264ae68d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -122,7 +122,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	snd_soc_dapm_sync(snd_soc_card_to_dapm(card));
 
 	/* userspace can access us now we are back as we were before */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1327,6 +1328,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
+	mutex_init(&card->jack_pm_mutex);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac..a7df004511869 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -462,7 +462,8 @@ int snd_soc_suspend(struct device *dev)
 	snd_power_wait(card->snd_card);
 
 	/* we're going to block userspace touching us until resume completes */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
 
 	/* mute any active DACs */
 	snd_soc_playback_digital_mute(card, 1);
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571a..78910c6343009 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -76,6 +76,57 @@ void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask)
 }
 EXPORT_SYMBOL_GPL(snd_soc_jack_report);
 
+/**
+ * snd_soc_jack_report_if_active - Report only while the card is in D0
+ * @jack: Jack on a registered card
+ * @status: Detected jack state
+ * @mask: Bits to update
+ *
+ * Serialize the entire report, including notifiers and DAPM, with the
+ * transition out of D0. Suspend drops the lock before driver callbacks.
+ *
+ * Context: Sleepable. Do not call from a jack notifier.
+ * Return: true if reported, false if the caller must resample on resume.
+ */
+bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask)
+{
+	guard(mutex)(&jack->card->jack_pm_mutex);
+	if (snd_power_get_state(jack->card->snd_card) != SNDRV_CTL_POWER_D0)
+		return false;
+
+	snd_soc_jack_report(jack, status, mask);
+	return true;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_report_if_active);
+
+/**
+ * snd_soc_jack_release_buttons - Release held buttons during suspend
+ * @jack: Jack whose button detection is stopping
+ * @mask: Button bits owned by the caller
+ *
+ * The card may already be suspended. Keep the jack and input state in
+ * sync without running machine notifiers or powering DAPM widgets.
+ *
+ * Context: Sleepable. Takes jack->mutex, so callers must not hold that
+ * mutex or invoke this helper from a jack notifier.
+ */
+void snd_soc_jack_release_buttons(struct snd_soc_jack *jack, int mask)
+{
+	if (!jack || !jack->jack)
+		return;
+
+	mask &= SND_JACK_BTN_0 | SND_JACK_BTN_1 | SND_JACK_BTN_2 |
+		SND_JACK_BTN_3 | SND_JACK_BTN_4 | SND_JACK_BTN_5;
+
+	guard(mutex)(&jack->mutex);
+	if (jack->status & mask) {
+		trace_snd_soc_jack_report(jack, mask, 0);
+		jack->status &= ~mask;
+		snd_jack_report(jack->jack, jack->status);
+	}
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_release_buttons);
+
 /**
  * snd_soc_jack_add_zones - Associate voltage zones with jack
  *
