Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272533;
	b=ldg4CqlnPiqYTP2fTPN3MVDupjZ7s+bXWH9UlY0KUROGyoj5y1h2Jlx2jH58imdBry3V
	 E1CveP7aCooieLvNBGhln4yeBX/PiDaVCjZtSGgVxtpx99GVq+/Mhn6vfIlTUYxewrUJw
	 TtWVdMBUB9n8k0qtEp71wV7HYRWNA05Cyeu8m3wDYYa7OLVQVa+QgPfj79LA0F/ge69vl
	 3hiDJshJ1NcnGg+mPNnMMOBto1pG0E7KwSnWUuIOVCNqaq3XsgWb1tBjElq2gPnqjEkxc
	 TT+tTClcTDkS10xWD9TjZGUsFzAOsCXUbwm+srt4fcY+khPM8d7TpppLfsKvouKVy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R8kRdXBtmzl/0aYqQkwrO5ugxUKfkDRTOqz8U+/h66s=;
	b=YNJQ1a7R2GrQG99352/3TiIVkHJFVNr0jbu3tapQ/gXx2dgSi81iQwOJojuv0ngYzWTd
	 tLat6bL80FDxuszuJGEE0YW2pLnyfQapIDn+H7RlzRhdxgwBSD6Uc/D/QmeteOJXxjwCa
	 zYEF3SNYi9ltDiEScn99rjSjUr3hldOWux2WxbFWBrx79HzlvwtDt7o4aApbrPS2vZLBb
	 4hb0TW+oJBmyewK89pQHuCFvY5D3SIABt2iX2Ft72lFK+6iM5B1+0B/NGOBUAWP1FKTjK
	 220QIImhNdkCEWLnt9+YI5O2phShh5TGatHr7LeMzHqdQgRlw+vFLVg/ZmINTOLNwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIRiadgL;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1FD606A322
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIRiadgL
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6798eb0d190so2668804d50.3
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272532; x=1797877332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8kRdXBtmzl/0aYqQkwrO5ugxUKfkDRTOqz8U+/h66s=;
        b=kIRiadgLt1Azbz34a1egB1M1CdCms90nZcVFbBymG8Lqg5eTBnX/eZMnxPIkcxeR4W
         dustdkcMRVkD08oRZiHuOmQolORbDrAm1j1Qv4HNZpvQgZGn1Mgc2iTxNCoU+7BgfDQe
         a1tVFmrlQu9LwfY+ukZ0ewVfoKWJybEF8YwetMzqsOdIziKD3X+APd3S/+6jTK2yJ+u7
         cUBK5pZqVNVAxqFGbwFkd5vpQVoAQmkMxmyUphp3NtHpip3sP70WrlYi19zpcZ3M9i3v
         ak/hW42J/0oXrQ62VlgOJTCjK5eQUd2NM+njqPU2aEzcurc/jpB7bj0J1vci1c1/22lY
         eA0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272532; x=1797877332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R8kRdXBtmzl/0aYqQkwrO5ugxUKfkDRTOqz8U+/h66s=;
        b=b3heG0GyHGMxYZpUAyb6Q4qJoH5noNVo55WdSLoH79Sz1KzcH3+MLiQgMFtRa0wEOz
         mGAEdRQaQmOwXpZ9X+GOCigFEbxLmxNRjdHIQWI97b4fs8BJqHUJzqUuBoS62QikexKi
         h5QSRHY2pkxEc9zcfKjkBqJqP0J+lDvKgWIBmqQ+LOzLjaOjXcJxLZFifbpdmzDU/WcR
         Z0fEmB1pFPeeMOXcjFhUCky62SSibbkAZa9dAmpjzdRlnner1Xm/yyD7/+K82akvD7j1
         vt3pU2R+q15T/GU6fQew3VNMq+L95CzleTwT9XNwWttAqbpUoXWnBPMJ1TMFrYwI94bB
         HgSA==
