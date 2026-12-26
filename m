Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313580;
	b=EMpRSI91ydP6uUYWmqXLgDjDnLVZh3FNub/+MQ3IUctAX0MqOdNjDdHnp8w3Lsx7qiqt
	 KuWhDCDnBtrQdBbQfJVKC9HrPG2Vik9osPsqWX+X9stuwv3OTxvr0cIuhGuVFZXYt5Wr4
	 UdTXDcDvV/UQ5KWvFAV0H1LDMvF9PsWRoOnBO7PKd/K45VHU/eNDPTWzRtRYI4xROMzWu
	 T7cbU+chy5wZlVL29D2Aj9AF/397MsZuw1WTu55nakM5x2znApYcoPtkbkqo9jIqjYGSq
	 45Z0WRbO3kZ6edp6deeSk8oC9VEwIid441efT01IWnCH4cNz+71JzZyepd56R/z6jUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
	b=fSy9WtrFQmTSEGXblU3Fyc1UQU4chu8JuoqW8jJSPszSzfcRVZ7fPdj4j7Ifl2Pv7FXL
	 ymiZ0EXaUQxT+XDacdTtGIUFN7cxwnYCB2uZW9C5iaQaK5sTjZd3xvze8Xdl7sOrU0seu
	 MTDqTwF+qqU6/3tP3eD1AF80Q/B5JeAPbiOSjILB5PmFES0947KAfy2EzHAYsuM4POGPq
	 vKpmO9yvYKABp9d+BBq1rIvpAwXRN5BcBII80GaY9F9rIOkbv2Nw8qalFXz9xFABh9Go/
	 iJU2YvIkv+WqAZVgGw5G3DGl4NprbB1nlbP38XvlHwxtEzhVMLCkGMbUsPumTIWRcDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyMN84Uv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057C8606A322
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyMN84Uv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2582423f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313578; x=1798918378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=RyMN84UvUYx1G4JC6tHR3P0rfe0qddUZOripcdCbO8OEd+O+L4x0y4by7pspEgrF9X
         BYNnuVh8mlWcI+dI/7KXf8+Vv+o5tbffFFkzGSz3mue044zaho4/iAhD2i3ggurpO8L5
         lYUaf6hvB5BiF0znrQnABnnGTwjqL4ZqJm8sNplU54igPFPiDLnQ2+1E9l9/CPZFoldY
         iHdkdAvh3I5QcyPAt9RXKYIPD2YvaFxkMfKOy6TTLA20we5SrDW4k7el15DlezCF4y5O
         Hjf16s9fydhIQ8CqZZpw+HKdpssG6Pf1TokNhod5Cxmah2BTT5bkum9EgVD+ABFxsQeU
         wIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313578; x=1798918378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=u8naxqOEil0zlL3NQMRvGj9/NjFXn7meo9l35k+UlVFxGyrFdkMBmM/qOnVNUplDoe
         TeQK4h9o5xacAfeUgqY5SJ4t8IH5bJDRLgkLVe/b2AJ+owYdlrOT0B3aHTes2HBBhHh6
         uxN8VayI8rrEmqF5LMhIFx5kmpXOkPVmEeER1bzoRAL8oPhMCCo13G0+ZNOnvsGQYDWG
         l6EPATdPHYjE6iJbdYxIbhuVPML7uy3OqpxCtY8UceZXRZmLZJ/Egv2awAPswSWg4tiE
         zxtC4P+8qKAAVYhYWIUMI3V3I4SJJ0DklrYBv7C2E9FlwEJrDc1bpGtWUoqTiQQHS5qa
         igqA==
X-Forwarded-Encrypted: i=1; AL+hErH/oUyQKh5PzkLaZolJbU/fsNkEybhySkmtr3551jyPgy7vc3AOlooL77DVidbDz7meJ8NpyIRfdtsGoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Z9KXqC+2soU5Vl/FJCiboh1nnopahqIqM3EQi26fM9pjUy6Z
	PgI8G1cpgf+Gsub6WGL0CL/f5snidOa5DCNqgD9po/fv/G4DydPTZhQE
