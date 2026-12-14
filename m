Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272525;
	b=O8aiNZgcdVG/S1foH38CbkIw5fOBNL9ivKGJyWqDkbAc2qdpdF+GuAA0nJ3y214Fyc9U
	 jpplZe9AlefbZnklCbeRk2gy5fb9J9YqW5XSn9lADSukkRyHW/QYGnGBrN01nXJr7td1r
	 y9yyIP0Nkndq2Wh74LKOwZDjILdCCf4ilozZCdobvF1KtnpnDoL1LT8dAQpSSTzqmLUVf
	 z/LE+GGE1xbTEXsBDkyfZX2PdQEsgoTLR65627jDVkDVSepRnu6S+y8Q8eLD1Gpq5s4Np
	 taXzfvcAovOKihqh/0C5rWa5eRiqiNms+9+VWh+s9E52bR+0sBWLkrCDVh7h080k3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFqsRX0sI1kWdt0OJbZx8pNg6CYysKBau1renkSynxs=;
	b=HiZ+uWjHcyGcycfnm/zU7rmaJvGjJJenJW7tHq8paQ7w6wxqdDyvsj2OUwFeMMwOyNR9
	 AX3z04VdApHZy3ED+32lTfwk0Z4hWrlksyXR88oiAiG0sMnBxco887QcQB26yFjF5d3L7
	 ku7OTUJWqeUtwAJdf15HuOPEruw5TJSdJKl4Ipmy7wkMYVv5eTOSpeyvWtYiWdXaoLW0s
	 wY9wfN+54IPucGmCZGVAtT52SFkU0LkPmOHs+qinW8M3Mhx/Ub4zz075u1ERE8egDZ0A1
	 qLVTmqTLGARtVUy3m6TlORPfLr0+BC0lNxkwxLVs38iopRRQAJ6evCEffCl9v8ES+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZX9g9Cp;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A57606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZX9g9Cp
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db763cec7so2964602d50.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272524; x=1797877324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFqsRX0sI1kWdt0OJbZx8pNg6CYysKBau1renkSynxs=;
        b=GZX9g9CpmsN2cjz2NAshb/KPKC5MnQLDOb3lWubSWr0ZFyqi1cOkgIwvbPccKIrSvn
         fvcMfACbq8BrIyTIgsscYmkll0waK0B/FzWX6NWqgk+i34jB3a9rvFjYoZ9f8bEpP/jW
         9u01wexhHVEkfjzKUDkN5iI5kK8yGSXybBHkvT4ceL9I3970QrFDTA3x1vlGTRkUWAXM
         KUHnxREuP5zjCb64qXDJtI5mqZ3r16qD6eNEIE4sZ2kvnay0hHVbrGTLsR+sClIeuLkd
         4kVFhipgtz/izjmRqWdWhNFuGskEupLjSB1ECfc/3+TRafznFVsxPW+5Il0Xg5giDXFc
         k92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272524; x=1797877324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFqsRX0sI1kWdt0OJbZx8pNg6CYysKBau1renkSynxs=;
        b=x8pZBftimBDpqjPT3u7V97+tFJs0fd69bcCLUuaEBIBk5vAo/P3DaFZO+hqxd/ldda
         xF0uQ0QVd230d4kq6X6z1p0erSVdb8C44pbJWHWWTyBtcQvy681l5k23MIpoQ9OQCypy
         FXKjZiQOdghHzwyL+E3G6dmChT0g5AJBRxm3IXek44YCbnC4vgWAeysqnPnd8+YWOYiY
         dCR6+3gyTDdNN05VdF6yD3L9QNn84/cIgiYO8UfxQrERLItYHveOQHE5DEV48gNB5Alj
         WyRtKcW5Z75wfSSWGGNlC3uLwzEfECbGO8e323asH5PgZtNnEoctw7DKqPmaJV/cuiFh
         /xQQ==
X-Forwarded-Encrypted: i=1; AL+hErGgbySuiXL552L6bmOGdzn7rqhnkz/psCp0pj1tpko4SersNrDfILvOTRPbOqNsC2INdQorPnfGNuGHnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGynNAtFiAJqscGVql0T0VuW5nEjbaIJ5ui7TtCpVP/RN9VXIIe
	hTXgKKoJNIoo4Turc++he58Urc/OjFnj8JBGhV1j+loQ25eGjmpjbPIy
