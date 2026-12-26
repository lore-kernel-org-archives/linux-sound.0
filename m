Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318165;
	b=HS53L1jda1UnTO44zRZOS9tCRHtgW+6SXJtm/7APKvXwuzsRDF1m2cZrC60JUb0haEqk
	 KXVru4xQsmsklObSp1s+rIUpSK0C6PJGpQWMpqu1XR2fBk2Q4zODGNbNrJvm0wCShvXlJ
	 Jca7/cj5DUoWI4VDjfFPpHAKo78fswfw1s35WDgDeUHrsWikiv+7jqmpy85PoVDh+Drwn
	 euzKhlOuODnhFVIqAqITCTRWgIbfkAMfq0rJetRBBXbKQ8ewzpihg1mHzlrwJkLwX3rSq
	 VcfvmQ4omu9uEW/Vz/tcHHZbKJNV5290ZrbbSxhW2I3jot5FvoRc+DvUtO5+/4b7eJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=Vm87cCZbmw6G6zmFVsG8eTBsHJ9P96UO+Bocn1skIWu4VW/Q36qjbs2/P2lV0zIIbr1P
	 mVeidwJPiodYr8WehOG8IsnenurYlTAxrCh5vlgP3XfvqCrjZ+3itnjtU39w5bKmkjDex
	 cAdAPufn7eDKmw1n8tyE8Rs7u0jq1l2X0K5iBKm5HWIiAAyHy9//BL3pWCn8eNUAtIG02
	 wQOmAApdvNBIcK4p+IUct+jUgfO+PdHzCsl5q/T8yOjCDBLKg+hlRlIVqouHgsJVnkr8+
	 SvuBaUr2UzEB2EXyADmTzbvBA7QzIwSqMTYJ/e32dPtqxfj3tVW5JOLui0MfcnAnbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvLycdO5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042C2606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvLycdO5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1850199f8f.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318163; x=1798922963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=NvLycdO5YflFt+N5j/TGgGOn8slAdOiTA7HqtAlhJFl31mbPpf70VzWm43R8SM98g9
         vHZgH7GKgcIGbQBYlHQxQoB3YTrELvCQAjw9lC7m+yzorQ4J3WoKEHumDJiC1YYJBgqg
         bFlM7RFi5xw9UxR8gSaRDy276swO+mRcMdHxPzbdeavTKa5BOCocFFr6asW3k0RGRKxA
         aLOz1Z0H4fang3ZToru/G64LGNKGZUgAi5k32wmfJlVOSoS/ItMo6Hv7t6mqoM1aritn
         oMcT18uOyzH1IHuju3/eCQxWE2l5OReRTljN2uSBCPndCGMbBZL7lCJIVdFUDC6GaUL2
         5AFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318163; x=1798922963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=Ycub9Gn4Xw4Pac4KdAGGvnX84TfwDtb3S91VImFBqmepYi+0e7COGoEDTzqtuLZK0C
         6MM/lPRYTRRhqWRbGe5dAK2EPidzlLFKIbyI8/fHzaUxmxsYeS3lP2W8kg0vdlwWunN8
         KBlK7q4uE4W9iD//jzXIu+ULheMnv6j4YkYqJVUkUjqkL9WZGDH7qUgRMEk+PqfMXayv
         1+u8UxfBalo8m9+KwG25RfqYIXkYJDG+rwpI0ivfYhvAYJYIBpKPDbURimDk+fcq64E4
         jqnBQvMCsPb50t7CUkMUMDPc4cQoyaEu1JsrOIX7eEfsRHZI0npHft3K1DS70c24pRGR
         bFvg==
X-Forwarded-Encrypted: i=1; AL+hErEebt7pJGnVpPiO05fbeuuKLuWw71m7HdgRm+ufh4QqAVWYs2TWBg74ZSSwP2QreujBiynCH6N+E5psBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJyH84DgJXs9G2q3EWgq4ccLOjwBIvgZvaZ0p84Av0LNE+bhZO
	HLpSzOX9Pk8NWz4NpwAfK2PTZGn8NPwJSPsAq1PRWD4n9TlPoaHNz1xD
X-Gm-Gg: AZFdTZe7BtB1HiVi1AHLtPfP7okByPTa9PkXIu6c8SF0wpVEtmQ5Fd6dJ4ldWR/dExr
	IaQUuSO37A4DBkyvdusrpIE70RASzuLuzQMLrW2P7IXaLEu9BoZt5sTWH1+0cx0uwvuvBka9RPt
	C9NLFC2D0r6Sl/5AXCSSlZr086ard7mHhz8JYoS2qltaeXv85LKGtNL4ic+bsjYttxIot6bb0Gj
	HjBDVYCvV9q3a/AUfbii7eSDc+6kdQnTaAD4BQCwyf2Lg0UUqcZ/XRmD7t6NwYsePCs7/1zgVx1
	UpBOga1pwayHVBJSrDGKYPWTjiaeEHfjofhyiwRA+kraYC/2ycwQxjcwnifa2KLD8xTtZkon4jk
	ruwAzq7Sge0eLg/GfG60i84IrEuYxZX214bm4maKwKZdoNx4RognSEw1WgIZnlBcku9RhYouvG7
	4nPZXIo6ve6Q3KXfEIOZkPzjx1c/NXaChO6ZbFjICacb8efHW5VeMGiV9FjLkk2bxr8c4oaDthN
	TVjoqvHZ8ZJcSC9E8HHkSBtXbviMbOCbTlKKuEZV2Bq5JjUAOuU/bAfTDvyb4pcv3VbAmBb108s
	UX5XIQ4lZgLC/WXMKBmWZ0xbCG8oYYSfOCgUdzqa315I+oj0mRGf7BKkv/HS/BZ1ZCm6eDRCeoA
	6SZwJWLCUArMZhzcn+Dk58O50DF7JI1S0C44=
X-Received: by 2002:a05:6000:2881:b0:4ef:b417:8a8f with SMTP id ffacd0b85a97d-4f00dbfa333mr21629835f8f.56.1798318163366;
        Sat, 26 Dec 2026 12:49:23 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:23 -0800 (PST)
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
Subject: [PATCH v19 01/12] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 21:49:03 +0100
Message-ID: <20261226204914.1546866-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
index c8d0cacbee731952f4d2f9d76d06a2b351c2b358..cabab99c4208f803ff2a02b9a69cc69e4656733e 100644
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
index b8703e4ee66bfe283f95b2a7446e4650cbc27813..c4ea38e4727f63f6aaacec31363208615c2d3599 100644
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
index 5cb6d11ce60ca8ecf3ba202ade4b403ac2e721a3..ec79e51b6641db4feedbe17c2de1b299b52dce6d 100644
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
