Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390788;
	b=W+sLOr4kMmGBogoy6g95x+MO4I1E33AgGTX9NnphDSYfaZUc0fRCoqjgoQHxRp3OagYp
	 qoNStt7hofhHj9yYcGK6sLul74sfUbEs1ajmuX1Qer2446c6aK2nzhGNJNQZ/g4Df4HlW
	 gjStM0TLY1Kcu81H1ZZx98lNN1Qe1XqhUJFdSZkoeDvdn79aOeFnTaO7SKw1pFfJ3WHvn
	 4uA3/DApXAISrs9SUBftoDgvnQx6j/4sjpGS/83HOLGpXGRLqN0mW3C3JVC+BfwChB/2k
	 kPDgLP0nExHZ3+GxHBk6inwCPFoWP9U2i3bH4yte6SKhuyRloI/bHk19Ra0YlZoK9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swnDAWxYhAGBl7UBbA9D8/gM5P12ryqMOkDfg2bnNJQ=;
	b=VyOknx5AqeyFcmOTxf9kUKpvih91wDBRcYsUalcvCKCnOMPPE2YK+HGmiYS+PGSzbDST
	 cMy4cWP0HODyoHlLJTCQKz4sZHbu7Ota/jdL0N2KmrllTPPuKB3OWOtY+kuQcF6lfZjIC
	 DO33NnIr4hcM3MuacXfNjWT/zSnGQEGlSZe3beYAIQVPMDYgHboUQz0LvKd7kD/uLQisb
	 uNojcJQr1Ng55nf6PTN+O5afGUeX8y88Nk2w/cFldDwkWVU/qFBvqxWEDAYZDarOh12zM
	 Ehz08lWjvtLHS0QwyXo43uMfBxSZmNGJDTGukPxDszGjs2OvyEBzFGPCE5mDP4LoncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umZHGo7p;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE3A606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umZHGo7p
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4fb5d96b3so18464947b3.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390785; x=1797995585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swnDAWxYhAGBl7UBbA9D8/gM5P12ryqMOkDfg2bnNJQ=;
        b=umZHGo7pZXZEFHjICsLMa3MUZr+9MXReu+VborCdnrHB+mO75r8f4q1Z0fbXm2CKrs
         B3RKdep8aaAH/9/QDgLJlVpn1eZ58LIjpLMR99GBA8/dJv4rCG6gF5rI48O8HEH1q2/f
         Q5aOJ2PfVnFiAxLxVrnMv21YfXYn5gk/0iDG84VxSCvN6UUFAd3R1GxMmUZqXl2D8tcN
         86bkr1q5B6YdHzWu9xhQf0Ppek9/2/GPvXpbcDWv+2njr+8QtHC6zHGZJND122CL+FSZ
         zGtGwkT3GTLW+Y5kkyWqa6fsr97ruOVSO7tnOpMtHJ1oSvCnpEp5wiNQHQg1pJxMfQcH
         5Pqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390785; x=1797995585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swnDAWxYhAGBl7UBbA9D8/gM5P12ryqMOkDfg2bnNJQ=;
        b=E0OGGWgwUoCIGnbe0BlAEpe0MwLXaVYgNhDA3jdo297NHlqAxIsgxcoLM7Jj1E6bRY
         LIROeBDHnWn7BuCizCD4hut60O2eviOoHHJSzan8tsPVg9F5TtEQEHY6gDamYmMxHnlB
         xSCZGd9RGMebdpFUgytEzSDZqxOJVTd6TBoRmuqedFNLwX1TgnW49ULLC9axYCm0uxU1
         fdzwEuvcAZfolhkLhi9k7GOhlw+TxQSRlmhcCPdsJo/jVsao2lEGMaehyu6Em1M9RZxL
         QdaRkWg3Psjqw1ljBR9qpsQgJIS1c0bGpNW5TqB8tNTf6Y3l/Pt3rs39m7lWHm9TULQA
         ebbw==
X-Forwarded-Encrypted: i=1; AL+hErFcqTKmuHeHTPCXgE9tk4C61+15khuqLg6edjRCKpsdRvIzSA09RFyUvXmYvvo6EZ1pz8a/0a84aMKCrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD83+ZyjQSZJjFOuYnHwCr7Q557D4UFwx9/xHD3a5Ye4TG35De
	P62eMQdCFXF92PJrGy0YxZpNMCt+wyT9TEBd63IoUvVFgYiQkyWh2e54
