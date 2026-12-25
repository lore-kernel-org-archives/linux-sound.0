Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207559;
	b=j12JykGbESiUqdxT4ErU3oPsmXTf6yKWF9S/HshfIOa5nchEc7iugJR+rqLs9PrC0EQi
	 BC+b5IF2bKppH7y9OHlpCWzWPHB/Efkxy36qTcBcrjx9MxCCo42V7BRRhVs9od47aAgGe
	 kraoOFkYJr/epAii23NemUArERVo5ajhzqhudfhy7Y7brbQa1Kdy1E3yIL5Bqvdr5n9Dp
	 FE8l8PHeOKLBxc9sekHKBbZuKCivP7Gd9ZlBMar+M26udp7uJ8wJA1NHI7v6teUmiPx4f
	 Yf2cq1Oj36OtTMDh88EQOl2V5oWECL6hlxBmSMbM6jmanPPjXudPQaiu2tMZK30PY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
	b=mS3ym0SZsUxtOQz5wEqC7GmEJJzVvIaT4ia4H4TB4HlIbRb6gssexLZAKLUqaz5jllYS
	 UEgop7HGL43pnDRA24auQ5husKAl6T5rX15sreMtywv2QKe6t/dWzEoGob1t2as581TIT
	 z3tRexnabVLVcbNTd/a6BHs25EilSj04Nr1nVpNgsVRCSNSsV2BVuhOx1zaGHBsgoAgDX
	 caoJ4n03l2lQfW8Mvf2h1lv4gZRJcYzgGGtHhzoZH+OactEUgAsEwOhdu71xociWaPFY/
	 H7VFa6ds/tPy9wi2LrY/rjXTB5yyQvo1KebMYPD3lZ4x5T3XCeyFcUJgWBwvMgx0HIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gX8y+6Wj;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C6C606A323
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C6C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gX8y+6Wj
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso32725155e9.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207557; x=1798812357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
        b=gX8y+6Wj7thha4R0QN+I3RydfNLChY0oIcr7s0TqVeZ//z1215CTkiPu0mCo12NxbP
         jgWjZeIB5NR7CqB1TbDPiwn5lFeoqBdw/fBsFwfZkx4UkjeAVc8dG40C/8cq9HSGvZNT
         jLaXKKFtZxD4mbgbsPDKg/DxpYVIbV3zge8MaF6QqerwH0+ORpWMmkMSzKMNjRGV4rFG
         66wdKaSdaRKil4Noq5MnO2lv39TwzZMqD42m+Ia+lDfafSH8lhHHuR/gkZSHO3+X2n33
         XPwniSME/cBtpaDwehTFwlEbMbx7/xd6siYGyOtnoft3wRIpVw4KUdKxWvQ3q61kCyOH
         M+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207557; x=1798812357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llariSyQwpQquJPGJhYwiajL01zrxAz4EzE3ZNUqgYU=;
        b=clcfcfaQgOBnxJixyoYvSH4NcGoJn5ErGPOAARdWTpS3iLp6dO9y/j6RWm7sYp4OVq
         kNjsXMY9gXjNUE9y887NLYT08j9ruxX7kz9uUCVQB7O+8Zgp53Vn9VOVT6KS7zQVEbjo
         isr0/ICXKvM9SZGHl7rbPpHYy5KyxOTtHtVMj1YO8QKWmC2NPVr7LEb5gB7DdrRV41I2
         OPaAZqblu1ECvL7H8Nj9yB1/AYrQquj88xzQx1QQBG3eTNpYvQavbUQX3fflNPaPnHgi
         2MeTA7n8jkLcYxEINMGkhTGQtD4OGlLNxw05v9dFZ72q/isuKE0fOykQ14gav0424t8F
         EREQ==
X-Forwarded-Encrypted: i=1; AL+hErEBcVJKEctSYnBDOuAAB6Sqar11CRe1IFw/zUs9eIQiEUsyEQnIQNlM6GVD+ofhh/6zm2AdIjI8150bSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFccsPNPMU6z3uITx3uowOVjYsRPbyp80K6b0udP0of5+orariQ
	nwYxeL5XUS1MP9g8/d2qSnheIp8dvlSeHhYkKAKcET0ICgdr6bfffRx8
X-Gm-Gg: AZFdTZeTuMeUCrAnl0I4P8SZP42DXLMuGFlL+aBwztHvgO6NiKRV46IIxKDRms8aAvB
	Ml6lBbvR32nY42yPYxrPbgC+N076fbJDeNZxZqILSkULpRLY/JwGBEUaVlmGaPwDVETGETyfKWY
	09FxCNs/W7wDpEfc753d0PhFHo5t9GwrHHbr6OGwQCpBv+dnvJIygqr3r/bpd7Fw/Up5DVBxAFl
	WImR17AQF7oE161/HJvCU1bnrsNT2uNryCSrUvOyisMDYkX5hgq5X2BuQudu1FaZbqUI+O33bIl
	ZfBS5pbl5VBn8xlyfEvu85zfLiP7y2Iw31VNyQV2sFRSXTgt3m4Q4n6ZIxrwbwjfzdZN5nnmOBu
	QFgs4QZdWt3Eb+lN+hGTx5Y7L+UmX192VNv+HrwU55QNChmWyFMgKWwIPtMQlGEmfHBQw60Xjou
	vO3VA7d0THLKcuZZriZgGMlVeoHZlCh24kZOgMp8LZcu0V1b7+u2WMuS/l8vOQG5cLu3E1fcRiy
	QW/k+boIQHDfi3M4LkWRSjkOAl/jH1n+s1sboXmGQ0neHNYBa92VowgHlbw3xp0iTM+pGcD/4me
	z8n7NTDeUo2uG6CwUiJ/8VpIsacBUO8+Yz3gef5aWPGW7PqG9RO4uRNZuHpcD6FpXzcls2H0nYZ
	w7liYHIw+YhmjEUbp+fflbWPuZ0Pnr+0=
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr185786435e9.9.1798207557008;
        Fri, 25 Dec 2026 06:05:57 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:56 -0800 (PST)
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
Subject: [PATCH v9 02/10] ASoC: jack: Serialize active jack reports with suspend
Date: Fri, 25 Dec 2026 15:05:37 +0100
Message-ID: <20261225140546.445667-3-mauriziocasciano7@gmail.com>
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
index 9d1e99e8440be..991635c4ac538 100644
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
index 1a0888fc6ea2c..94ce2faf30342 100644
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
@@ -1303,6 +1304,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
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