X-Gm-Gg: AZFdTZfOqx7bXc9cGPJqq/jJlWqQJHqem3K/kk21/Nx/E98eXB/z4cUqZyYxc6aBR/u
	pkJleI2ROUjOBQfs6TnkVRl0dlRvqkTl8r010+s+QfgynHjCW3tCja/mhUOde+kNGSwq7vKTcWR
	3kGMfagvI7TCHwC1cle8xucfA+R73EQ4XXVqdN5JIzYwSdPYqgZjsFSRpNw2O4t2Ljz17/rwHNi
	LliqagHdEBlolv8AuuavPxHP1J2jmX2vwKohKgwwvzHW/LO8rb7cz/73qpRaYPU4WydYsHMq0Xz
	kymaOih6m43A3TX/MApmz3Dk/6g75ueCYO57m0ueZLo5a03P7Eppd8Nr4fTNdwl68oWtYASemNN
	F/oWV6gRduwUf/4uVWUZzOJYieGjZHg7nj6KEy/NcmDg7MA3msosBocvQV8vk1h8Y9N0wHt5uuV
	eDQDcnbZnBwBaU446iTIyelwQibmZgwpJZMI+pL6WOV0pChfVp0HvNOcCkxBgmtbrxe67hytDZt
	XRDrQzuhjaEy40VAGhOz2BwHfSXLExEksMi9tBg7VNUjC3qpsDtliNKttShyISZxAjuaWWuJval
	EnUZzmkMIQ7DtLGrwC6D2utD12ZrYOspS2T885KF6MXR2TFUfPsjDJx7RHY06jDNXOnCVWogcXm
	Git0hTrB893j4XmZNB2KU0xZw41HzjvFlodaYSS+urHPIwapThjc5ZZ6ErDCRdw==
X-Received: by 2002:a05:690e:1306:b0:67d:adb1:f160 with SMTP id 956f58d0204a3-680642488edmr2518480d50.12.1797272524151;
        Mon, 14 Dec 2026 10:22:04 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:03 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 08/13] ALSA: jockey3: Report a stalled stream
Date: Mon, 14 Dec 2026 14:20:54 -0400
Message-ID: <20261214182100.412414-9-fvdpol@gmail.com>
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

The URBs run for as long as the device is bound, and every error path in
the driver hangs off a URB completion. A device that stops completing
URBs is therefore not noticed by anything. A playback stream in that
state does not even get an xrun, because the hardware pointer stops
advancing, and the application waits until the ALSA core times out.

Add a delayed work item that checks once a second that each direction
has completed at least one URB with data. When a direction has not:

 - the stall is logged once;
 - a running substream gets an xrun;
 - .prepare returns -EIO until URBs complete again or the ring is
   restarted.

The check only reports. It does not restart the ring or reset the
device.

jockey3_start_urbs() schedules the work and jockey3_stop_urbs() cancels
it and waits for it, so it never sees a ring that was stopped on
purpose.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 137 ++++++++++++++++++++++++++++++++++--
 1 file changed, 132 insertions(+), 5 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index f4563a824775c..9abe6654fa87f 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -18,6 +18,7 @@
 #include <linux/log2.h>
 #include <linux/mutex.h>
 #include <linux/wait.h>
+#include <linux/workqueue.h>
 #include <linux/cleanup.h>
 #include <sound/core.h>
 #include <sound/initval.h>
@@ -88,6 +89,10 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * carries MIDI OUT, and the device expects a continuous packet stream. The PCM
  * callbacks therefore only toggle whether a URB's payload is filled from (or
  * copied to) an ALSA buffer.
+ *
+ * For the same reason a direction that stops completing URBs is a fault
+ * whenever it happens. jockey3_stall_work() looks for that once a second and
+ * reports it. It does not try to bring the device back.
  */
 
 /**
@@ -180,6 +185,9 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 /* Consecutive URB transport errors tolerated before a direction is given up on */
 #define JOCKEY3_MAX_URB_ERRORS 8
 
