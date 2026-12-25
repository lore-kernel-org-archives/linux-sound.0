Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223860;
	b=Injg62eAiRvcnld4c/WNKSfWlMcMJ63KKW/FEmmCrnKTYrJiMvw2lJRlbG0zCQM4zYk1
	 QALs1MFFy98HLAap6B0+j7yPdQcCACxlzPPz6IUx3dWqSLdr566FheRPZNm6wlI1hSnf9
	 RwStKEViZ5QF98BWKFJDAYA2PurlTk+VcewC/UROs0neT33kltigxi8gVEYyDs2WsG0fT
	 SS4DFRl6pPH54heBfliAa7xCMzyTAIhvipS+AQS25EQF3MYJ3M2RXOIZf/fZPG5ikXd35
	 fCXo/U41PmshsWaVgJETfQKf4wE5BHoG7g3t52eccf1AETQ6KK2UIxx8hIFrN451HmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
	b=NciIqJt/CWzcBjyHufzq9sPcCVhKFHz19r0Q3QUg9A/FzKGyAenl4wxDZ5g2qfXptCmA
	 n7+RTlNjiMGnXptRgsKHqdvHBnM6Syt00boLTacc0I8WjcDrDGtHALoWgpWryffwG4yk8
	 ujHo19bfPMk2IZ1ybSTEQ47EzoxUiQCZtLDZYVTP0EBK0RyAzxWkQmVnM1TYi8HrUqi1i
	 IXhaSxqtOyay7wWHN026gAS/6YkqjAT+84Uwn50wHOBVID0kOOcggu5r8Qjc9avCJjlJO
	 z7Kcqxa+TAFrMU+SQDcH1h7TIGMpZ6J10Rsr81NalL/PBsUMN7L4Lx4BF1ZhWcF4Eow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BESz92y2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2424606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2424606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BESz92y2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1628518f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223858; x=1798828658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=BESz92y29XmSFA/OqxiNv9wxkN8JolA51EqDHgTbOqLxoln0RWhOspO1ZmwpbXUZ5B
         dTfKwv+tAYEl9Rh0Tn4AUW1k7T2hgo7HZIIthdjQeupkkbPGpoYaGUloTrckZ9mCwCoY
         b6wZXpFoO02/Hya/YNCIqovQjHoAphx7Hr2GKexg2wCmTjo6E7UOEJrMMugMWBXSBWYH
         whXpD8Ay/uVbLXNAcDxIuYk39S4NJ2Ynhr+2rLpQwkMKD362RRIoUtF3o88U9NNOAdIb
         PVgs8NBWZY8GPZost4PRwBaTUMx0m7upKPsfJwZQpjwulPRIXzM1S0yd3EK1gpENFc2q
         g4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223858; x=1798828658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQStFIbT0er6Zi0OP/XSNbD0D6k7sloiK6X/D80okng=;
        b=BUFafFo84cv2T5HWbhZirnuR36SVbGmNAE1VSUYzYjTAFcu/ilvSpioPO69gMkkkKT
         Fd08TvnOm/rxV9Fcc5wuKUQ/jFDTYJ1EISF4uyFFXuvTcGhpvf/V9DpHelD9ryCuuFiZ
         7e9zD3ebC7rpzDaVYIv0P9w76xammK3XPjGT2vSbVhnyCk78vAsykdk6ngf5RIhuv7uF
         PtxRN5mXbPIoZDHuJMeQ2Mmgv80aHqW3ZY+8BMWn3OqtPf8VzBozIVunC0N/xNAm498k
         sfgKIPMdDhP5Cf3rtTGW67Y4OdiE+pXXGbDdhxkakPTNgZE/i2fLvTXAblm9Esu18S4S
         5W7g==
X-Forwarded-Encrypted: i=1; AL+hErEEPxKGaRMA+7+UQt+zgqeOzb7Bgb+/siduwEC3srVXSWU5PInRtJZkT6G7bYv9M9lmwX6KHbbcOkDw8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGekUgXf3NZ0WYMAyhoMYYhegPqZ+O/eHp8GFTHFAHAcnc3bazU
	BpbzbwVjh8RBLEjQrUJJ2BOsY3X8OcmLzHLaGCeHSTW6fToOsop446O+