X-Gm-Gg: AZFdTZfZjzDwed2vaalDyf65QqPa0T9pBEbFrEzKUXSShR/06++xvrJMhqGxazvAbEc
	aLq6etYGam/M3rgRL29IX3rbF0r2TeHfpWhqIvnlsLmjrMlccpORkfTgs3wPj5L6KNQrFNfsvxE
	E1+YMD/rp581lsT8XOPX1eO4Ru30L64TQMfSBkorjpZhlLAsmbX4aiEb0Zga3uon593jo6Gtgcd
	j+3Zo38SqQ2lquzDvmiGdsO9VCyJNjIAcOuHauLcDMMJpEMZc2shFawHWy+7dYfyfMjAR397ur8
	7SZxTq073HW0pJP/VstbCXWsGV93YdUftWJuSexX7r8YLV15pP/zQX9mCRvaMO94HLsUzrg0G3/
	6MwyAqbMrww3uPN4bcmrdC9FA2G5Z9M4OeB3EIz/fp1Kn33gbyBI35Y7POf++Hsh+3ZT3LZ4Xw0
	oNo+RdXgaKcnyVJ/r5mEGls8wAzQ3z5QqcCNElxtEBqCO7+pubzhium+51E7T0mN29BDsAtUzuC
	6JbcbR1LcPGN76DdZHykR61eLMLl59uGboNBnurNmKnn0PymhPx6hKZytF9gv5xBNmbszBc9tkt
	tttsTDl23ePG0IDO48LtIsKf+r3FhUjqCkrDNczyt1OoSp/pZadfMnJ4A4kjtd7WnmULiN+LboT
	VNRwFqKmWcf8IzLyKOnHwfzi6albcmuzWvzZAJ085EpXDYrubnGlP9gF+G0CQY3duQUEmpwcxgo
	U5Y+2wENNWQJPEil0+iBEDB5X2XXH7
X-Received: by 2002:a05:690c:6e83:b0:8b3:150b:43e1 with SMTP id 00721157ae682-8b7bf57ef99mr2464927b3.21.1797390785147;
        Tue, 15 Dec 2026 19:13:05 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:04 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 09/13] ALSA: jockey3: Add sample rate switching
Date: Tue, 15 Dec 2026 23:12:10 -0400
Message-ID: <20261216031214.1454822-10-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216031214.1454822-1-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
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

Support 48, 88.2 and 96 kHz in addition to 44.1 kHz.

The device has one rate for both directions. Changing it means stopping
the URBs, reprogramming the device over EP0 and starting the URBs
again. This uses the rate-change shape of the Ploytec sequence that has
been in ploytec_proto.c since the transport patch.

A direction commits to the rate in .hw_params and releases it in
.hw_free. While one direction holds a rate, a hw rule offers the other
direction only that rate, at every refinement, and .hw_params refuses a
different one. If programming the rate or restarting the URBs fails,
the next .hw_params programs the rate again, even when it is the same
one.

rate_mutex is added here as the outermost lock. It protects the current
rate and serializes every stop and start of the URB rings once the card
is registered. The "Locking" comment now shows the hierarchy.

.hw_params does not wait for the streams to come back after the change.
A direction that stays silent is reported by the stall check within two
seconds.

Programming a rate calls usb_set_interface(), so .hw_params takes the
USB device lock around it, with usb_lock_device_for_reset(). That polls
for the lock and gives up when the device is leaving, so .hw_params
cannot deadlock against a disconnect. The comment there explains where
the lock has to sit relative to rate_mutex.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 341 +++++++++++++++++++++++++++++++++---
 1 file changed, 319 insertions(+), 22 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index c3347ec3ac13a..7b99db67474f3 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -90,6 +90,9 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * callbacks therefore only toggle whether a URB's payload is filled from (or
  * copied to) an ALSA buffer.
  *
+ * A sample-rate change requires tearing the URBs down, reprogramming the
+ * device over EP0, and starting them again; see jockey3_pcm_apply_params().
+ *
  * For the same reason a direction that stops completing URBs is a fault
  * whenever it happens. jockey3_stall_work() looks for that once a second and
  * reports it. It does not try to bring the device back.
