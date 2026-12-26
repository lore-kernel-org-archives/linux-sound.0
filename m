Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305449;
	b=q7temn0F5gNPnay3F2tiY9KDMPPuBdJdyk6YTXbAbB/Wp/W14x/sj43dsSfZaWJzR1cc
	 z5F4Q2MGfUf0f9enAgew1T9jDm5YbSZufDnkA3VNfYeXt2h8co62E7W7+6Ot7ClnVYjSA
	 NZYZqi6+WoUECfU6mX0Y+ld9IkuabM0fYGJzWHEosR7dnpuRQgc1pADxAM8Lc6d5N6Kck
	 xJaqjnB6Pv3ulam4roMK2ru4CyQn+1L7NzN2TsT/6ndcJg2VfUL/jIyPZkD4z0cqCgZJU
	 oL2B/3l7btkYdrmjTPCZnpMI6rBTJ35gMYQ7H9/PmqGX5ar/2hrSUVrBo2kuehO5/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
	b=bNWdEy3DHorNWJA0CKrr4LujDkvCAijgMLMtLzrhRPS5jvA6IT3gUIlYq8fkmPGp6F6F
	 Z0knKfESqSPOnO3N5suYaxkVN0uRXAcwT5WZ53diuo1Od25v7Z4QdlXR21hF1QIf3C79i
	 IyM4axc42Na2NE49ZEcyoDdcenpIoB/xwk0kWS4CfjoLxO+PuqPAhhZvF3Q41XIada5tA
	 5e8ce2Ie/pVBnE3bQ+Bx9jP5474mEy+YZMqNS0CALZh+7dKggPbZ004m1SpI4Vh96gfTi
	 83mpnnoXZl6RhB7zJ0PDQ0UuU+oTC22BNX2khEHp1gcAUilVFoL6yN7zW2OuYhZHMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ7pX68x;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0428D606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0428D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZ7pX68x
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1316661f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305447; x=1798910247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=UZ7pX68xOrG/RBBg7DDz28eW9lUJu9Ni8um95iQHrJVLhAWu7CmRqqz3ttkO2kr9zC
         MQlZ3refH5/ijfLQiW5RYzbznnnZeK7yaZ+tgSRw4XVJxA+FlseAk4Ivg5+mn9nkf4hn
         h1T1qet6zBRC/fXLcNuSq5FOtlmLeZrEW+EE67kudYeJ60eKMmXK+t3yKl9SDztZ0I8N
         4nBOfCNmhLOb8WCzavfeNc69tW1hhf+08TrDNkeC9G/EteZuJmkogXP405ydCMni4Z2H
         cTzQ5YQrFk0FEiyRgT4ODNeWixrO8v2MjwbMb3VOnqOFIkLJo4pXBrTNXbzUOihf2HhQ
         Fhgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305447; x=1798910247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMnootoWIKQPiAwsh5zn6E7Ovz83vgvS8qjZLa3Cw68=;
        b=as4CQntQFWxUR8LqsyrjswW09rOWReyZ/OZZP3LMfbqauAAEQPfwGEmcwjSmGLkGnR
         aNPfDES7mArbEz9b5z6YrULKjT2YPmlFBAgwLYFFTdXxqhPAjIsezjcN7E1vySPeZ/DZ
         uSmWYXPB69XPgXDXSPXx8wXOKg2y9Mvn1q0ZQ6D9dSAaqBHuEK4fkH3G6WzcOnpfY2TS
         bJ8WMmU6VCLqKY5pZScjTH+ACbxUpdDfn2SbvGs+VMm3m4xXFej4ydETbh0vZi+dkCTK
         gVn7qFT4iNGxVIHmXBmBFQxKhvYrlRHXxGENqcWtWu+ZU6fPa9L2GfFQSvHSXlSjIg5O
         2WdQ==
X-Forwarded-Encrypted: i=1; AL+hErHx2uUO2NQqLSJBx6w3FcNqc3MarFFrcmovujOLQo3xKOBZvXKxX5aDCV5xvVRcGzSbXPsbWnTIqpB2bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGY76oh5wGZS/Zh9bZI9kq95ldWsWCkmdO6uxuBv3BE071r/CiA
	F4jGqMR/NqENhx/eevyrJZSuRK6Q1qXMBmeCedLMyAAya/j4vTt/aXbT
X-Gm-Gg: AZFdTZdgwLY92p5UbNrNcbjJlk+KVDfl5xNLSwzenImvP7KSZNoO39mbLxtdPAsrnCX
	fhL80MJztH26TBlKdmhePcY9+vN9sLKVyTHytcrsFHkqKDPPlfMrjI8Hia/e7sD0utugzA5nivk
	eLfyiSW1gC9hqEuWp9lrVaxAMx6a/KAIbWr6j2W3X6aHAiIY4sI89zqD7UULAENdMTBXXb0g1Id
	ORryNMYRNt9PDZLdXG4jCvRmqokVfUzjL4BMutUdXyyqwHSHCVCUVp36pZBZYm6zfnILlXMOrXk
	jphxcoxSrMM1OElk69Y4SmHhdoH4OPkC0nqSp1uRYI2p6oLXpZV6HmAbeSRYVXh/hdRTOWvJre5
	RdD3ZwKzbX//3SIvyKOmb8rZGyWg9Tq7xIhrXW53wkVJizTLBLokDDES1Yq4JX574Xe3KK5QmKo
	yysh6TIROXDH8aRKnO7Bn9pvFPjmdk7iw6zR1bwF0fLCf7gHUha9/6T21IugMTN2Ue8+6FS3dQH
	GyQl5QHTRX/ELIc59h5TBQ2MzB5iueZZ/6un4SMtMtgpsSkEdgKZLg7pIvfQe/Jh9uZJBe7TefH
	RFq2gNXEdV/9PDXzCxZ/XEDW3H+WTRiCsYlZOS4dsVmY6gPjWiK89U8SLDtLHVNUyKVBlePPQk8
	0hiBH6fR6rEoRVeeok8EgnRQrOYBOo6V2yYgMwREsDk0rT7dRXvPQuWk=
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr189818195e9.4.1798305447193;
        Sat, 26 Dec 2026 09:17:27 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:26 -0800 (PST)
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
Subject: [PATCH v17 02/11] ASoC: jack: Serialize active jack reports with suspend
Date: Sat, 26 Dec 2026 18:17:08 +0100
Message-ID: <20261226171717.1271512-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
