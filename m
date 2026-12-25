Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166817;
	b=mem8y+TfzN/m53T09w9F4utlSBq+gECPOQK9/3cFXkqdBFEOdQ4BPkXFtadg+fXRVKwH
	 LJitmScDp6e4G9LZAnW8wBVeNeAVdFoti4n/wUp9sosSsumIzrwIfNzxYEV5skXYAhhXf
	 V4WnfEud38cC1K7z090mach/WnAqGtlFL1UBOvoiupjbIGlqb09mBrFGtMdGnDqjsYsim
	 v1B5pjMRBoCgiqZFDMcRqdqTtuam4+0O4xnw69eYrXLXLNQEW1VvybKFPlUlZqcSSrQCo
	 tULs9lCKOj2OXiRGYo3iyAo9pUm8V1mAkcMQdPVdAPu784hWSDxIOKgFyp0sdl3txgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=POp0KBZFrhqvSDokprk1gH4px+HIiolh1aTaGVL3hrB2J6W5dP9aZunhmIaAOAOq462/
	 Ufvx4LLEbdnRS6hH49As7ZkHm/THavEi6aw+ZqmjteapanS+6UC1IriKU0mxWkiEhf6n+
	 FJSIHHWZXmvnzSviQQOpwK6/sEBQyv55PfBCEsyISG29VlisMP/QUADWuldIiZvnxsEGT
	 ujwuMIctbkug2uPcPwJg72UR8pQYovDv3uKi2a2yXlWJo9pheXihO8YU0oJP1tloVbgYy
	 jwV2b9sIspuO9YBiLP8cGk01D5Wb3nLqEWTup7bbdjsOY1AL9oIIfVgUqq7/Z7lMeAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPmOMMFe;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06F6606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPmOMMFe
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1507310a7so571740f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166815; x=1798771615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=aPmOMMFe4UQp2lMhYc9mHf8ejED+KLUnh0vhSbFns0YSpR7t+oPdebY+pgNiBPNhJO
         5yj1nrj3BIOt99416kjkgKpZFO6QDbQLJVPvo5WbfBQRPzVfOIVhq3Saqn6tnwlA738T
         XcXJIgGEpVThHMK/woAtEwViTtVB3HNe0ZLk6/sdkt19ahUQ1erVtGV36XLZ1QHJm2GS
         zwKzjnbZmjgklD3zc8G0/bvl/CCublGTr2celt09G36dxx7R0M9zXwVxaLQjZe1RCS8m
         1mnYPhGczWIKfjgHACE/+hZPamY7YT3ELYBdceZvamw/9VB3AdHA75ud935Dlgjlj2YT
         8/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166815; x=1798771615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=1X5oQ+PX9C2AUcq025lmzfwNUVoFpJYjumt07KScdrszIGK0/hWN//O9397ifcXDNq
         px7oe6dhGpK0gNEGzp5zJp4eNtBt1IZS5+Z8LHzMIMt70Tci5V2CjtpHGL1gGDCNaThB
         hFnWAFOVClkZWD5mVdzPw7bK1h3o9zT8pwCMYH0z+aExK/T/6xfbLp4/heeyB9/RHfkh
         a/LLNNZVylAPVxeRiK63RHNuyrgr6N3IUR32AgD9iyvlIeaLYsfW50jCldZzcyTHliqd
         qrvoJ3sYIxEzePmA05oCgJzu/ZpDlZR4zAPnI/z6hAc8QDrhY+fkeSaIhUC+e9G+Wk/m
         T/OQ==
X-Forwarded-Encrypted: i=1; AL+hErG3vEVygO+GL5tbmiWI9ERv+bv4ixWfOkZlHoerGJJVeAxX7iThsA99iUtJ0mzXy3JjYQjAv5yBF3E+WQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9UHokzkPM7CjAeK3P/YXGpTg4OTtYkhigGrbuoMtvmxClP7ha
	HIKOxZSi6nkR1AZlZY+8+Pvtgb2p8HRjKr67vna0iYr+YhTx0QNHInBh
X-Gm-Gg: AZFdTZeD5bTnDSWZ0laI7itpalCX02hptE0242aCiAO/a8N07aP179tUTStqY/YZ8fu
	8y3/X4/dbzdPWYnzcYcncwJyfuZS3WTi7QTGJ0X/402SMzgH5pBxSd+TMMpMTS52qIu3SAyxAbD
	R4RP7XwHBMi0SWqQNJan0MxNDYRi/wHujtVFQ9cmCg4PgcvegutGuDHwZoNQKwBM6SV8FTEoP2t
	AGYySt3Ta/zWV9ZM3gwyW8peDnLUONTIABQTakzImG6Sq4c0fM1bl3gZ2AbjP8PznDZZvqiS6ZT
	etZHlqgXB98ySNcGil2Q+oPVlQZt+asrgW3J8WP6h+oi7/PTdtZqbig/BqNcV0+UxtgWIGIcNRw
	m6aZL6WGMRhvneSCrAxLurf5IiiB+tCtSuuwrBk8e8ZDXTVy+VPDDKbTUGIUkbOhxwd3xcvT0+C
	7kQ5fz9QuqKlQk6Pev0naCkb33b1qTDLsew4DPn0/6ZlnLQad+yCErOA7R16IWqPboSotNNggVg
	5BfCmIagqZ3toaWNzqgTu/eYVgEN3kahIWrOg6IbOu3wyCLMT8JcroBtXAzztIZkeq4NTWmk9eL
	qwviEbPGLviMzYhXnPZkIjyHD8FloSo48CpS0lxSN8LBNqyEE2VfMxzu+iE0yHiriovcf4LOKkE
	m+e7L4pYtyFn/0j/SI8S0hZbWPHUp5cnGVRE=
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id ffacd0b85a97d-4effe8b9780mr19290534f8f.5.1798166814906;
        Thu, 24 Dec 2026 18:46:54 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:46:53 -0800 (PST)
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
Subject: [PATCH v8 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 03:46:33 +0100
Message-ID: <20261225024641.786815-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