X-Gm-Gg: AZFdTZfgyz1LdQtSF+pHacPBdTKAPbhiyWncCo23AVjJgi9rpYCcyNbaOhEat1nJ+9v
	gy7hamwywLh9EtpHCAIOxEaA4SRj/ivYjX6PUkxu1ZOatJJKbJmdqA7ZqcIT8SC8f/nOQ9+r7EU
	/8HzEjVlnvCBaWHgs1wAGBvb5973vmdBh93ZFdwry9XiPN51Ba/QnF7TL21l6EIc1D3FRGtGWZ8
	mAFIBqxwMIjuV1nt4NL6WToA9f+aTVeItQM21D5M6ksQM8No/u9x3y5zqcXlH7pE43lVt4mjTJt
	83F+Msp8iDOD8zkYtwHFE8uc08yGPdXSCxkKN11lhQ5v31d3nddoFHovNTKrh9WiOw7eZQ5TbYG
	3clBSJW4lt3P4zFVOOlFIcyh2+viuGzhD7N9YP1DGFS7wtrzp43Ct0V/qXS66UtHc953x0IUCtg
	xnJDivmaJNs9Hs3+soJn8ncTIJiyDHw1ZxaskudVl8Gw/BGkE0o6aR1sgs4Y51Y1+HMyMEMB4F/
	iMkQQNHUWLSEdzI+5x0jPtQGamU6K313aRXyrjFgJegINpBprLHS/obynXuk/nBXMoywdtQchfm
	cHvRD5VhgOKGlK1GaXjbqD4t027D82Kdq3VjUCjY/KlfB3KAJl5B60VgBCdvcdZ5CiychJQRs/N
	afVFN+8KXJiVB910yp2F04589f5l02Efe7SM=
X-Received: by 2002:a05:6000:2085:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4effbcba714mr20744759f8f.9.1798223857860;
        Fri, 25 Dec 2026 10:37:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:36 -0800 (PST)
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
Subject: [PATCH v10 01/10] ASoC: core: Allow workers to check for completed card bind
Date: Fri, 25 Dec 2026 19:37:19 +0100
Message-ID: <20261225183728.805928-2-mauriziocasciano7@gmail.com>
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

A jack worker started during ALSA registration can see an instantiated
card before the last bind-time DAPM sync. Waiting for the registration
lock while holding the jack driver's lock can block disconnect.
Trying the global lock also delays jack detection during activity
on an unrelated card.

Publish completion on the card after the last bind-time DAPM sync.
Pair the release with an acquire in the worker and clear the flag
when unbinding. Callers must still serialize with disconnect and
keep the card alive while checking it.

Sashiko flagged direct use of the card mutex by a codec driver.
OpenAI Codex assisted with the implementation and tests.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731..cabab99c4208f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+bool snd_soc_card_is_bound(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bf..c4ea38e4727f6 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,6 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	/* Published after the last bind-time DAPM sync. */
+	bool bind_complete;
+
 	/* bit field */
 	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..ec79e51b6641d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,6 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
+		WRITE_ONCE(card->bind_complete, false);
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
@@ -1107,6 +1108,9 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		if (!snd_soc_component_active(component))
 			pinctrl_pm_select_sleep_state(component->dev);
 
+	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
+	smp_store_release(&card->bind_complete, true);
+
 probe_end:
 	if (ret < 0) {
 		snd_soc_remove_device_links(card);
@@ -1225,6 +1229,25 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
+/**
+ * snd_soc_card_is_bound - Try to observe a completed card bind
+ * @card: Card whose registration triggered asynchronous work
+ *
+ * Registration callbacks run before the final DAPM sync. Workers
+ * scheduled there cannot wait for the registration lock if disconnect
+ * needs a lock held by the worker. The caller must protect the card
+ * lifetime and serialize with disconnect independently.
+ *
+ * Return: true once bind has completed, false otherwise. This does
+ * not pin the registration.
+ */
+bool snd_soc_card_is_bound(struct snd_soc_card *card)
+{
+	/* Pair with the release after the final DAPM sync in snd_soc_card_bind(). */
+	return smp_load_acquire(&card->bind_complete);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_bound);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -1299,6 +1322,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
+	WRITE_ONCE(card->bind_complete, false);
 	card->instantiated = 0;
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