@@ -115,10 +118,10 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *   hand the card to snd_card_free_when_closed().
  *
  * - jockey3_card_free(), reached through card->private_free once the last file
- *   descriptor is closed, frees the buffers and URBs and gives the card slot
- *   back. It runs arbitrarily long after the disconnect and must attempt no
- *   USB operation, though the objects themselves stay referenced until it
- *   returns; see jockey3_free_resources().
+ *   descriptor is closed, frees the buffers and URBs, destroys rate_mutex and
+ *   gives the card slot back. It runs arbitrarily long after the disconnect
+ *   and must attempt no USB operation, though the objects themselves stay
+ *   referenced until it returns; see jockey3_free_resources().
  *
  * struct jockey3_chip lives in card->private_data, so it is freed with the
  * card and outlives the USB binding -- which is what makes it safe for an ALSA
@@ -134,11 +137,26 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 /**
  * DOC: Locking
  *
- * There are three locks, all IRQ-safe spinlocks: playback.lock,
- * capture.lock and midi_lock. They are never nested inside one another;
- * anything that needs more than one takes them in sequence, not nested.
- * They are the innermost locks of this driver, but not leaves: URBs are
- * submitted under them, which takes locks of the host controller driver.
+ * The lock hierarchy is::
+ *
+ *     rate_mutex                     process context only, outermost
+ *       |- playback.lock             IRQ-safe
+ *       |- capture.lock              IRQ-safe
+ *       `- midi_lock                 IRQ-safe
+ *
+ * The three spinlocks are never nested inside one another; anything that needs
+ * more than one takes them in sequence, not nested. They are the innermost
+ * locks of this driver, but not leaves: URBs are submitted under them, which
+ * takes locks of the host controller driver. rate_mutex is never taken from
+ * atomic context.
+ *
+ * rate_mutex covers the hardware rate and every stop and start of the URB
+ * rings once the card is registered. jockey3_pcm_hw_params() takes the USB
+ * device lock outside it, but only by polling for it; see there.
+ *
+ * jockey3_stall_work() takes the stream spinlocks and the ALSA stream lock but
+ * never rate_mutex, which is what lets jockey3_stop_urbs() wait for it with
+ * the mutex held.
  *
  * Against the ALSA core the order is::
  *
@@ -202,6 +220,10 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * @dma_off: byte offset into runtime->dma_area, i.e. the hardware pointer; @lock
  * @period_off: bytes accumulated towards the current period; @lock
  * @running: stream is triggered and its payload should be filled; @lock
+ * @rate_committed: this direction has had a rate accepted by
+ *	jockey3_pcm_hw_params() and not yet released by jockey3_pcm_hw_free();
+ *	@lock. See jockey3_peer_holds_rate() for why the rate interlock
+ *	keys off this rather than off @running or off @substream.
  * @callbacks_active: number of URB completions currently inside the "safe zone"
  *	where they may still touch @substream or runtime->dma_area; @lock. The
  *	last one out wakes @drain_wait. A count rather than a flag because there
@@ -240,6 +262,7 @@ struct jockey3_pcm_urb_stream {
 	unsigned int dma_off;
 	unsigned int period_off;
 	bool running;
+	bool rate_committed;
 	unsigned int callbacks_active;
 	wait_queue_head_t drain_wait;
 	bool stopping;
@@ -260,7 +283,14 @@ struct jockey3_pcm_urb_stream {
  * @intf0: interface 0, which the driver is bound to; read-only after probe
  * @intf1: interface 1, claimed explicitly because it owns EP 0x86
  * @pcm: the PCM device; read-only after probe
+ * @rate_mutex: serializes sample-rate changes and the URB stop/start that goes
+ *	with them; process context only, outermost lock
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
+ * @current_rate: sample rate the hardware is programmed to, or is to be
+ *	programmed to while @rate_valid is clear; @rate_mutex
+ * @rate_valid: the hardware was programmed to @current_rate and the URBs were
+ *	started after it, with no error in either; @rate_mutex. While clear, the
+ *	next jockey3_pcm_hw_params() programs the rate even if it matches.
  * @dev_idx: card slot held in jockey3_devices_used
  * @stall_work: checks once a second that both directions complete URBs; see
  *	jockey3_stall_work(). Scheduled by jockey3_start_urbs() and cancelled by
@@ -279,7 +309,10 @@ struct jockey3_chip {
 	struct usb_interface *intf0;
 	struct usb_interface *intf1;
 	struct snd_pcm *pcm;
+	struct mutex rate_mutex;	/* serializes rate changes; outermost lock */
 	unsigned long flags;
