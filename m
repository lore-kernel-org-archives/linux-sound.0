Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286704;
	b=q+9Qla2T39JIPGFR0dirsATHN38rj9k667+oVLk5TDQkDLyYlWVdHvk90LAI+siX+FOo
	 6lwU4Yo5AMQhLE73SM9LR6x72EXyG39WjU7g19xN0iZ0de85gF1spMS4l+ZNTb8+sL9XT
	 WWYSj1/SXB0TWbJZPydBE335EVJtB0XShWX22xrXP0dPrfukWZU8ijyOsQZVXg5yC8PN6
	 JDbLjjVyvoa/Y0F1CH+/4EJCuSWl58Py+LtwqVIBYSnuVIUmVC3LeAPx74YR0gyukmcgU
	 Gi5raDb76LVSdtwem6mHMAH1HueAZ6d1SZAznykgW6hlJ/Ynb8UoZLUzDmcb0nzxw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
	b=uqz4F5MzL9CVkGXYVJa/zuI7tJqD1iChh/WBEAxKXJtqefdEydJ/JWeY0HXZuzPlRpfG
	 FQqoo0+kEhz7cyKnJUxqorMQPcE0tAXI1WMq6ORI6Eg7L8qmPcCXfgskO98hagOoZV1QP
	 i6ldkhh2epUV2HLvW3qwW7DZ/VB60ex46UpzO+aW+QmnZzU81driIT9/CfV2Y7Um+UMEl
	 u9sd4Ew5bL3aq+zQ2ruqirWIMKWipVr7slTJbhl2AFuGfFSUtGhQqsQvZy+v1sZDSFtA0
	 X1IfiabOB/fT/AiBp+gOpdoUADkjMWIt+LzaadJ2fbzBeGco/Rpd1DKUFr8uXV2uGng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYGy7Sd8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB22606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYGy7Sd8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36585545e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286701; x=1798891501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=BYGy7Sd8fbt2/kasIZ30O7jlmsIqcGDI1PhGVuEyP2rUKFxF+KbT2NFQCjSkTZofF1
         tvJ0Lv1X40+tWj2OlrrN2PjQDPqT3RGRQ8F6eba5ldLGLAYnGNMmXTP9Ak7pNQ1lNVWT
         5wP+gOr2L0d+20AU3qOjsSAEvDtbS9t9msEezGpda1GFofuKG1VJkbnQ60CX7TBqU1l8
         SCJlUKH5ClVu6hwYBxLr0U9pKkDLdx9m7NQOA6WValbu9VBSoQbYQzoRF0NoMcycsxzR
         nhgxmhi5T3PFwSSvunfbm5wfsSB2IH9sE543KekB3Rd/SJqnLZOmcrFTK5v/xSK23NGK
         KsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286701; x=1798891501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=toSkbM2c/M/2dlrJpNfnUta7xDj1aOiW2k5KqjLN5MU=;
        b=xIA6a5bb16um0d3QpEBwvjJfiTlfcPeYlU0ljcQEbQ5i00PWOLcA9GEDALee7eQQUy
         xaCx4hRtmczIEyYQCJubInB7CCilVbAADQW38290XH3eCLQ3nm7wqc75ZMiTczqN5cxm
         QJ6scri5g5egU8aUDS+ay5M4Z/hlwnXVmu6XjIraPAIrQiZbX8cbX/VtcZ2ivPBcDmc9
         Snz8cL4G8vSHv+ZCka9XTj1rhpY5D71nXpkTMYRpRsLSnR3/XLY6MdptBxNWwlg56IMS
         p2D1Le+k7+Y6b1t9bNo7sQl0DuK8hU21dLFltg0mtFD1QVKRsg4mXHmrSXH4UJ0erJU2
         EO0w==
X-Forwarded-Encrypted: i=1; AL+hErHzXlnccB1f0mZyhIgkKPrXd5YklKzogw4QT7DEv2YeP44emsND0sDfmRjcTqyU+xIqQYS9sYCjFkpyTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNa8n89g1If/fx6hMI5c6nR3SAE44vVYk7BjGI+cyJx5+LzqIN
	LQT70hMCs/OWP0iuYTBJYXceTr2F2zZD40L2i0byHpHljtvWE2VCAFFr
X-Gm-Gg: AZFdTZfSEbjAvEB/cayNHfJfh+cy2y4KMvZbdTRcTeusNdB5IRRyii5qFTpCcgeTrmA
	3WAz8N2g6iXUKzOJwa5LPaMkuzKsP0WeWM1xCep9+qOeXrQKdQPhgBfHFQUgVEH53wL2Q4EkPDy
	F9lN/3C/FCIkmiyWd1626hwWGF2qwBTWJ1GeuRo6RE3skKcAccWTA0XQxO56LZtPAjh8b61P6UL
	rQ1HC7rh2PM+JoyfTRsI4mc/eHCKRjszPqPwkeVYWEF+NXM3tjrXQnd0qGF4w2Vye5q4dW2wYvX
	wZ2czHFH6wwN+yGUTPanp5dNkMvmW60HdWy6BbcdAWdffywnxSTc6NcFXm1pNdUOi3IiUL7w4C8
	r2bjWytrhKd4Ba1gBHlnk0fXc94rgfZXH0RHsNh+YMNMBLWJNU+12G5wCrdgGZETUh3FA3kCR/t
	7nrhHHjNTmOTRtyGmJDnwkIEE9kgeZ6MnA77Su1WcrWcbcxfwp402mn+2VxlN5whodsQJn7DWSB
	4ZkQ4M1YrD3w5nRZBoYLAoQBsXBRSBhlGhFw05/IjpT1p5AtwrDJMwlScbRN8kBsFJqQK9m11k9
	0AjDvb+JTJUcInamVnutbu1x5wVYF3siz0qfNmwsE4CrCHqQ16cN7E5sj3KF4+BWIVtMlUSDYEt
	YH1l1YxU0ENWNxrjCk6cyQESS2uX4SU/Gtw==
X-Received: by 2002:a05:600c:e554:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdcf85c832mr175630855e9.4.1798286701444;
        Sat, 26 Dec 2026 04:05:01 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:00 -0800 (PST)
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
Subject: [PATCH v14 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 13:04:01 +0100
Message-ID: <20261226120410.773986-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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