X-Gm-Gg: AZFdTZcBTmBZ+QIUihhe39wvvV5zR+l41DOW1rVHoWKCL750M5lujRuKXn8FmDbXM3B
	9vD7R7VGJ6tTuNHre+tI+hQvGU2JALdAYwkn2JOxvHVLUFd/C/gwv3xZrxaZG5FrBLwYtjq0djJ
	LtUFMEhXoPdwND0vKYBCYYVao6VVWGCq065qUIVg2zGyOWlkyCkWPZ4VlpzvI59Zs9ei4QMnJES
	LpedVfFRdq5mubE515N/bkJ3XRFlG6Aofvrd+Mo7JRPdgKGM2kEi9XADP8DNLnMEf7p6zFDrnZe
	DXofk4YkFwB8VUHNxJzpYlg7ZVo7+CLgYfATvI7Ob/QtXmrLErHUTkiRL4MiU4kj+7W2VW4S4NR
	7PGtZxC8TjWyprv2iwyGq80U1yP22PiXwUI87m9K4xpTOYpBlA/JBaC5YOwvxG7cfVSxWHAcWV2
	mShR7Ef5a2kHEjLWITEwlhTuM01V+jwsdb5LDo3iNUnUHGyqIh1nlflPqUB+1IIeg+lKcrvr+Ni
	XPG0cOoLJySD6k45SJOjhkVKQa1WHp7/8bPHQAYyqYXOPjCMVF8HSdoccVJsRgGpgXJj3vTzLWS
	GJpfVuPiXSHUP18bmoEua7E6CeRbc80xiQBXKRf5SWxEEWzkLrqoRS5l3O5AIiAVNQFJZkUMv7v
	G/Idhe6Q4+pFI8UvHqJAMqGyszOI+T8MgwhM=
X-Received: by 2002:adf:ffcf:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4f00e1d5c89mr18994174f8f.52.1798313578351;
        Sat, 26 Dec 2026 11:32:58 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:32:57 -0800 (PST)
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
Subject: [PATCH v18 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 20:31:15 +0100
Message-ID: <20261226193124.1454905-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

Serialize entry into D2 as well. A restore callback can run from
D0 without a preceding freeze callback to block jack reports.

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
 sound/soc/soc-card.c     |  7 ++++--
 sound/soc/soc-core.c     | 14 ++++++++++-
 sound/soc/soc-jack.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a220c81fe8f31f6730ffc314a6e78..afcf464278615d3319ba91f34de805dc8d8b48b5 100644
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
index c4ea38e4727f63f6aaacec31363208615c2d3599..a45f34a41cdf948df9cd7e5985aa4145763941c1 100644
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
index ec79e51b6641db4feedbe17c2de1b299b52dce6d..1f4b7a6d114b5e2b151b0b0f9c2805fa8c32628d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -99,7 +99,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	dev_dbg(card->dev, "ASoC: starting resume work\n");
 
 	/* Bring us up into D2 so that DAPM starts enabling things */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D2);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D2);
 
 	snd_soc_card_resume_pre(card);
 
@@ -122,7 +123,8 @@ static void snd_soc_card_resume_deferred(struct work_struct *work)
 	snd_soc_dapm_sync(snd_soc_card_to_dapm(card));
 
 	/* userspace can access us now we are back as we were before */
-	snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
+	scoped_guard(mutex, &card->jack_pm_mutex)
+		snd_power_change_state(card->snd_card, SNDRV_CTL_POWER_D0);
 }
 
 static void snd_soc_card_resume_init(struct snd_soc_card *card)
@@ -1327,6 +1329,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
 	mutex_init(&card->pcm_mutex);
+	mutex_init(&card->jack_pm_mutex);
 
 	guard(mutex)(&client_mutex);
 
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac1695e21b709fd0f69bd883ec12a..51c70a741ded902a0258e1152a79370a2ea3695e 100644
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
index 05985ccec571af71328a66e5f71652ffd26ca909..78910c634300919c2a8ac187b04182245802bb8d 100644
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