+	unsigned int current_rate;
+	bool rate_valid;
 	unsigned int dev_idx;
 	struct delayed_work stall_work;
 
@@ -354,6 +387,56 @@ static inline struct jockey3_pcm_urb_stream *jockey3_get_pcm_urb_stream(struct j
 		return &chip->capture;
 }
 
+static void jockey3_set_current_rate(struct jockey3_chip *chip, unsigned int rate)
+{
+	lockdep_assert_held(&chip->rate_mutex);
+
+	chip->current_rate = rate;
+}
+
+/*
+ * Rate changes are serialized by chip->rate_mutex alone: jockey3_pcm_hw_params()
+ * performs the whole stop/set-rate/start sequence while holding it, so any other
+ * sleepable callback that takes the mutex is automatically excluded for the
+ * duration. There is deliberately no separate "rate changing" flag to poll:
+ * .trigger, the one callback that cannot take the mutex, runs in atomic context
+ * and must not wait for a rate change at all.
+ */
+
+static void jockey3_set_rate_committed(struct jockey3_chip *chip, const int direction,
+				       bool committed)
+{
+	struct jockey3_pcm_urb_stream *urb_stream = jockey3_get_pcm_urb_stream(chip, direction);
+
+	guard(spinlock_irqsave)(&urb_stream->lock);
+	urb_stream->rate_committed = committed;
+}
+
+/*
+ * Whether the direction other than @direction holds the hardware rate, i.e. has
+ * had a rate accepted by jockey3_pcm_hw_params() and not yet released it by
+ * jockey3_pcm_hw_free(). The device has a single rate for both directions, so
+ * this is what jockey3_hw_rule_rate() and the hw_params interlock key off.
+ *
+ * Deliberately not whether that stream is *running*: .trigger is what sets
+ * @running, so a stream that is open, has its rate fixed and is merely waiting
+ * to be started would not count, and this direction could reprogram the
+ * hardware underneath it -- it would then play or record at the wrong speed.
+ *
+ * Equally deliberately not whether it is *open*: a full-duplex application
+ * opens both directions before calling hw_params on either, and counting opens
+ * would pin the second one to whatever rate the device happens to be sitting
+ * at, refusing an otherwise legal rate change.
+ */
+static bool jockey3_peer_holds_rate(struct jockey3_chip *chip, const int direction)
+{
+	struct jockey3_pcm_urb_stream *peer = direction == SNDRV_PCM_STREAM_PLAYBACK ?
+					      &chip->capture : &chip->playback;
+
+	guard(spinlock_irqsave)(&peer->lock);
+	return peer->rate_committed;
+}
+
 static bool jockey3_process_out_packet(struct jockey3_chip *chip, u8 *urb_buf)
 {
 	struct snd_pcm_substream *substream = chip->playback.substream;
@@ -1094,7 +1177,8 @@ static void jockey3_stop_urbs(struct jockey3_chip *chip)
 	/*
 	 * First, so that no tick reads a ring stopped on purpose as stalled.
 	 * Waiting for a running tick is safe here: it takes the stream
-	 * spinlocks and the ALSA stream lock, and no caller holds either.
+	 * spinlocks and the ALSA stream lock, and no caller holds either. It
+	 * never takes rate_mutex, which most callers do hold.
 	 */
 	cancel_delayed_work_sync(&chip->stall_work);
 
@@ -1336,6 +1420,9 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
 	 * device's power-on default. The write evidently does more than set a
 	 * frequency; no vendor initialization omits it. See
 	 * re/usb/init_timing_comparison.md.
+	 *
+	 * Callers that want to avoid a redundant rate change already check
+	 * against chip->current_rate before getting here.
 	 */
 	dev_dbg(&chip->intf0->dev, "Setting hardware rate: %u Hz\n", rate);
 	ret = ploytec_set_rate(chip->intf0, rate, cold_init);
@@ -1357,21 +1444,27 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
  * SNDRV_PCM_INFO_BATCH: the hardware pointer only advances once per completed
  * bulk URB (a whole Ploytec frame group), never per sample, so userspace must
  * not assume a sample-accurate position.
+ *
+ * SNDRV_PCM_INFO_JOINT_DUPLEX: both directions share the one hardware rate.
  */
 #define JOCKEY3_PCM_INFO	(SNDRV_PCM_INFO_MMAP |		\
 				 SNDRV_PCM_INFO_INTERLEAVED |	\
 				 SNDRV_PCM_INFO_BLOCK_TRANSFER |\
 				 SNDRV_PCM_INFO_BATCH |		\
+				 SNDRV_PCM_INFO_JOINT_DUPLEX |	\
 				 SNDRV_PCM_INFO_MMAP_VALID)
 