X-Forwarded-Encrypted: i=1; AL+hErGdYL5OAMddrE8LisWSdkDVVSs5t6DsxzsjyQJKpzK2B7o1NHQBwwhGcI+YjNahn9oNNOBgJJ/Ch/AG4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAMC3Ip1r006C1oCSjofdIXSsVuGY6vuWghEqxLVJfknLIFNwu
	Vf357nYhSNltdi/4sdbHeKJhteF8yJNBarV/PnVUO311mW+CH1fFaP7c
X-Gm-Gg: AZFdTZc6cKfnyNxOEVeGvVYlu2QjARj1tdXrKNUs4T+fSmtVMObW1IeAD3t8ZWfET23
	AAH3Qbzh1/k5/XBVMPEKJfs9FYK1thykG0EhXqk07etW39Ed1iVYLYAU+k1YevDzMtSGXx4/pXp
	AlsHRCH5hFD3a5TQo3/YC4PuybhRkOZFz3GVfG/oHNCtwgwIuj2NkMAugVfO3qf+GlCHhFa9w6W
	aSUhomei6kibvEiJcKBoy6p4FggvHVUXJtY3AX6YO5pKRVmE6peO7q7NhZejQ/PEcbqoKdKk9AG
	JfmOzVCPTpTFpxWZc8vyaThvBZAIn0zxF6plYXLAVG0eH2ZbZitAc+CiyjGn3CF7cQjvbP2TmDy
	y53njMas1JbgIRo8kbYde2yQ7PCq0BgmWqmoAk4yoULN5TBjRfpZMSrY32V0+gulWtyNNeGMNS7
	jA3c6sI54V0mAGDM9kNsA8iI+SKhFS+rLL2gLiFFyQzHgjZzNsgDHXLnFjaZf1ncwIaQeGyDPl8
	DsXNuzAcurslSHRRC/RXzUaxI7syjbPmAglBMgMxN1SF3JuRAhp9x05Bs1Ub/Rka/S5Jy8xvAbX
	bfCbKlB0n84D+IcurGj8H3NwAVD1b/4qC7DPM6reY3Q/Z3qCemujO1W7aUOkUPDu76XcmdKs4g7
	eMvWco/camhiFIiwLTvfI5e2gOlXQTY0uf00uT24OYRAovvOElOgKq5MftE8uHDcqRhGHaHtlPO
	PhRpP+x1Zn
X-Received: by 2002:a05:690e:1688:b0:67d:e460:789c with SMTP id 956f58d0204a3-68067e2ab9bmr2615344d50.88.1797272531656;
        Mon, 14 Dec 2026 10:22:11 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:11 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 09/13] ALSA: jockey3: Add sample rate switching
Date: Mon, 14 Dec 2026 14:20:55 -0400
Message-ID: <20261214182100.412414-10-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214182100.412414-1-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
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
.hw_free. While one direction holds a rate, .open constrains the other
direction to it and .hw_params refuses a different one.

rate_mutex is added here as the outermost lock. It protects the current
rate and serializes every stop and start of the URB rings once the card
is registered. The "Locking" comment now shows the hierarchy.

.hw_params does not wait for the streams to come back after the change.
A direction that stays silent is reported by the stall check within two
seconds.

Programming a rate calls usb_set_interface(), so .hw_params takes the
USB device lock around it. The comment there explains where the lock
has to sit relative to rate_mutex.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 316 +++++++++++++++++++++++++++++++++---
 1 file changed, 297 insertions(+), 19 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 9abe6654fa87f..d798a91586541 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -90,6 +90,9 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * callbacks therefore only toggle whether a URB's payload is filled from (or
  * copied to) an ALSA buffer.
  *
