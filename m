Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234040;
	b=qcjG/8a8scM/jl68ibBSfg72oV+fx2YjdxWyWVeN+LsGWuXBzP05/rmo8mHySj7Mo9hE
	 nTFJqQoMoMHk4JP8us2gM0z1gbgE/rtThJaua6W+0wZYaWgJe3gskx40i8W0px/EXCc7a
	 M21PdzOFZejXDRwjJU3t5VoNpVx0YBA35rxStsP4dTEhMzxSPDH2rG/56aCYw080R5HWG
	 PouOy0Hfn2Pz1r47Yxr8B4q9zF8Pri8cwYtaLdQxEDbTIiZSKe4pucy8dzub36RMeP3pW
	 nl0Ubz4TZepvRS6ZeM61GWCtrsItCmvKehbpfE3vAHv5uVArqDCBDgswwV7GLpGSviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=KofkqydMbGwUlIO9QzPn670uGow7+HvlpR7erP2dhk7qQATxYhJOato96OXnbOtlchZ9
	 i1tynUV+qapgdsm6f2ixJwAQN/Iw/nkv9iQ6dIv4M/YftNQBbr6igp9uQfs901OJij0g4
	 UafMlRy2Vd2me28gWPC4l9KV7R/ywssUzCw7/K9WkAkqnDTLVWq0TOhh/yj68gqwiqdFi
	 ++OJpcm88y8rOf0qmInU7lfDc+vL+VlyaCcsQN3M1opR4peIY/HxSJIgQYO3WNy+I3Di5
	 n7Xf6APqycmwLwa/OTrITuuWLXi2vrIiWs10rFxs7rkI4tohE7I6pXdJW8euHu6HMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojOp8Z6v;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B9606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 21:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojOp8Z6v
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so33766365e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 13:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234038; x=1798838838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=ojOp8Z6vwiUmPbatl+qMaoZBZ13kPH3E48jIEXkTjs5bSZiMQt1EjDGyhJjZGGTSyc
         b/8qy/HuSDI26UeZ4eNwtlLAz9rqAJtwPFupSWw9yk7wyO9tKrYnKasHEdkI0qIQrrcI
         LBt7MiNNMLgqm62LXUJo/kyt6Ttat4AQpuV7l3rX92CpGW9q2x/nFJnA5dp4f5GS1/D3
         LC+fyv3g/E4kOH9mQDs4Gzraac7jeqNpUbJjjEPJPckI//ItXY0EDGpl78f8YuYiF/eh
         rlTH5uIrMlSYMkXbwBmxmfNgyGL2hLYaZxEctr9+HKi2Tu1DOzrrafwQHk3SAADmLDGY
         5giQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234038; x=1798838838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=zsugeflOXJ/M2s0V++CFyzA5wq0F9CGjJyOwr8v5w8hucBF8YlrlLGA2W9euQRD7hK
         b1W1ka8UrY+slMdgeLBZ/4MXBJFyFgpJd6md8r5/ab6lep8fKkG07aCvRO0tOnCK07gE
         Z30AHxjHCmkzPYlNSD61ee000lrocCVnp9A7jcKt32xaxQBHtANIiXSmkz+KC+GgEfNK
         RdLLgKMsXiXJmNn2F+UUeDJIiYReNMkdDXcryp7rVvVqgO7tTw3sGVaUWdOUKI1/KbDI
         f0uOEQx8Se0xINokBqv1J7u6j+YxctRHVv0yVRn2W5uSUCyYH3wzuP2QBZUuBLJlO5b/
         BO1A==
X-Forwarded-Encrypted: i=1; AL+hErGryO7XWrsaW05wxqSKasqJaAK62s7g81ksywqcqu4iU/IUES1cMtgLczoIt6F2GhFwQGySoQu8CN5ZKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH08ZCK19LdiRE9AYBoq9hn88zqm97jCJvaXvkpAY0ABw1oY3h0
	3o9IWsZuUiyLnjeEqUC63S+Wcy32rf/9A+eAXfdd0rymZIi0SVmTlBUB
X-Gm-Gg: AZFdTZc3ZNLZyP3/ISB+H8+0eXNTRRnUnCSeXw3YjmzZb/4JFVN6BFLHaEztNMmBual
	6LxSB2uHwr8/4OkgnUemPLUbOhf69qU4dCZcLWHGIQvuBEqsIv7ZCP+cvY8D21/l/XSMbFovT6K
	2zwfE6XePItKJwn9RkxJC3tzcv3P5yH+0DtRiLyHe/MNOlAVW53F3N05ImIzn8rtdAk3nGgEnJb
	1a+1GXgkur24o0Es5wNteMucClV1OCUsQHlvRgl7IHp33epg79kgknMknCS4pLvc3iKVq3zcPme
	XFFB2pcxoegyX37e12eJ5pxiiR87M7LA35up4cgA3Y6yk+MZ3P2nhTFQTjKqZVOiVkilgCRReG9
	d9qhR3VbgHBHRFGX90+1oLJtx/y1JFAxuwEj+VMQVavqiPwKsHF0627oa3LiTn/99i3wiGfjW7x
	PXclYw9bUtmKo8q7WjGxWlpG3OSi8e8Ui9BGL3FTXVtSKZrJJ1C3NRD2Kb4vSuZRKtN3MF/0vg3
	1s0QPg27NYDpp7sNKwNXCmnYSZCHQxqLIvO5u2jv9wq8crRfEzNlpkGnexRkvRacwBMgaI8/NlN
	DgRlHQ0CUc2YkJTAO23rc5kJhk0LlyrVmt9SsrC+NJilL8fts/IibHpAb2iPR4sJVCdMErEu4G5
	kYkfDS6x9J0IvpoQ0PaDrpaXlvwFtJpFIPpA=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr203805305e9.11.1798234038404;
        Fri, 25 Dec 2026 13:27:18 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm511895535e9.14.2026.12.25.13.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:27:18 -0800 (PST)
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
Subject: [PATCH v11 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 22:26:57 +0100
Message-ID: <20261225212705.67862-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
References: <20261225212705.67862-1-mauriziocasciano7@gmail.com>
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
