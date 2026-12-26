Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318170;
	b=vi4fve9zNr3KKPwaxh2eXPSyF8xkntQ+t0CbXD5bSJOY9IDPs+xaKt/KLbU9UT4vI+yA
	 H+183Gc2x3pGJKMh1dlZeTRaLqq50DbPb+W1R/l1goPDphH8AaLl4wBUlr0SaxNywFoRA
	 3BUEdMxrRFLOKJzPRzCMvomF1xDGGBTB25v+ZhrO0isZIaItWqTmJ5S+zlEuyfkxc6Tje
	 QWuznpQNs3C+3/bxOdH9gyGUnoOCgZDggBajFbioCUhssvnpEj48IPO8spAi364Qmokpj
	 wRneEJCUcvJsLf1NCrdir82ZwvYl2PS2Qsvkl3q/E3tOnVQDi235L91Oue0HJEEFp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
	b=ieoiO1BPYsGMZjAiXaySPMlZCd3E1YGxAEIqkR2p1Yr7P1+b6NWJtgRWs7MwX3iOoTsj
	 67oj+2gHmeHZ9i4laVvllEdOhORoBriZOl53BkElmv0/1K6OyvSQQI51vwwiZXV/fvB8L
	 20HGSDj82BpDI1XU6aA6grDLPESUh4N6Oi1WazDHBq5L9no3iaIYz5jyhk+RXspWtBxE0
	 6cy/br/x2Mc4K5ng7ltBzFcvZz/eMnBIX7MdqUs8Ev8Bj3tbtCB6P9iUKzyF8rJ/NYqUf
	 0h1XukQ6N99RmO4Pp5F0JIikcVzQgo+SkKnP6Lb083bMUuKi/caNHIShRd7AIf8+Ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWyIAp4T;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEA8606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWyIAp4T
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26613585e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318168; x=1798922968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
        b=wWyIAp4TRxDMFB0p8npAhNxldXdCxbMOs70qGMkuTjeV3j13noDikVVetn2t+G640J
         xjinNkAnbPit7WVQwpEU/2pda4XpmtQwBRv949A7TEEyDf74nlzR/R/Yt7O6n16Oy2Ky
         A9r0mblO1aT6QsODzs7Vwrpwx2FOfidpsnLRxgWuMf9mRfvtFx7DKlnLtglLCLWlkOqE
         cK3uCJKAnzwE0b3IbjNP15ILNI8Di8IRg6OtK4n4fSDvQg90Foi2Ee6x2fBSGTy5hSS2
         FCmG2bk1LBcNVTDVF+jmTxmRTCvNuvDWlj2rvKR3rce5TRtKXiPXENoFaKcytHljrlQ9
         etcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318168; x=1798922968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4p0FkA4iqpRFhAmVlNYEeBxidhwtjS3UaJFUe0Hr6O8=;
        b=s8nhrtXlhFsCVaR+FWJgIibAG/qbqS2vMPUIZcqAvpPzsP0z5Kom1Lf1wwVsadR+KN
         ncjtNMxXFKw6T/X/iWjYcq/WycqzFntaVpi1GMtqB5v0qmnUcea0nGnRGtdnIlziicGP
         DTKpHWrVsuYVrb6LFurjSKCPE9AYM88/eQYa1v1dNZTNX6imhuoFdOrJYyRL/eXf4bhu
         sqUak08Xx749ts9uHKIt3+ONgnIEKm7OtxFqW/2qqjok7gJHM2HmBxD4gJK5HogCD1HN
         qGiONCZtYknrlTmo7tIU/ym9vqUgImtz0UsTHnet0L36+oXzbuO7t1TzsmuXp+u8y9zK
         Sz7Q==
X-Forwarded-Encrypted: i=1; AL+hErHpXgbWIklatySwBDZSBZ12yT8jd4a84wLh54prYQ84D8UzyWDrD6iNTlmpYkVLesLhezm6M5m0gPIWww==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3nYa+ZNBxOktyeHSPDP0T4BVjp0dlQEcJxQ7OTp61+MK/fOuZ
	N5UyDUZkwOwiyr/DcO7moLbKH/6Hfn6yvzA69Tz/ui8a0ZyBsJ6wdONt