-#define JOCKEY3_PCM_RATES	SNDRV_PCM_RATE_44100
+#define JOCKEY3_PCM_RATES	(SNDRV_PCM_RATE_44100 |	\
+				 SNDRV_PCM_RATE_48000 |	\
+				 SNDRV_PCM_RATE_88200 |	\
+				 SNDRV_PCM_RATE_96000)
 
 static const struct snd_pcm_hardware jockey3_pcm_hw_playback = {
 	.info			= JOCKEY3_PCM_INFO,
 	.formats		= SNDRV_PCM_FMTBIT_S24_3LE,
 	.rates			= JOCKEY3_PCM_RATES,
 	.rate_min		= 44100,
-	.rate_max		= 44100,
+	.rate_max		= 96000,
 	.channels_min		= 4,
 	.channels_max		= 4,
 	.buffer_bytes_max	= 1024 * 1024,
@@ -1394,7 +1487,7 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
 	.formats		= SNDRV_PCM_FMTBIT_S24_3LE,
 	.rates			= JOCKEY3_PCM_RATES,
 	.rate_min		= 44100,
-	.rate_max		= 44100,
+	.rate_max		= 96000,
 	.channels_min		= 6,
 	.channels_max		= 6,
 	.buffer_bytes_max	= 1024 * 1024,
@@ -1410,6 +1503,29 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
 	.periods_max		= 1024,
 };
 
+/*
+ * Offer only the rate the other direction holds, if it holds one. A rule rather
+ * than a constraint set at open, because the claim comes and goes while this
+ * stream is open: the rule is evaluated at every refinement and follows it.
+ */
+static int jockey3_hw_rule_rate(struct snd_pcm_hw_params *params,
+				struct snd_pcm_hw_rule *rule)
+{
+	struct snd_pcm_substream *substream = rule->private;
+	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
+	struct snd_interval held = { .integer = 1 };
+
+	/* Also waits out a rate change in progress on the other direction */
+	guard(mutex)(&chip->rate_mutex);
+
+	if (!jockey3_peer_holds_rate(chip, substream->stream))
+		return 0;
+
+	held.min = chip->current_rate;
+	held.max = chip->current_rate;
+	return snd_interval_refine(hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE), &held);
+}
+
 static int jockey3_pcm_open(struct snd_pcm_substream *substream)
 {
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
@@ -1431,6 +1547,12 @@ static int jockey3_pcm_open(struct snd_pcm_substream *substream)
 	if (ret < 0)
 		return ret;
 
+	ret = snd_pcm_hw_rule_add(runtime, 0, SNDRV_PCM_HW_PARAM_RATE,
+				  jockey3_hw_rule_rate, substream,
+				  SNDRV_PCM_HW_PARAM_RATE, -1);
+	if (ret < 0)
+		return ret;
+
 	/* Substream registration under spinlock to ensure memory consistency to the ISR*/
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		urb_stream->substream = substream;
@@ -1457,13 +1579,17 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		urb_stream->substream = NULL;
 		urb_stream->running = false;
+		urb_stream->rate_committed = false;
 
 		/*
 		 * A closed direction is not covered by jockey3_pcm_hw_params()
 		 * any more, so its N would otherwise sit at whatever the last
 		 * open left it at -- possibly a small, period-tuned value that
-		 * has nothing to do with the next stream to open it. Reset to
-		 * the default here so an idle direction always runs at a safe N.
+		 * has nothing to do with the next stream to open it, or with
+		 * this direction's own idle ring being re-armed by a rate
+		 * change on the *other* direction (jockey3_start_urbs() re-arms
+		 * both unconditionally). Reset to the default here so an idle
+		 * direction always re-arms at a safe N.
 		 */
 		WRITE_ONCE(urb_stream->n_pkts, default_n);
 	}