+/* How often jockey3_stall_work() checks that each direction completed URBs */
+#define JOCKEY3_STALL_POLL_MS 1000
+
 /**
  * struct jockey3_pcm_urb_stream - per-direction PCM streaming state
  * @substream: the open ALSA substream, or NULL; @lock
@@ -206,6 +214,13 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
  *	jockey3_start_urbs(). Once it reaches the limit the direction has given
  *	up: no URB of it is resubmitted, successful or not, until the next start.
+ * @completions: URBs completed with data; @lock. Wraps, and is only ever
+ *	compared with @completions_seen.
+ * @completions_seen: @completions at the last jockey3_stall_work() tick, or at
+ *	the last jockey3_start_urbs(); @lock
+ * @stalled: the last tick found no completion since the one before; @lock.
+ *	Cleared by a tick that finds one, and by jockey3_start_urbs().
+ *	jockey3_pcm_prepare() fails while it is set.
  * @n_shift: log2 of the Ploytec packets per URB ("N") the next resubmission
  *	will carry, in [0, 3]; @lock. Set by jockey3_pcm_hw_params() from the
  *	period size and reset to the default by jockey3_pcm_close(), so an idle
@@ -227,6 +242,9 @@ struct jockey3_pcm_urb_stream {
 	wait_queue_head_t drain_wait;
 	bool stopping;
 	unsigned int consec_errors;
+	unsigned int completions;
+	unsigned int completions_seen;
+	bool stalled;
 	u8 n_shift;
 	u8 n_pkts;
 };
@@ -243,6 +261,9 @@ struct jockey3_pcm_urb_stream {
  * @pcm: the PCM device; read-only after probe
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
  * @dev_idx: card slot held in jockey3_devices_used
+ * @stall_work: checks once a second that both directions complete URBs; see
+ *	jockey3_stall_work(). Scheduled by jockey3_start_urbs() and cancelled by
+ *	jockey3_stop_urbs(), so it runs exactly while the URBs are meant to flow.
  * @midi_in_urb: the single MIDI IN URB; not anchored, killed directly
  * @midi_in_buf: transfer buffer for @midi_in_urb
  * @midi_lock: protects the MIDI fields; IRQ-safe leaf
@@ -259,6 +280,7 @@ struct jockey3_chip {
 	struct snd_pcm *pcm;
 	unsigned long flags;
 	unsigned int dev_idx;
+	struct delayed_work stall_work;
 
 	/* MIDI Path */
 	struct urb *midi_in_urb;
@@ -685,8 +707,10 @@ static void jockey3_capture_callback(struct urb *urb)
 
 	/* Step 1: Safely fetch the pointer and join the safe zone */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
-		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
 			urb_stream->consec_errors = 0;
+			urb_stream->completions++;
+		}
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
@@ -825,8 +849,10 @@ static void jockey3_playback_callback(struct urb *urb)
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		submit_pkts = urb_stream->n_pkts;
 
-		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
 			urb_stream->consec_errors = 0;
+			urb_stream->completions++;
+		}
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
@@ -951,6 +977,85 @@ static void jockey3_midi_in_callback(struct urb *urb)
 		jockey3_resubmit_failed(chip, ret, "MIDI IN");
 }
 
