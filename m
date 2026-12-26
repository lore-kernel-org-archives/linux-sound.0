Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298439;
	b=h8XDOT0EJOKNZdljS2W1oEGV95P3cYu9cRtvQbXMx4AzP+2d8p7/ixxRHG+Z/Dse/aUL
	 QV2xzEhu8j9IhIAiHfi8saJBV9P3WrAakrwMKMFhQR9Wop/LNF9pbsK9st4XUoaLTVe6D
	 6FKyCXZjA9zoEy7GKuqiiIK2JvzjjtI8Ujv4wPkUeO0zO3ClfgQO1aisjC5pSwCHUD7x6
	 vFMGvlu8f4Zi51RJGUxNTd2ljnid90KIHzUAPsovwACK8vvuZft3Tdk5a0d4Pn3OlOnCp
	 m1iaj5+skSqdJnLV+pu17O6foNm5Y72zdC/AMNI+7j8zsxF80Qo95LgNYb82mXOxXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
	b=1jwEFqKodkMJ0+rCt4i9mer8VJfNTL2c1LZCzB2W6BPbZhLzoNeA40IbdGZ6akTjxbN5
	 nUES2GnggNLekPl4PagKdKfXy1IX96v2krsDxPsTDsEBDr+J5lPWvaotTndVMg1/Yi286
	 Wg2wTJLye8+418DIr8JTPTHWzGQMW4pAIvhBnemFsqT+RDK+bPMaDxJyXnjF/p+Nc9hAB
	 Oz/DyheajCTJJxYHIPFkudRE6WcW99emYWVLooa4S1pqiEuRRv584YShlDRdNvyguJ5u6
	 h7+0h5e0PiM+jkZHEqgyS/FjNotoPeGvYASxkZcAnmXedPmBa3ThSkdbNkgS31Fcuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0BpMzzb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD1A606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 15:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0BpMzzb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so29751535e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298437; x=1798903237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=n0BpMzzbGRi7X5Ky0OVR77GCMRTuEnooZV+jLh40NGzB+uGYZA4LNyAQrDgPvL/MZc
         jQyhm819F5IY3GKKwyIlrC0AOm+VDoEnIBaakWhyUBemNAbi+8f9AObo2kmDUSVbamnT
         V5Pc715rSueeGPmiewh39BQbGb0+oByaT9GJ2/QSpBG/BUjHerBjoW6N9PGHqR++AgvS
         b500YIn3je3bBZJtIoFAekrgdL/bNzQHmrurmefSw4o4agIG6ZYeYJq8V9GkiU8b8S4P
         nJWBkEWew5UmWc9vNtC0e3Yi6D87NWRhA6/iw1Uy7JIJkIosJh5l08aH/CXaGImrPDuw
         oY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298437; x=1798903237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=FDI0JHO/MtCkImOYKoGE0wCVE24Quvz0+dO8rb1qq6Yn8J5vxrPFNL5dcDzNOtJBve
         1hdC5EGOpCKouuzc+VYMRlw4PuTBmmjKeNsf/lnoNng5owowGb7fW62XNpq7nueptOCB
         aJ8oVqCpuSrSiCIl10qA2cMFkrTW4HvtSCVJO4Om9+HTt63cj62H/ib9eDR33K0Xf2Kk
         gvhI72tQtqx/44GiDRKJxjUWjVXIr2cYwMyIsFgiKIapcp1XK3Dz2uBPNzYzDMG8jDp1
         Q7ipIBL+lL7BNZ4O4cbW4TxpXTy4tPHCaxEAoLdzqhfzJ9cU2eoWZIe+tAaSOliIkw0p
         aMPA==
X-Forwarded-Encrypted: i=1; AL+hErEWfJl8KhtER3mUwjzXc+4E+pWGV4H4Z8RzhgpJzHYY0q4KjW+hUTasaWXHUt+1QVLU+6gGuxNIM8kZ5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRLdRZ5gpbphbjoec3gNYqhIEB/RE1FqS1ILm6N/cvjSGq3rS
	VLWROUUw14kkuJHR9LNfAjceSOnTDFxIOKahxmwcexpczGvNpxlJmKtw
X-Gm-Gg: AZFdTZeIFnsqm9RAokP1OIxmQ+Z7lfJhhPhTgtuotosbLKd1viQ2W5W6LDhPNWJ5FjV
	MHXC4UsRf+YByhOeTfdKIwu6Z4phCx39hA8OtLtTqU5q0Cdm36Flc71O23GUEqJIneBbclQ+gsA
	r7ZQ4xSj+qWE5P0HMFodXyNh24LiUf9lv8lXCAgaiVuNrUgbXk1Jl0Rzh8j+XOxN8qdZhZQa7Ij
	3oD3h1uYAaD6rmYC3+9dsNC52CWgDqTLM/NtKw/2F8MFOonuyxqIbw9qpYvj39YmaDEe7/YfCq7
	ArZvcA0Tlasuox7h3rVsmEe6ZzqG5+Arc2HuIAQlEW5kDJnT2XMS5mmxwOz1onddwuUQDypVMXG
	QRqRqYNGQRRUuxpU6BuReCP60KqTBut0lWScheWK6iWwzzwDzeXx2BzVdKLhNhj/Oh2q000TInS
	soUrID0N4oEAPkktoncLVqKrNXIFxU2dweCNB8su4UguqGDy3NfwLtAqyYWgqEmo9BXfu+MebO1
	Tkq36UiLPX9L62db5Ecs6iFGahCTnOuHNSAUE27wCHt7SvqZd2TkIHK3yPADqes9ZvDMwB+cUB8
	azI45WivcZIDENAHCAG5bgQzxkwXB7Bk6jIq3lbQgw3gDfywQGoEf9b8bpwaOhM/xSOm56RJPyN
	I1ZkKgo9LiG6l3VLwfuEEqKUxvUEXBRKT8w==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr241791215e9.1.1798298437202;
        Sat, 26 Dec 2026 07:20:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm583017355e9.7.2026.12.26.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:20:36 -0800 (PST)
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
Subject: [PATCH v16 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 16:20:18 +0100
Message-ID: <20261226152027.1039334-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
References: <20261226152027.1039334-1-mauriziocasciano7@gmail.com>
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
index ec79e51b6641db4feedbe17c2de1b299b52dce6d..4fb7f264ae68d096fd4c8f09c191bf990e6548ad 100644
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