@@ -1530,7 +1656,14 @@ static int jockey3_pcm_prepare(struct snd_pcm_substream *substream)
 
 /*
  * Called by the ALSA core with the substream stream lock held and interrupts
- * disabled, so this callback must never sleep.
+ * disabled, so this callback must never sleep. In particular it must not wait
+ * for a rate change or a device reset: a URB completion can re-enter here via
+ * snd_pcm_period_elapsed() -> snd_pcm_stop_xrun(), and blocking would then
+ * stall the very rate change it is waiting on.
+ *
+ * It does not need to: a stream that can be started holds a claim on the rate
+ * from its hw_params(), and jockey3_pcm_apply_params() changes no rate while the
+ * other direction holds one.
  *
  * Lock order here is snd_pcm_stream_lock -> urb_stream->lock, which is why the
  * URB callbacks drop urb_stream->lock before calling snd_pcm_period_elapsed().
@@ -1620,6 +1753,10 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
  * own next resubmission, so the ring turns over onto it within at most
  * JOCKEY3_N_URBS completions. Until it has, the URBs of the old length move no
  * PCM data; see jockey3_urb_at_current_n().
+ *
+ * Called unconditionally on every hw_params(), including when the rate is
+ * unchanged and the URB ring is never touched: N is a per-open, per-period
+ * property, independent of whether a rate change happens to be in progress.
  */
 static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_substream *substream,
 			      struct snd_pcm_hw_params *hw_params)
@@ -1642,16 +1779,146 @@ static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_substrea
 		is_playback ? "playback" : "capture", n, period_bytes);
 }
 