+/**
+ * jockey3_stall_check() - one direction's share of a jockey3_stall_work() tick
+ * @chip: driver state
+ * @urb_stream: the direction to check
+ * @type: direction name, for the log messages
+ *
+ * A direction is stalled when a whole tick has passed without one URB
+ * completing with data. A URB that failed, or a capture URB too short to hold
+ * a packet, does not count: a device that fails every transfer still completes
+ * URBs.
+ *
+ * The stall is logged once and a running substream gets an xrun.
+ * jockey3_pcm_prepare() then fails for as long as the stall lasts, because
+ * nothing in the driver brings the device back and a stream must not be
+ * started into it.
+ *
+ * A direction that gave up after JOCKEY3_MAX_URB_ERRORS is marked stalled as
+ * well, but jockey3_urb_error_give_up() has logged and reported that already.
+ * It is also what an unplug looks like until the hub notices it.
+ */
+static void jockey3_stall_check(struct jockey3_chip *chip,
+				struct jockey3_pcm_urb_stream *urb_stream, const char *type)
+{
+	bool stalled, was_stalled, gave_up;
+
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		gave_up = urb_stream->consec_errors >= JOCKEY3_MAX_URB_ERRORS;
+		was_stalled = urb_stream->stalled;
+		stalled = urb_stream->completions == urb_stream->completions_seen;
+		urb_stream->completions_seen = urb_stream->completions;
+		urb_stream->stalled = stalled;
+	}
+
+	if (stalled == was_stalled || (stalled && gave_up))
+		return;
+
+	if (!stalled) {
+		dev_info(&chip->intf0->dev, "%s stream is completing URBs again\n", type);
+		return;
+	}
+
+	dev_err(&chip->intf0->dev,
+		"%s stream stalled: no URB completed for at least %u ms\n",
+		type, JOCKEY3_STALL_POLL_MS);
+	jockey3_report_xrun(urb_stream);
+}
+
+/**
+ * jockey3_stall_work() - look for a direction that stopped completing URBs
+ * @work: the chip's stall_work
+ *
+ * Every error path in this driver hangs off a URB completion, so a device
+ * that simply stops completing URBs is invisible to all of them. A playback
+ * stream in that state does not even produce an xrun, because the hardware
+ * pointer stops advancing. The URBs run for as long as the device is bound,
+ * so this does too: there is no state in which "no completions" is
+ * legitimate.
+ *
+ * Detection only. See jockey3_stall_check() for what a stall leads to.
+ */
+static void jockey3_stall_work(struct work_struct *work)
+{
+	struct jockey3_chip *chip = container_of(to_delayed_work(work),
+						 struct jockey3_chip, stall_work);
+
+	/*
+	 * usb_disconnect() marks the device before it unbinds the interfaces.
+	 * In that window a stall is the device leaving, and
+	 * jockey3_disconnect() is on its way.
+	 */
+	if (chip->dev->state == USB_STATE_NOTATTACHED)
+		return;
+
+	jockey3_stall_check(chip, &chip->playback, "Playback");
+	jockey3_stall_check(chip, &chip->capture, "Capture");
+
+	schedule_delayed_work(&chip->stall_work, msecs_to_jiffies(JOCKEY3_STALL_POLL_MS));
+}
+
 /**
  * jockey3_stop_urbs() - stop all PCM and MIDI URBs
  * @chip: driver state
@@ -963,6 +1068,13 @@ static void jockey3_stop_urbs(struct jockey3_chip *chip)
 {
 	dev_dbg(&chip->intf0->dev, "Stopping all URBs\n");
 
+	/*
+	 * First, so that no tick reads a ring stopped on purpose as stalled.
+	 * Waiting for a running tick is safe here: it takes the stream
+	 * spinlocks and the ALSA stream lock, and no caller holds either.
+	 */
+	cancel_delayed_work_sync(&chip->stall_work);
+
 	/*
 	 * Fence the completion handlers before killing anything. Each 'stopping'
 	 * store pairs with the test the matching handler makes while holding the
@@ -1069,10 +1181,14 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
 	scoped_guard(spinlock_irqsave, &chip->playback.lock) {
 		chip->playback.stopping = false;
 		chip->playback.consec_errors = 0;
+		chip->playback.completions_seen = chip->playback.completions;
+		chip->playback.stalled = false;
 	}
 	scoped_guard(spinlock_irqsave, &chip->capture.lock) {
 		chip->capture.stopping = false;
 		chip->capture.consec_errors = 0;
+		chip->capture.completions_seen = chip->capture.completions;
+		chip->capture.stalled = false;
 	}
 	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
 		chip->midi_stopping = false;
@@ -1144,6 +1260,12 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
 				n_playback, JOCKEY3_N_URBS, n_capture, JOCKEY3_N_URBS);
 	}
 
+	/*
+	 * Whatever first_err is. A ring that did not come up at all completes
+	 * nothing, and that is the state the check exists to report.
+	 */
+	schedule_delayed_work(&chip->stall_work, msecs_to_jiffies(JOCKEY3_STALL_POLL_MS));
+
 	return first_err;
 }
 
@@ -1376,6 +1498,10 @@ static int jockey3_pcm_prepare(struct snd_pcm_substream *substream)
 		return -ENODEV;
 
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		/* Nothing would move its data; see jockey3_stall_check() */
+		if (urb_stream->stalled)
+			return -EIO;
+
 		urb_stream->dma_off = 0;
 		urb_stream->period_off = 0;
 	}
@@ -1903,6 +2029,7 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	chip->playback.n_pkts = JOCKEY3_PLAYBACK_N;
 	chip->capture.n_shift = ilog2(JOCKEY3_CAPTURE_N);
 	chip->capture.n_pkts = JOCKEY3_CAPTURE_N;
+	INIT_DELAYED_WORK(&chip->stall_work, jockey3_stall_work);
 
 	ret = jockey3_init_midi_urb(chip);
 	if (ret < 0)
@@ -1945,9 +2072,9 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	/*
 	 * Same order as jockey3_disconnect(): latch DISCONNECTED, kill the URBs,
 	 * and only then let go of interface 1 and the card. All of it is safe on
-	 * a half-built chip -- the locks and anchors are initialized above with
-	 * no failure point between, and everything jockey3_free_resources()
-	 * touches is NULL until it is allocated.
+	 * a half-built chip -- the locks, anchors and work item are initialized
+	 * above with no failure point between, and everything
+	 * jockey3_free_resources() touches is NULL until it is allocated.
 	 *
 	 * snd_card_free_when_closed() rather than snd_card_free(), as in
 	 * jockey3_disconnect(); see DOC: Resource lifetime.
-- 
2.47.3

