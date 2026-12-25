Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223862;
	b=IQW6dJt184WgBVfbSSL7KXW7bSxLmuyc54Ep5joT3Qt90qNc+mX7vI9W0GVuPU1U+3vD
	 VMTQ2Roy07YxMktXpxiBe3wZZXdHQZmTJ327sK+xH+fVAWWVWkFzV1Ei08LrXS4prXDn6
	 IkIvdgJt8EXv93Imx4fQsVDs4BtndT1Xhm8YoJvQqU8xtmfPcs+Z89pbn3BV5uDIv/K+U
	 LouP0RCuMGwAU4jkakts5gySWoyMK5vCVuGKJ1uPo0aMNyMstKBo+scP7s7q+5lLtpY9Z
	 MpZkKOgctxoBbj5BnMGnZNS/eYkc04nQYju7Fhx4WjzU9gXGt9goqFo0tvLvkvpUP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
	b=yejIMfA/P+cMnWeL0wAjjGscKUZTd3tTZeT7cE/pVj1qxgmYNxPMeWJiTRZjEMU9NvUs
	 hwiIX3AGhpd80G1yChQ4KdydgEF6vqd3YK7aGNRAZTou4DS2xHL8f5YYzgahPztscp6gX
	 GH5fszbILMPXNHCwhLEAA1AiilhMD71ERRw6iyD9/7skeeBGjVoQGAL1YcpdOb/VkDraJ
	 DwKA8wcMV1qBC84s11ZGQMP2Ae9d8lyulo40/7yt3OFJ0dDQmPd9bfexWUJSW74Kn9lOD
	 /PSnD4ZYcBoFqR1bX5viLdn3Qlm8zEcGwiwZgMLCfhGznUTQSfzcaImb/DVHu0+izuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZGgBiSa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C96606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZGgBiSa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so33351975e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223861; x=1798828661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=TZGgBiSaTkBD8EXOfQzATDnY9YZXKsHmUFnwfJk3BuZEdasrN04fxn42US+IjuffLB
         1zKHwyKSojuX8tJmrlhytKUMkYpaMl5VQKwgXawSDolbUZ5kq9NMho5dOYcPPv06aMXY
         13U+99KiNtwqFTazGnDx70wSolwpzeTRo5Xm2z7UafVQqAzIOGEbbT1/ZYarY+ZYXzdx
         2QqSbKJfZKSlHLu1GL4iwGxLjbeS7MB2E6VeAhW0PQ81EaE0b5chLeUJXPaXWb5gy+yF
         2o1mfMiQ/qCukgucYDcn9B40kp8d+V/Gqgg+zKfroJDh/84WNbBRm9tE+Dby1kcU0bqG
         4EZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223861; x=1798828661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=exMvC5tV3SHJZjFZYDD0ZEgsZ0e3aYCC+Xex6h4DVe4=;
        b=gVi2BvIn06/r+XaNy9jHKHCKmPnsaManiTbo0J51VyGuEtJi6DYMKQ5v0/KD2hlwHC
         pyuw7nmDEfeKeaKKJw91iyLWTVvDzxvqqgt0+Sr4ec6p6xZQl4vy+kgeE7NDQ1i5lnFU
         QspHd7LKuMP9Xl2A+FlrE3gna1I1p5ldiCpuWBvv5S2kT8I1hkGPRKIlY6w7Hgs7U9+T
         E5qtcRilajR3vo7+bJVaW10m2Z1sfKRyNYOBx5rui1veIxwh1U14Z7pSmVzp7GNLmlrN
         5vNlAmtQi5HfdGRxAl3LwMJ/P7e/1l3ZnJxKhvOME5abtNbGw7WLL1ddSFYWO+8K8X2a
         FYsg==
X-Forwarded-Encrypted: i=1; AL+hErGqHj3wilEnUXWopX5aStfx/lTPx98rbMvL/a4z4kwm8ZhrjGWn8ddCnQI/3fYiRpinxo5y7WcG6oxTNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3SiLmLCRWSPDgZ8Sj4swXdhOy+/bEywaQlgJfZLt0Fks3cn1t
	+iaSCY+d0dpzB0NYgj4r5KCIDP0LKIJ6u4jeE8w7SFWhDR+XOoXJJ63BJmiT1A==
X-Gm-Gg: AZFdTZdmBPjYOZ6fxd4phiIUwA/j2BfrYrmVRrMr3jnTaAUxdU5W09FIUYravTH4maX
	ZTneyVU4brlgBHfs21pi3Pnr24L2pHVO1P40i1Cop6SMEFWuMigY90OzzvL45of7vVJKF7fDON1
	m8ps37IU2KWLSDaXx6zhK80j5xa5wZK6lvYoIVFLuOHqxvE4EFSBgGW9G3qxzMgKsCtcSLTY+yq
	7RMLtIjNvTK4cOQ36nPVjG8lknuJdxnkZZ/If8KCd6tpDyqEhzYqZOD63HmbWHzuloodn3TKX9n
	eJzoG6SFA3iRegCb+ik/v+2CNdqNQZrb2daCRzsDwF3xaLfAw8C1YA/g3dkyvrLrwe/1fvKup/Z
	mNzUvEQQzohohFCSayGlvLm2oJUrQhpMdVb+UgpE4pozq/ZHiA2BNCOuZmVrpA1xKr4S21qbt9T
	LLn1Am0ZYAKoZHXdRJX6p6/wjMO9OVVmorxv52D0Qbi66mllsq5X00VBRdInG76+aESwse+er0u
	YDP+3gMsxrDBz4JMU5RnPTkBCeBAKR/xxARmTgLv0wZUriKMhoeGGZoxMh3fADt6jdTN5i4w4um
	FSOeIrHvHdvdP8cxF9Z4RlUHJd7+BzfzK6YMjG1+gWuopzX5Vqqvxo6xSfixKkoWF4ASTInr2Ja
	pTovRmtH0fhmJYtaCyxesajIGUjpUmOgzN3I=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr154914765e9.13.1798223860632;
        Fri, 25 Dec 2026 10:37:40 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:39 -0800 (PST)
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
Subject: [PATCH v10 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 19:37:20 +0100
Message-ID: <20261225183728.805928-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