X-Gm-Gg: AZFdTZdAuNspwOIWx3eN5LGscBlCWuH/NJItCtJ9LMkiHDTXyfmcclM1KfPqP5DjPWu
	YxL2vQx0GfQKXciFPn+Cypp+KpSh6SB38F06agQh5Hz1GbWHhy6j+V9QQiUKltYREBTicHP9fIK
	YFWaRKWbIvUoeHyXO3YLdOvj5OXsNqn9MSRot7KnsjjUgvBNlo/5yRfOEZaV3NXrfjlhF+n1YV6
	aJGOgjjHb42j6ZMjxz6t5/f3DG1sTzC2ppIGQG1VpKvp0TpJyLaHRZqG74Dotfwqa7G+iNDtiFg
	T/PUnCjIyUU1Diqr42+WJLP81ZBnvlH4MWajoJHUU+NCVOa3N7KScdvPiYCEut1btT1EqgU069q
	4BxNRJtD5fNRSETxpHkx7ji7lwMHN3PAniABfiD25xEvtrvkyO7IE+Aef0/EQ46TZxxAjIS5Igy
	JO7P4bjYqy2k2FpweNj+H72VTKTEAUWxqPRtZocT4N8uT53E2LaUAhEiG0q8lu8ye44kd8HnKDz
	VFbJo/iojajQF6gs2IkeMlnPTlk1fPFEg3XMJ9LP4QTgoUdVjjxxwz40GszhIlZZdaWhk8YVJgS
	rSjU/6Wb7WA84E4DStIOLFbbK74blthcKwTGP7IThrjGr1cYbXErM85Usy4g/+atfKNXwsyWjA+
	QA2P6gykpcMPM4JJlPFmTY3gKfsVMs3l9Tqch
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr257173625e9.23.1798318168453;
        Sat, 26 Dec 2026 12:49:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:27 -0800 (PST)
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
Subject: [PATCH v19 03/12] ASoC: jack: Track detector lifetime across bind and resume
Date: Sat, 26 Dec 2026 21:49:05 +0100
Message-ID: <20261226204914.1546866-4-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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

Jack detectors need a notification when the card can accept reports.
Run their callbacks outside the jack PM mutex after bind and on return
to D0. Disconnect detectors before the jacks they report to, including
replacement jacks, and drain pending work before stopping the detector.

Validate the entire key map before changing input capabilities. Share
the button count with ALSA and leave registered input devices alone.
Unwind a failed late registration without recursing into the caller's
detector lock.

Sashiko suggested separating detector management from the switch fix.
OpenAI Codex assisted with the code, tests and commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/core.h     |   1 +
 include/sound/jack.h     |   8 ++-
 include/sound/soc-jack.h |  16 +++++
 include/sound/soc.h      |   1 +
 sound/soc/soc-card.c     |  13 ++++
 sound/soc/soc-jack.c     | 125 +++++++++++++++++++++++++++++++++++++++
 6 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd491bc7047ade577e29fe35aa2bf975..04e43d6d31da62585d0a6d50b2ca44d9720170d4 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -47,6 +47,7 @@ enum snd_device_type {
 	SNDRV_DEV_SEQUENCER,
 	SNDRV_DEV_HWDEP,
 	SNDRV_DEV_JACK,
+	SNDRV_DEV_JACK_DETECT,	/* Disconnect detectors before their jacks */
 	SNDRV_DEV_CONTROL,	/* NOTE: this must be the last one */
 };
 