+ * A sample-rate change requires tearing the URBs down, reprogramming the
+ * device over EP0, and starting them again; see jockey3_pcm_change_rate().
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
@@ -134,9 +137,24 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 /**
  * DOC: Locking
  *
- * There are three locks, all IRQ-safe leaf spinlocks: playback.lock,
- * capture.lock and midi_lock. They are never nested inside one another;
- * anything that needs more than one takes them in sequence, not nested.
+ * The lock hierarchy is::
+ *
+ *     rate_mutex                     process context only, outermost
+ *       |- playback.lock             IRQ-safe leaf
+ *       |- capture.lock              IRQ-safe leaf
+ *       `- midi_lock                 IRQ-safe leaf
+ *
+ * The three leaf spinlocks are never nested inside one another; anything that
+ * needs more than one takes them in sequence, not nested. rate_mutex is never
+ * taken from atomic context.
+ *
+ * rate_mutex covers the hardware rate and every stop and start of the URB
+ * rings once the card is registered. jockey3_pcm_hw_params() takes the USB
+ * device lock outside it; see there.
+ *
+ * jockey3_stall_work() takes the leaf spinlocks and the ALSA stream lock but
+ * never rate_mutex, which is what lets jockey3_stop_urbs() wait for it with
+ * the mutex held.
  *
  * Against the ALSA core the order is::
  *
@@ -200,6 +218,10 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * @dma_off: byte offset into runtime->dma_area, i.e. the hardware pointer; @lock
  * @period_off: bytes accumulated towards the current period; @lock
  * @running: stream is triggered and its payload should be filled; @lock
+ * @rate_committed: this direction has had a rate accepted by
+ *	jockey3_pcm_hw_params() and not yet released by jockey3_pcm_hw_free();
+ *	@lock. See jockey3_rate_committed_streams() for why the rate interlock
+ *	keys off this rather than off @running or off @substream.
  * @callbacks_active: number of URB completions currently inside the "safe zone"
  *	where they may still touch @substream or runtime->dma_area; @lock. The
  *	last one out wakes @drain_wait. A count rather than a flag because there
@@ -238,6 +260,7 @@ struct jockey3_pcm_urb_stream {
 	unsigned int dma_off;
 	unsigned int period_off;
 	bool running;
+	bool rate_committed;
 	unsigned int callbacks_active;
 	wait_queue_head_t drain_wait;
 	bool stopping;
@@ -259,7 +282,10 @@ struct jockey3_pcm_urb_stream {
  * @intf0: interface 0, which the driver is bound to; read-only after probe
  * @intf1: interface 1, claimed explicitly because it owns EP 0x86
  * @pcm: the PCM device; read-only after probe
+ * @rate_mutex: serializes sample-rate changes and the URB stop/start that goes
+ *	with them; process context only, outermost lock
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
+ * @current_rate: sample rate the hardware is programmed to; @rate_mutex
  * @dev_idx: card slot held in jockey3_devices_used
  * @stall_work: checks once a second that both directions complete URBs; see
  *	jockey3_stall_work(). Scheduled by jockey3_start_urbs() and cancelled by
@@ -278,7 +304,9 @@ struct jockey3_chip {
 	struct usb_interface *intf0;
 	struct usb_interface *intf1;
 	struct snd_pcm *pcm;
+	struct mutex rate_mutex;	/* serializes rate changes; outermost lock */
 	unsigned long flags;
+	unsigned int current_rate;
 	unsigned int dev_idx;
 	struct delayed_work stall_work;
 
