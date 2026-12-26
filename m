Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244038;
	b=iPnVirQI4wrd9D1QQweRdZD1ggsUMjoyWk990e7rreHAApnkwKU2VntQcDv78rC12k7k
	 CcvT0436AmH1yKtt7CaOS9bhUUujre1a3CSaOVt8IAmJuqnf3kpNPFxoYTudSfUgSYigb
	 fWlHy15iTX2u82mL/WWxcMvqp8fPrhyLoUz6Pu+Aqur3sQPlH0dwx7Ey2s+2t0IOntgkN
	 xvsW22APwyreSmBYFaFq5n7cL0ToF0nb2dWCXuIS9V13+uY6p31xVnYSsDbRhXyC4sngZ
	 YnOiYOnGwGnZ7V0fN5+Y4c8m4LFpojQZGtyXAm0uDsKsK2Bloru9WALGCN1GU2FgvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=x2v768OY5szpA60h6pk6FgJ0g6iZyMpoxvLXBYliIx4Qgxt/WtJ1gmTM8qtzSkx0sX8H
	 5mqcRHXCzT3xaYrrmTSsoCvt4WtrqGkpnp2lVKs+gbzI/Gfk2G9Op7X38l2GCh0y9ujIi
	 Or4PG5I6R9Ubs2DdqrB26fU6dqPYRqRwTg4JpPY/49K6J7941N4D6D3EVTWsNtt4dhGNY
	 65toEwDNv3afaayjLXMkmXrvDA0M+fthI20+hJQp7MbU/Oosw03pB0hpNrNrzS+U9bcc5
	 sHqHMYg6kkmbav7V8CVEz40SGGshOXUyVfCZiTYiwGds2ViVnbPe0j3KA5I2Wj+EZlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF16jChM;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45380606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45380606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF16jChM
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2111982f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244037; x=1798848837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=jF16jChMtcCiy2UL67ERkspL1enWphS9ZQUZFSA4dQ42dW3l4N9GjHUDd3nAxOSQFT
         pejFx8dBOkob/mVjqFob062GemTqYaN9uxQWEzO57yM1olmDX5Ku6a1lFY9TNv/yHs6G
         51slMlyZwQOxoSMUz9xtKiZ+VgWk5HkEdBOjg/+3HW7ZC7o/WasTAgLQHBFLl73A3Zz3
         8+5eMzf2uvP4llSpO0X+uEEsQEWLlbvQtDSYcy5TBw7pCyR0rBfC5jOGQtDv5vVBrH3d
         ir2bPczKmbaRqgJf7cqRdQU+YrpcHGnkYyZioRsww/xS0yYRTqolc3EXZN362JOQ/dRH
         NiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244037; x=1798848837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=H5+dp8Uet8fvSEysBc5WDl0sM4EshCpIKPwj8XlNPy2JyOZQusBafoYIgA6yiOeq3V
         KMEffpMiAOo47W1aK8I8YjZ/xRG1Ng0HXMQoW/vhWUj99lwxFzfLOP8K0hX7e2LAIrpP
         NXc5YQ6FqYnus8ckB8aw+ExR2gf0MG0aWznQUlZudPKyvj24gMNpl+eLELXCuym5GBi0
         7njsXTCsoKJ1Rkyb7Beeg4R2/SBt0SOkC8fkti8ZMIQh42E3UUej+Pp3l/Lzc3ZbNyum
         4vywzqA7dcR71bgliAleDTRNwK0hL0+cLB53cQffW4K+3SISKF6XxHvVkwVYJrF3Tmva
         NrPQ==
X-Forwarded-Encrypted: i=1; AL+hErGvqEvMz7tvDgAywoBgPTTUfloJRqfOGJ6HI1vut8BGnIHMY5dUx7o3TWZUax9RrzoKB15fXw4UTfV40Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPvMJLziwECdF8SrEf2vONZ5u4gci6qMyXq/Yo9XTk72Qr1eHY
	uVUoNQ5HPx/Kx9+cQvjRnuX4WFXOUS9uwwpMEMSZ6dUge4V1QjWanCV6
X-Gm-Gg: AZFdTZdVujn6rYqrePQlZfBz5RzH7X1CRjmY324litlKqWzIx1O/4JoIEBrODE2b3Qo
	YnLFDK0ldRHIYzz4Ydi0FlRfhb5U578hfO6Uf8uJaRxizcKHF8yZ2G4x4lpf/IUUzR4Xz/1eoj/
	ZWmjuN0jxeNtMdrolOGxbWmC4x2JKqO05UoiKSd7VevgdUAloYCdB+bB9xKz0qXtgez8FoLXotu
	EsQOSeBA6a9u1PMcPczWqPBieF//bWH0LNzFK2QTmfUDjygi1+Psqami4vYHXP4WR4ln/s4ol1o
	tWMRPMXhPSzud4cUD3m/CIFWNy+GXkCYB6BBzIWev1CmxAaCahBtCk/W7fc5ZjOeDkfnEL8nUH1
	7uXcGz4cpcs7R6j3SSmnvAJg5Lh/H6EHKKGRRkPnAe/+JIlApkf8LlgpOqBD7Q1+lYqq6WU7hy3
	3XFzvA/SJ3HTuTk2N2ayFFgiLzkwqgJsoJzXN8uFTJqvkbgzVwXmmLth9TngNZSFI2+D+RtkBeS
	IPj52AvNNJMyTZLpmMYdki4CpRiH1zIcIN+3V/DnLgfET2RnYpqeoUSVUgIW9+4GMID/L61O61o
	/hssH7bX5NOsUGxIAaY65VzljTP6+fSbXn2zZ98kNnk4edtENLfJqjgg0QJVjm4eQ0Mj7Q+3GdN
	z29ps5Ql9R6ez+h3cxCGOSPbkPp0dX/tbfEc=
X-Received: by 2002:a05:6000:2c05:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4effe7bd083mr22253706f8f.38.1798244036517;
        Fri, 25 Dec 2026 16:13:56 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:13:55 -0800 (PST)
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
Subject: [PATCH v13 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 01:13:33 +0100
Message-ID: <20261226001341.211005-3-mauriziocasciano7@gmail.com>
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

Hibernation can go from thaw to poweroff without another
snd_soc_suspend(). Flush deferred resume and leave D0 under the
same lock before shutting down DAPM. Waiting for D0 instead could
block indefinitely if the card is already suspended.

Sashiko identified the suspend ordering issue. OpenAI Codex assisted
with implementation and testing.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-jack.h |  2 ++
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     |  4 +++-
 sound/soc/soc-core.c     | 14 ++++++++++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 72 insertions(+), 2 deletions(-)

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
index 3f1330e9749ac..51c70a741ded9 100644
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
@@ -1091,6 +1092,17 @@ int snd_soc_poweroff(struct device *dev)
 	if (!snd_soc_card_is_instantiated(card))
 		return 0;
 
+#ifdef CONFIG_PM_SLEEP
+	/*
+	 * Hibernation can call poweroff directly after thaw. Finish the
+	 * deferred resume before blocking jack reports through shutdown.
+	 * The card may already be suspended, so do not wait for D0.
+	 */
+	flush_work(&card->deferred_resume_work);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D3hot);
+#endif
+
 	/*
 	 * Flush out pmdown_time work - we actually do want to run it
 	 * now, we're shutting down so no imminent restart.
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