+/**
+ * jockey3_pcm_apply_params() - bring the hardware to what hw_params() asks for
+ * @chip: driver state
+ * @substream: the substream hw_params was called for
+ * @hw_params: the negotiated parameters
+ *
+ * Sets this direction's packets per URB. Then stops the URBs, programs the rate
+ * and starts them again, unless the hardware runs at that rate already. Nothing
+ * here waits for the streams to come back: a ring that stays silent afterwards
+ * is reported by jockey3_stall_work().
+ *
+ * Call with the USB device lock held; see the call site for why.
+ *
+ * Return: 0 on success or if the rate already matched, %-EBUSY if the other
+ * direction holds a different rate, %-ENODEV if the device is gone, or the
+ * error from programming the rate or from restarting the URBs.
+ */
+static int jockey3_pcm_apply_params(struct jockey3_chip *chip,
+				    struct snd_pcm_substream *substream,
+				    struct snd_pcm_hw_params *hw_params)
+{
+	unsigned int rate = params_rate(hw_params);
+	int ret;
+
+	/* Held across the whole stop/set-rate/start sequence; see DOC: Locking */
+	guard(mutex)(&chip->rate_mutex);
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	/*
+	 * The other direction already holds the rate. jockey3_hw_rule_rate()
+	 * refuses that earlier, unless the other direction claimed the rate
+	 * after this stream's parameters were refined.
+	 *
+	 * This direction's own claim does not count: an application may run
+	 * hw_params again at a different rate.
+	 */
+	if (chip->current_rate != rate &&
+	    jockey3_peer_holds_rate(chip, substream->stream)) {
+		dev_dbg(&chip->intf0->dev,
+			"Cannot change rate to %u while the other stream holds %u\n",
+			rate, chip->current_rate);
+		return -EBUSY;
+	}
+
+	/* Independent of rate and of whether it changes */
+	jockey3_pcm_set_n(chip, substream, hw_params);
+
+	if (chip->current_rate == rate && chip->rate_valid) {
+		dev_dbg(&chip->intf0->dev, "Rate already set to %u, skipping change\n",
+			rate);
+		jockey3_set_rate_committed(chip, substream->stream, true);
+		return 0;
+	}
+
+	chip->rate_valid = false;
+	jockey3_stop_urbs(chip);
+
+	ret = jockey3_set_rate(chip, rate, false);
+	if (ret != 0) {
+		if (jockey3_err_device_gone(ret))
+			dev_dbg(&chip->intf0->dev,
+				"Rate change to %u abandoned; device is gone (%d)\n",
+				rate, ret);
+		else
+			dev_err(&chip->intf0->dev,
+				"Rate change to %u failed: %d\n", rate, ret);
+		/*
+		 * Best effort, at whatever rate the device is left at;
+		 * jockey3_start_urbs() logs what it could not submit.
+		 */
+		jockey3_start_urbs(chip);
+		return ret;
+	}
+
+	jockey3_set_current_rate(chip, rate);
+
+	ret = jockey3_start_urbs(chip);
+	if (ret < 0)
+		return ret;
+
+	chip->rate_valid = true;
+	jockey3_set_rate_committed(chip, substream->stream, true);
+	return 0;
+}
+
 static int jockey3_pcm_hw_params(struct snd_pcm_substream *substream,
 				 struct snd_pcm_hw_params *hw_params)
 {
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
+	int ret;
+
+	dev_dbg(&chip->intf0->dev, "PCM hw_params rate %u\n", params_rate(hw_params));
 
 	if (jockey3_is_disconnected(chip))
 		return -ENODEV;
 
-	jockey3_pcm_set_n(chip, substream, hw_params);
+	/*
+	 * Programming a rate calls usb_set_interface(), which the USB core
+	 * serializes against usb_disconnect() with the device lock and nothing
+	 * else; both reach remove_intf_ep_devs(), whose only guard is the
+	 * unlocked bitfield intf->ep_devs_created.
+	 *
+	 * Not a plain usb_lock_device(): the ALSA core holds
+	 * runtime->buffer_mutex here, and an unplug holds the device lock while
+	 * it waits for pcm->open_mutex, which a concurrent close and prepare
+	 * can make depend on buffer_mutex. Lockdep does not see that cycle, as
+	 * it does not validate device locks. The helper below polls instead,
+	 * and gives up once the device or the interface is going away, or after
+	 * a second. A rate change on the other direction holds the lock for
+	 * about a quarter of that.
+	 *
+	 * The lock cannot move down into ploytec_initialize_device(): that also
+	 * runs from callbacks the USB core makes with the lock already held,
+	 * and it is not recursive. It goes outside rate_mutex, which is the
+	 * order those callbacks take the two in.
+	 */
+	ret = usb_lock_device_for_reset(chip->dev, chip->intf0);
+	if (ret < 0) {
+		dev_dbg(&chip->intf0->dev, "hw_params: no device lock: %d\n", ret);
+		return ret == -EINTR ? -ENODEV : ret;
+	}
+
+	ret = jockey3_pcm_apply_params(chip, substream, hw_params);
+	usb_unlock_device(chip->dev);
+	return ret;
+}
 
+/*
+ * Release this direction's claim on the hardware rate. The URB ring is
+ * deliberately left running (see the top-of-file DOC); all this hands back is
+ * the right of the other direction -- or of this one, on a re-run of
+ * hw_params -- to program a different rate.
+ */
+static int jockey3_pcm_hw_free(struct snd_pcm_substream *substream)
+{
+	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
+
+	jockey3_set_rate_committed(chip, substream->stream, false);
 	return 0;
 }
 