@@ -353,6 +381,71 @@ static inline struct jockey3_pcm_urb_stream *jockey3_get_pcm_urb_stream(struct j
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
+ * How many directions currently hold the hardware rate, i.e. have had a rate
+ * accepted by jockey3_pcm_hw_params() and not yet released by
+ * jockey3_pcm_hw_free(). The device has a single rate for both directions, so
+ * this is what the open-time constraint and the hw_params interlock key off.
+ *
+ * Deliberately not a count of *running* streams: .trigger is what sets
+ * @running, so a stream that is open, has its rate fixed and is merely waiting
+ * to be started would not be counted, and the other direction could reprogram
+ * the hardware underneath it -- it would then play or record at the wrong
+ * speed.
+ *
+ * Equally deliberately not a count of *open* streams: a full-duplex
+ * application opens both directions before calling hw_params on either, and
+ * counting opens would pin the second one to whatever rate the device happens
+ * to be sitting at, refusing an otherwise legal rate change.
+ *
+ * One consequence is worth knowing: the constraint jockey3_pcm_open() applies
+ * is permanent for that substream's runtime, while a commitment is not, so a
+ * stream that opened while the other direction held a rate stays pinned to it
+ * even after that direction closes. That is inherent to a device with a single
+ * rate for both directions, and is the safe side of the trade.
+ */
+static int jockey3_rate_committed_streams(struct jockey3_chip *chip)
+{
+	int committed = 0;
+
+	scoped_guard(spinlock_irqsave, &chip->capture.lock) {
+		if (chip->capture.rate_committed)
+			committed++;
+	}
+
+	scoped_guard(spinlock_irqsave, &chip->playback.lock) {
+		if (chip->playback.rate_committed)
+			committed++;
+	}
+
+	return committed;
+}
+
 static bool jockey3_process_out_packet(struct jockey3_chip *chip, u8 *urb_buf)
 {
 	struct snd_pcm_substream *substream = chip->playback.substream;
@@ -1071,7 +1164,8 @@ static void jockey3_stop_urbs(struct jockey3_chip *chip)
 	/*
 	 * First, so that no tick reads a ring stopped on purpose as stalled.
 	 * Waiting for a running tick is safe here: it takes the stream
-	 * spinlocks and the ALSA stream lock, and no caller holds either.
+	 * spinlocks and the ALSA stream lock, and no caller holds either. It
+	 * never takes rate_mutex, which most callers do hold.
 	 */
 	cancel_delayed_work_sync(&chip->stall_work);
 
@@ -1313,6 +1407,9 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
 	 * device's power-on default. The write evidently does more than set a
 	 * frequency; no vendor initialization omits it. See
 	 * re/usb/init_timing_comparison.md.
+	 *
+	 * Callers that want to avoid a redundant rate change already check
+	 * against chip->current_rate before getting here.
 	 */
 	dev_dbg(&chip->intf0->dev, "Setting hardware rate: %u Hz\n", rate);
 	ret = ploytec_set_rate(chip->intf0, rate, cold_init);
@@ -1341,14 +1438,17 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
 				 SNDRV_PCM_INFO_BATCH |		\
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
@@ -1371,7 +1471,7 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
 	.formats		= SNDRV_PCM_FMTBIT_S24_3LE,
 	.rates			= JOCKEY3_PCM_RATES,
 	.rate_min		= 44100,
-	.rate_max		= 44100,
+	.rate_max		= 96000,
 	.channels_min		= 6,
 	.channels_max		= 6,
 	.buffer_bytes_max	= 1024 * 1024,
@@ -1408,6 +1508,26 @@ static int jockey3_pcm_open(struct snd_pcm_substream *substream)
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * Rate constraints under rate_mutex, which also excludes a concurrent
+	 * rate change in jockey3_pcm_hw_params(). Re-check for disconnect here:
+	 * the check above raced with anything that happened while we were not
+	 * holding the mutex.
+	 */
+	scoped_guard(mutex, &chip->rate_mutex) {
+		if (jockey3_is_disconnected(chip))
+			return -ENODEV;
+
+		if (jockey3_rate_committed_streams(chip) > 0) {
+			/* Force the new stream to match the existing hardware rate */
+			ret = snd_pcm_hw_constraint_single(runtime,
+							   SNDRV_PCM_HW_PARAM_RATE,
+							   chip->current_rate);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
 	/* Substream registration under spinlock to ensure memory consistency to the ISR*/
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		urb_stream->substream = substream;
@@ -1434,13 +1554,17 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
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
 		WRITE_ONCE(urb_stream->n_shift, ilog2(default_n));
 		WRITE_ONCE(urb_stream->n_pkts, default_n);
@@ -1510,7 +1634,14 @@ static int jockey3_pcm_prepare(struct snd_pcm_substream *substream)
 
 /*
  * Called by the ALSA core with the substream stream lock held and interrupts
- * disabled, so this callback must never sleep.
+ * disabled, so this callback must never sleep. In particular it must not wait
+ * for a rate change or a device reset: a URB completion can re-enter here via
+ * snd_pcm_period_elapsed() -> snd_pcm_stop_xrun(), and blocking would then
+ * stall the very rate change it is waiting on.
+ *
+ * Serialization against a concurrent rate change is provided by rate_mutex in
+ * the sleepable callbacks instead; the ALSA state machine guarantees .prepare
+ * runs before TRIGGER_START and after every XRUN.
  *
  * Lock order here is snd_pcm_stream_lock -> urb_stream->lock, which is why the
  * URB callbacks drop urb_stream->lock before calling snd_pcm_period_elapsed().
@@ -1597,6 +1728,10 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
  * own next resubmission, so the ring turns over onto it within at most
  * JOCKEY3_N_URBS completions. Until it has, jockey3_capture_callback() takes no
  * more than the new N packets from each URB.
+ *
+ * Called unconditionally on every hw_params(), including when the rate is
+ * unchanged and the URB ring is never touched: N is a per-open, per-period
+ * property, independent of whether a rate change happens to be in progress.
  */
 static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_substream *substream,
 			      struct snd_pcm_hw_params *hw_params)
@@ -1621,16 +1756,131 @@ static void jockey3_pcm_set_n(struct jockey3_chip *chip, struct snd_pcm_substrea
 		is_playback ? "playback" : "capture", 1U << n_shift, period_bytes);
 }
 
+/**
+ * jockey3_pcm_change_rate() - reprogram the hardware rate for hw_params()
+ * @chip: driver state
+ * @substream: the substream asking for the rate
+ * @rate: the requested rate in Hz
+ *
+ * Stops the URBs, programs the rate and starts them again, unless the hardware
+ * is at @rate already. Nothing here waits for the streams to come back: a ring
+ * that stays silent afterwards is reported by jockey3_stall_work().
+ *
+ * Call with the USB device lock held; see the call site for why.
+ *
+ * Return: 0 on success or if the rate already matched, %-EBUSY if the other
+ * direction holds a different rate, %-ENODEV if the device is gone, or the
+ * error from programming the rate or from restarting the URBs.
+ */
+static int jockey3_pcm_change_rate(struct jockey3_chip *chip,
+				   struct snd_pcm_substream *substream,
+				   unsigned int rate)
+{
+	int ret;
+
+	/* Held across the whole stop/set-rate/start sequence; see DOC: Locking */
+	guard(mutex)(&chip->rate_mutex);
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	/*
+	 * Drop this direction's own claim on the rate before counting:
+	 * an application is free to hw_free and run hw_params again at
+	 * a different rate, and its previous commitment must not be
+	 * what blocks it. Cleared inside rate_mutex, so the other
+	 * direction cannot observe the gap and reprogram the hardware.
+	 */
+	jockey3_set_rate_committed(chip, substream->stream, false);
+
+	if (chip->current_rate == rate) {
+		dev_dbg(&chip->intf0->dev, "Rate already set to %u, skipping change\n",
+			rate);
+		jockey3_set_rate_committed(chip, substream->stream, true);
+		return 0;
+	}
+
+	/*
+	 * The other direction already holds the rate. The ALSA core
+	 * should have enforced the constraint from jockey3_pcm_open(),
+	 * so this is a backstop -- but it is also the only check that
+	 * covers a stream which opened while the device was idle and
+	 * only now asks for a rate the other direction has since fixed.
+	 */
+	if (jockey3_rate_committed_streams(chip) > 0) {
+		dev_dbg(&chip->intf0->dev,
+			"Cannot change rate to %u while the other stream holds %u\n",
+			rate, chip->current_rate);
+		return -EBUSY;
+	}
+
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
+	jockey3_set_rate_committed(chip, substream->stream, true);
+
+	return jockey3_start_urbs(chip);
+}
+
 static int jockey3_pcm_hw_params(struct snd_pcm_substream *substream,
 				 struct snd_pcm_hw_params *hw_params)
 {
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
+	unsigned int rate = params_rate(hw_params);
+
+	dev_dbg(&chip->intf0->dev, "PCM hw_params rate %u, rate_committed_streams %d\n",
+		rate, jockey3_rate_committed_streams(chip));
 
 	if (jockey3_is_disconnected(chip))
 		return -ENODEV;
 
+	/* Independent of rate and of whether it changes; see jockey3_pcm_set_n() */
 	jockey3_pcm_set_n(chip, substream, hw_params);
 
+	/*
+	 * Programming a rate calls usb_set_interface(), which the USB core
+	 * serializes against usb_disconnect() with the device lock and nothing
+	 * else; both reach remove_intf_ep_devs(), whose only guard is the
+	 * unlocked bitfield intf->ep_devs_created.
+	 *
+	 * The lock cannot move down into ploytec_initialize_device(): that also
+	 * runs from callbacks the USB core makes with the lock already held,
+	 * and it is not recursive. It goes outside rate_mutex, which is the
+	 * order those callbacks take the two in.
+	 */
+	guard(device)(&chip->dev->dev);
+
+	return jockey3_pcm_change_rate(chip, substream, rate);
+}
+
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
 
@@ -1638,6 +1888,7 @@ static const struct snd_pcm_ops jockey3_pcm_ops = {
 	.open = jockey3_pcm_open,
 	.close = jockey3_pcm_close,
 	.hw_params = jockey3_pcm_hw_params,
+	.hw_free = jockey3_pcm_hw_free,
 	.prepare = jockey3_pcm_prepare,
 	.trigger = jockey3_pcm_trigger,
 	.sync_stop = jockey3_pcm_sync_stop,
@@ -1668,6 +1919,12 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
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
@@ -1695,6 +1952,9 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
 		 (fw_version >> 4) & 0x0F, fw_version & 0x0F);
 
 	rate = 44100;	// default sample rate at power-on
+	scoped_guard(mutex, &chip->rate_mutex)
+		jockey3_set_current_rate(chip, rate);
+
 	ret = jockey3_set_rate(chip, rate, true);
 	if (ret < 0)
 		return ret;
@@ -1745,6 +2005,8 @@ static void jockey3_free_resources(struct jockey3_chip *chip)
 	usb_free_urb(chip->midi_in_urb);
 	kfree(chip->midi_in_buf);
 
+	mutex_destroy(&chip->rate_mutex);
+
 	jockey3_release_slot(chip->dev_idx);
 
 	/* Last, reversing jockey3_probe(): everything above may read these. */
@@ -2003,6 +2265,7 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	spin_lock_init(&chip->midi_lock);
 	spin_lock_init(&chip->playback.lock);
 	spin_lock_init(&chip->capture.lock);
+	mutex_init(&chip->rate_mutex);
 
 	init_usb_anchor(&chip->playback.anchor);
 	init_usb_anchor(&chip->capture.anchor);
@@ -2010,8 +2273,13 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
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
@@ -2086,7 +2354,8 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	usb_set_intfdata(intf, NULL);
 	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
-	jockey3_stop_urbs(chip);
+	scoped_guard(mutex, &chip->rate_mutex)
+		jockey3_stop_urbs(chip);
 	usb_driver_release_interface(&jockey3_driver, intf1);
 	snd_card_free_when_closed(card);
 	return ret;
@@ -2104,7 +2373,9 @@ static void jockey3_disconnect(struct usb_interface *intf)
 
 	/*
 	 * Latch DISCONNECTED first. Every ALSA entry point tests it on the way
-	 * in.
+	 * in, so setting it before anything else is torn down closes the window
+	 * where e.g. jockey3_pcm_hw_params() had already passed its check and
+	 * would go on to resubmit URBs we just killed.
 	 *
 	 * The driver is bound to both interfaces, and either can be unbound
 	 * first: interface 1 goes alone on a sysfs unbind or a usbfs
@@ -2119,7 +2390,14 @@ static void jockey3_disconnect(struct usb_interface *intf)
 	if (chip && !test_and_set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags)) {
 		other = intf == chip->intf0 ? chip->intf1 : chip->intf0;
 
-		jockey3_stop_urbs(chip);
+		/*
+		 * Under rate_mutex, like every other stop and start of the
+		 * rings once the card is registered. A PCM open is all that can
+		 * hold it here: a rate change runs under the device lock this
+		 * unbind holds.
+		 */
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
 
 		/*
 		 * Release the other interface here, not from card->private_free:
-- 
2.47.3