diff --git a/include/sound/jack.h b/include/sound/jack.h
index cf19c333e2eb5c0f4f307b7c1f38fd972fa0f30b..69cf2a74593cc3fb8da592a5cbfa2be2d2af8ec9 100644
--- a/include/sound/jack.h
+++ b/include/sound/jack.h
@@ -57,6 +57,7 @@ enum snd_jack_types {
 
 /* Keep in sync with definitions above */
 #define SND_JACK_SWITCH_TYPES 7
+#define SND_JACK_BUTTONS 6
 
 struct snd_jack {
 	struct list_head kctl_list;
@@ -68,13 +69,18 @@ struct snd_jack {
 	struct mutex input_dev_lock;
 	int type;
 	char name[100];
-	unsigned int key[6];   /* Keep in sync with definitions above */
+	unsigned int key[SND_JACK_BUTTONS];
 #endif /* CONFIG_SND_JACK_INPUT_DEV */
 	int hw_status_cache;
 	void *private_data;
 	void (*private_free)(struct snd_jack *);
 };
 
+static inline bool snd_jack_is_registered(const struct snd_jack *jack)
+{
+	return jack->registered;
+}
+
 #ifdef CONFIG_SND_JACK
 
 int snd_jack_new(struct snd_card *card, const char *id, int type,
diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index afcf464278615d3319ba91f34de805dc8d8b48b5..ec41231b6550aa0447f8e122f7392fab75f98979 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -87,6 +87,22 @@ struct snd_soc_jack {
 	struct list_head jack_zones;
 };
 
+/* Embedded in the detector driver. ASoC owns the registration state. */
+struct snd_soc_jack_detector {
+	void (*ready)(struct snd_soc_jack_detector *detector);
+	int (*stop)(struct snd_soc_jack_detector *detector);
+
+	/* private */
+	struct snd_soc_card *card;
+	struct list_head list;
+	struct work_struct work;
+};
+
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count);
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector);
+
 /* Jack reporting */
 void snd_soc_jack_report(struct snd_soc_jack *jack, int status, int mask);
 bool snd_soc_jack_report_if_active(struct snd_soc_jack *jack, int status, int mask);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a45f34a41cdf948df9cd7e5985aa4145763941c1..9ab76d87062bdcdd2536d1ae0c60573a2f64deab 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -968,6 +968,7 @@ struct snd_soc_card {
 
 	/* Serialize opt-in jack reports with the D0 boundary. */
 	struct mutex jack_pm_mutex;
+	struct list_head jack_detectors;
 
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 1f4b7a6d114b5e2b151b0b0f9c2805fa8c32628d..4122a23b7f1fbfacc8c31453d594c905f1225a12 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -19,6 +19,16 @@
 
 static LIST_HEAD(unbound_list_head);
 
+/* Never take a detector lock under jack_pm_mutex. */
+static void snd_soc_card_wake_detectors(struct snd_soc_card *card)
+{
+	struct snd_soc_jack_detector *detector;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_for_each_entry(detector, &card->jack_detectors, list)
+		queue_work(system_freezable_wq, &detector->work);
+}
+
 #define soc_card_ret(dai, ret) _soc_card_ret(dai, __func__, ret)
 static inline int _soc_card_ret(struct snd_soc_card *card,
 				const char *func, int ret)
@@ -125,6 +135,7 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	/* userspace can access us now we are back as we were before */
 	scoped_guard(mutex, &card->jack_pm_mutex)
 		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	snd_soc_card_wake_detectors(card);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1112,6 +1123,7 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 
 	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
 	smp_store_release(&card->bind_complete, true);
+	snd_soc_card_wake_detectors(card);
 
 probe_end:
 	if (ret < 0) {
@@ -1330,6 +1342,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
 	mutex_init(&card->jack_pm_mutex);
+	INIT_LIST_HEAD(&card->jack_detectors);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 78910c634300919c2a8ac187b04182245802bb8d..b0db695dd2e7ed6fbd7312892e45b2d0e76b4267 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -9,6 +9,7 @@
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <linux/gpio/consumer.h>
+#include <linux/input-event-codes.h>
 #include <linux/interrupt.h>
 #include <linux/workqueue.h>
 #include <linux/delay.h>
@@ -16,6 +17,130 @@
 #include <linux/suspend.h>
 #include <trace/events/asoc.h>
 
+static void detector_work(struct work_struct *work)
+{
+	struct snd_soc_jack_detector *detector;
+
+	detector = container_of(work, struct snd_soc_jack_detector, work);
+	detector->ready(detector);
+}
+
+static int detector_register(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+	struct snd_soc_card *card = detector->card;
+
+	guard(mutex)(&card->jack_pm_mutex);
+	list_add_tail(&detector->list, &card->jack_detectors);
+	if (snd_soc_card_is_bound(card))
+		queue_work(system_freezable_wq, &detector->work);
+	return 0;
+}
+
+static int detector_disconnect(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	scoped_guard(mutex, &detector->card->jack_pm_mutex)
+		list_del_init(&detector->list);
+
+	cancel_work_sync(&detector->work);
+	return detector->stop(detector);
+}
+
+static int detector_free(struct snd_device *dev)
+{
+	struct snd_soc_jack_detector *detector = dev->device_data;
+
+	/* A failed late add never transferred ownership to the card. */
+	if (!detector->card)
+		return 0;
+
+	/* Registration may have failed before disconnect was possible. */
+	detector->card = NULL;
+	return dev->state == SNDRV_DEV_BUILD ? detector->stop(detector) : 0;
+}
+
+static const struct snd_device_ops detector_ops = {
+	.dev_register = detector_register,
+	.dev_disconnect = detector_disconnect,
+	.dev_free = detector_free,
+};
+
+/**
+ * snd_soc_jack_add_detector - Track a jack detector across bind and resume
+ * @jack: Jack to configure
+ * @detector: Zero-initialized storage with ready and stop callbacks
+ * @keys: Nonzero input key codes in descending ALSA button bit order
+ * @count: Number of key codes
+ *
+ * Serialize attachment and removal with card setup and teardown. A detector
+ * can be reused for another jack on the same card. Its ready callback runs
+ * asynchronously and must recheck card power before reporting. Stop runs
+ * synchronously before jack disconnect or on failed card setup.
+ *
+ * Context: Sleepable context. Serialize with detector removal and card
+ * teardown. Registration can take the card's jack_pm_mutex, so take any
+ * detector lock outside it. Do not register from a jack notifier.
+ *
+ * Return: Zero on success or a negative error code.
+ */
+int snd_soc_jack_add_detector(struct snd_soc_jack *jack,
+			      struct snd_soc_jack_detector *detector,
+			      const unsigned int *keys, size_t count)
+{
+	struct snd_card *card = jack->card->snd_card;
+	size_t i;
+	int ret;
+
+	if (count > SND_JACK_BUTTONS || (count && !keys) || !detector->ready || !detector->stop)
+		return -EINVAL;
+	if (detector->card && detector->card != jack->card)
+		return -EINVAL;
+
+	/* Validate the whole map before registering or changing any keys. */
+	for (i = 0; i < count; i++)
+		if (!keys[i] || keys[i] > KEY_MAX)
+			return -EINVAL;
+
+	if (!detector->card) {
+		ret = snd_device_new(card, SNDRV_DEV_JACK_DETECT, detector, &detector_ops);
+		if (ret)
+			return ret;
+		detector->card = jack->card;
+		INIT_WORK(&detector->work, detector_work);
+		if (card->registered) {
+			ret = snd_device_register(card, detector);
+			if (ret) {
+				/* Do not call stop under the caller's detector lock. */
+				detector->card = NULL;
+				snd_device_free(card, detector);
+				return ret;
+			}
+		}
+	}
+
+	/* A late attachment must keep the registered input capabilities. */
+	if (jack->jack && !snd_jack_is_registered(jack->jack))
+		for (i = 0; i < count; i++)
+			snd_jack_set_key(jack->jack, SND_JACK_BTN_0 >> i, keys[i]);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_add_detector);
+
+/**
+ * snd_soc_jack_remove_detector - Disconnect and release a jack detector
+ * @detector: Detector passed to snd_soc_jack_add_detector()
+ *
+ * Call during component removal without holding locks needed by callbacks.
+ */
+void snd_soc_jack_remove_detector(struct snd_soc_jack_detector *detector)
+{
+	if (detector->card)
+		snd_device_free(detector->card->snd_card, detector);
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_remove_detector);
+
 /**
  * snd_soc_jack_report - Report the current status for a jack
  *