@@ -1659,6 +1926,7 @@ static const struct snd_pcm_ops jockey3_pcm_ops = {
 	.open = jockey3_pcm_open,
 	.close = jockey3_pcm_close,
 	.hw_params = jockey3_pcm_hw_params,
+	.hw_free = jockey3_pcm_hw_free,
 	.prepare = jockey3_pcm_prepare,
 	.trigger = jockey3_pcm_trigger,
 	.sync_stop = jockey3_pcm_sync_stop,
@@ -1689,6 +1957,12 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
 	 * otherwise takes to reach its first transfer is host-dependent, so a
 	 * value that only topped that up would erode on a faster machine.
 	 *
+	 * Placed here rather than in ploytec_initialize_device() because that
+	 * runs twice per probe -- once below, once via jockey3_set_rate() -- and
+	 * again on every rate change. This point runs once, and is the last
+	 * before the driver's first EP0 transfer; everything above it in probe()
+	 * is ALSA and USB core bookkeeping.
+	 *
 	 * See re/usb/init_timing_comparison.md for the measurements.
 	 */
 	msleep(250);
@@ -1722,6 +1996,9 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
 	dev_dbg(&chip->intf0->dev, "Using the %s codec\n", ploytec_codec_name);
 
 	rate = 44100;	// default sample rate at power-on
+	scoped_guard(mutex, &chip->rate_mutex)
+		jockey3_set_current_rate(chip, rate);
+
 	ret = jockey3_set_rate(chip, rate, true);
 	if (ret < 0)
 		return ret;
@@ -1736,6 +2013,8 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
 			ret);
 		return ret;
 	}
+	scoped_guard(mutex, &chip->rate_mutex)
+		chip->rate_valid = true;
 
 	dev_dbg(&chip->intf0->dev, "Initialization complete.\n");
 
@@ -1772,6 +2051,8 @@ static void jockey3_free_resources(struct jockey3_chip *chip)
 	usb_free_urb(chip->midi_in_urb);
 	kfree(chip->midi_in_buf);
 
+	mutex_destroy(&chip->rate_mutex);
+
 	jockey3_release_slot(chip->dev_idx);
 
 	/* Last, reversing jockey3_probe(): everything above may read these. */
@@ -2030,6 +2311,7 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	spin_lock_init(&chip->midi_lock);
 	spin_lock_init(&chip->playback.lock);
 	spin_lock_init(&chip->capture.lock);
+	mutex_init(&chip->rate_mutex);
 
 	init_usb_anchor(&chip->playback.anchor);
 	init_usb_anchor(&chip->capture.anchor);
@@ -2037,8 +2319,13 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	init_waitqueue_head(&chip->capture.drain_wait);
 
 	/*
-	 * From here on every failure goes to err_free_card, and the card slot is
-	 * given back by jockey3_free_resources() rather than by err_free_idx.
+	 * Arm the release path only now that everything it touches exists --
+	 * jockey3_free_resources() calls mutex_destroy() on rate_mutex, so it
+	 * must not become reachable before mutex_init() above. From here on
+	 * every failure goes to err_free_card, and the card slot is given back
+	 * by jockey3_free_resources() rather than by err_free_idx. Keep this
+	 * assignment below the initialization block: nothing fallible may be
+	 * inserted between them.
 	 */
 	card->private_free = jockey3_card_free;
 	/*
@@ -2111,7 +2398,8 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	usb_set_intfdata(intf, NULL);
 	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
-	jockey3_stop_urbs(chip);
+	scoped_guard(mutex, &chip->rate_mutex)
+		jockey3_stop_urbs(chip);
 	usb_driver_release_interface(&jockey3_driver, intf1);
 	snd_card_free_when_closed(card);
 	return ret;
@@ -2129,7 +2417,9 @@ static void jockey3_disconnect(struct usb_interface *intf)
 
 	/*
 	 * Latch DISCONNECTED first. Every ALSA entry point tests it on the way
-	 * in.
+	 * in, so setting it before anything else is torn down closes the window
+	 * where e.g. jockey3_pcm_hw_params() had already passed its check and
+	 * would go on to resubmit URBs we just killed.
 	 *
 	 * The driver is bound to both interfaces, and either can be unbound
 	 * first: interface 1 goes alone on a sysfs unbind or a usbfs
@@ -2144,7 +2434,14 @@ static void jockey3_disconnect(struct usb_interface *intf)
 	if (chip && !test_and_set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags)) {
 		other = intf == chip->intf0 ? chip->intf1 : chip->intf0;
 
-		jockey3_stop_urbs(chip);
+		/*
+		 * Under rate_mutex, like every other stop and start of the
+		 * rings once the card is registered. Only a PCM parameter
+		 * refinement can hold it here, and only for a moment: a rate
+		 * change runs under the device lock this unbind holds.
+		 */
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
 
 		/*
 		 * Release the other interface here, not from card->private_free:
-- 
2.47.3

