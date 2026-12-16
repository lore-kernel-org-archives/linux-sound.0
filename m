Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390783;
	b=yFHMtpRyqW9P1q7V0Qp9krqfFSEAto32rUD1VGMjIz7Rvc6b2lAiRLtJXNd/WrxFr3bF
	 dKjmuBMBNG2LXXfMEmIgyN6mEnP8OjkuLzUwCaeGxoCI043Q8ZfvTYG5BCEbTtFIWdEuM
	 IMhNkFim4iaoEzE8J9yhshGIofGqyzglVG936B5z4VhL1iKhgyEG59cMsm5hvF/CCxMq4
	 HTq5N463g2LlFEa+PpTX2B2MHMXegX/u7nWY7npcu8sjx/gRn/mCulP5xw4ASEtHM7beS
	 wlwWGadjHENWkRDYE8qxNvxlfXOP3A2fxj6qhLsBCwYiJ8iNICTOz8bNbEommMZ/mRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TeKJS6UDsK/7lrLFMqjVE9TesDNvzcGidMbcaTHWxbU=;
	b=yZVzqUgK2XYlI61lgE3u1I5+6jz9uduHgKK0FPC04muPtS4LedZPMFVhURWla5nmkpVA
	 ISMgIwf6auEwCX6M6NsZPostQBG+x99iIPvuVTfajTJ1MtKEfwJgVeAm9q/wbVnZGJM9Z
	 VcQtI7eUqnuAewlFhHUu0UajjVMSckrTzgQxib16MWkhU/qpNkCYDbrjt6nt552rLUhxx
	 NtHp1e7rban6k33e1+Lp37IpELLBWINFaxTDewD/4IOomg+uASkwLpCFddFawF1dwStE4
	 oA2SosLGv6Z352nfmGUcTXu51uWGEcfbDzhNZQF5TgYkeAL0/FIETYKWx7Mu4lTXB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdSIFA4Y;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA68606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA68606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdSIFA4Y
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b30cbfa628so11579097b3.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390781; x=1797995581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeKJS6UDsK/7lrLFMqjVE9TesDNvzcGidMbcaTHWxbU=;
        b=MdSIFA4YB+A5/c4xkkZrZZl3qmhuwcmOSvyZC+vCPuOV2oNLv0j4OZx6pqyyZTVOWq
         97IR9/WxRSm7qpnTradudfznEacgKrTuLIRvN/FOs9d5pmeXX82top7bQTwPmdP7XEuQ
         4yNMgMiEKM7YshCVBb1BksaXQPmx8emJ6Ai218/a8P8K/VdddKW3sNKKR4VICQkn+923
         atAFRz+y4CneTEdnVQPQUSU9dkRoELmFZzSvA9gSBycKpmnJsr6ljQS1yyRSCpncaEPM
         1xlvE8JIjjd8K9Te71LLHgg3DfAhc/c6AU3Zzz526fhFSKcWx7iB1saCADf18l7ZReXk
         edRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390781; x=1797995581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeKJS6UDsK/7lrLFMqjVE9TesDNvzcGidMbcaTHWxbU=;
        b=02aKc4fdPQxX+DwcdvjZl9V76X5Dmv22poRmbJFyrqs1AEKcOUtJ9kD4pOkEWz3VCo
         2Wh9EaSc2qwuBlQW4226pP/tChLec9uBy8Fb3ALmfRWgvrED5F5ad6dTcIMzDl7YYsZQ
         +Z9T9/ju5VW/SAuyKAfbD6vh0YIh4frnxDVWZgkA8qmPtHnpQmMree1qo2rwTti6+HpC
         RV7e45g9iuwH7TDmLUrrhoaAMiZfmuTocoLgBE9A+VZjCXwvp4KupoliJYkBNw8iE9Nw
         UcuCbNanWWG9r/bPMH/2XIaFghVS7qfyZ0fMzh4Li99v7e7mo7kcRy0GJsT6tdUU4vgd
         CLhA==
X-Forwarded-Encrypted: i=1; AL+hErGEX9P8MtsbGiSU1NZORWNSNe/wLA2L63pEGsdoI5AXjjt6lf3GzYTnMZEiME74ffTitxHTe0QGN0ZANg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXNC+pJObY9RQwYglb3m69xVD/HuAw97oJ5oLlZ0J74pjkz6PR
	uCi7uuHy/eT6YEvsi64/X2jzh0C/kI5GzSI7qOyFZhMA/gimwI9L6NB7
X-Gm-Gg: AZFdTZcAKq9/uNn1RL6T0WSPkQX2wHRhFkj0neXthCQp2Kh5Dv15toaElHgr2LjVet5
	e0mB9XjOA/CSi38oZrfgc4z82L7S5RKN5yW/1QP/F4iLcXp0nEZODf/FKOVgmA2KhoCGrcqN6i9
	H3YSrVzxLQPw1WwPDIBLJz/eTw9byu2F3XFCzLU5ssObaEiDGpAN0gXu8IYLReJ9XlHQzecU5Qt
	+c7R/Klxhy+tikNrDKvGaxXCqMJ7NGiZHsnX8gHYQamzoymr6MjsDOYaElj2XZ8Vc+oUGdRlZd5
	GFJJDXMHLR99dIMEdX5oLaOHzO0ZRqoz4xN+CzzCQuCwa7EkXyyLmUCZyKG0gKVBjWZvODAezgj
	8CwY81Kmvm/leVtkwlNedxNoI22NZ8Hkq7IjVLeqjyIo3Bt8toWPjNHShGHLiy1kLjiR2c1ko4t
	eNbbaTDpwzkd7zlY0T7WaI73OZTV3zKfu8HOBq9xFaI5qeK6Ywz7NLdMiK0VabWTcYP2dKqqMCL
	Zf9iqUWUkhkwMmtRQ8b+yqXtR/KvsG3m/EahGi3YatMOTNI6X2X5nMjVZjoXPFanzmCLEJ3A7l9
	wlXdt9bzYa3uG/mDRzWlpsHjGXBFALGHMBt7R7037nKNKFZHKGgcAlAARo8ak5+0Wi9WAQB8eZY
	OJyysflSvresoD7w095FZwObLuGtgHiZkXN8EknTLkqRXUcfQ/Wyd0Xq0PM2T7KW5fCMjL4XCTJ
	V4ecUEZfY=
X-Received: by 2002:a05:690c:4002:b0:8b4:d0a3:dd64 with SMTP id 00721157ae682-8b7bb0a99c4mr4105897b3.12.1797390781368;
        Tue, 15 Dec 2026 19:13:01 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:00 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 08/13] ALSA: jockey3: Report a stalled stream
Date: Tue, 15 Dec 2026 23:12:09 -0400
Message-ID: <20261216031214.1454822-9-fvdpol@gmail.com>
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

The URBs run for as long as the device is bound, and every error path in
the driver hangs off a URB completion. A device that stops completing
URBs is therefore not noticed by anything. A playback stream in that
state does not even get an xrun, because the hardware pointer stops
advancing, and the application waits until the ALSA core times out.

Add a delayed work item that checks once a second that each direction
has completed at least one URB with data. When a direction has not:

 - the stall is logged once;
 - a running substream gets an xrun;
 - .prepare and the start of a stream fail with -EIO until URBs complete
   again or the ring is restarted.

A direction that gave up after too many URB errors counts as stalled at
once, so no stream starts on it in the meantime.

The check only reports. It does not restart the ring or reset the
device.

jockey3_start_urbs() schedules the work and jockey3_stop_urbs() cancels
it and waits for it, so it never sees a ring that was stopped on
purpose.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 177 +++++++++++++++++++++++++++++++-----
 1 file changed, 153 insertions(+), 24 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 8a6dfedbea59c..c3347ec3ac13a 100644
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
@@ -182,6 +187,9 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
 /* Consecutive URB transport errors tolerated before a direction is given up on */
 #define JOCKEY3_MAX_URB_ERRORS 8
 
+/* How often jockey3_stall_work() checks that each direction completed URBs */
+#define JOCKEY3_STALL_POLL_MS 1000
+
 /**
  * struct jockey3_pcm_urb_stream - per-direction PCM streaming state
  * @substream: the open ALSA substream, or NULL; @lock
@@ -208,6 +216,14 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
  *	jockey3_start_urbs(). Once it reaches the limit the direction has given
  *	up: no URB of it is resubmitted, successful or not, until the next start.
+ * @completions: URBs completed with data; @lock. Wraps, and is only ever
+ *	compared with @completions_seen.
+ * @completions_seen: @completions at the last jockey3_stall_work() tick, or at
+ *	the last jockey3_start_urbs(); @lock
+ * @stalled: no data is moving; @lock. Set when the last tick found no
+ *	completion since the one before, or when @consec_errors reaches its
+ *	limit. Cleared by a tick that finds one, and by jockey3_start_urbs().
+ *	jockey3_pcm_prepare() and TRIGGER_START fail while it is set.
  * @n_pkts: Ploytec packets per URB ("N") the next resubmission will carry, a
  *	power of two up to 8; @lock. Set by jockey3_pcm_hw_params() from the
  *	period size and reset to the default by jockey3_pcm_close(), so an idle
@@ -228,6 +244,9 @@ struct jockey3_pcm_urb_stream {
 	wait_queue_head_t drain_wait;
 	bool stopping;
 	unsigned int consec_errors;
+	unsigned int completions;
+	unsigned int completions_seen;
+	bool stalled;
 	u8 n_pkts;
 };
 
@@ -243,6 +262,9 @@ struct jockey3_pcm_urb_stream {
  * @pcm: the PCM device; read-only after probe
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
  * @dev_idx: card slot held in jockey3_devices_used
+ * @stall_work: checks once a second that both directions complete URBs; see
+ *	jockey3_stall_work(). Scheduled by jockey3_start_urbs() and cancelled by
+ *	jockey3_stop_urbs(), so it runs exactly while the URBs are meant to flow.
  * @midi_in_urb: the single MIDI IN URB; not anchored, killed directly
  * @midi_in_buf: transfer buffer for @midi_in_urb
  * @midi_lock: protects the MIDI fields; IRQ-safe
@@ -259,6 +281,7 @@ struct jockey3_chip {
 	struct snd_pcm *pcm;
 	unsigned long flags;
 	unsigned int dev_idx;
+	struct delayed_work stall_work;
 
 	/* MIDI Path */
 	struct urb *midi_in_urb;
@@ -598,6 +621,12 @@ static bool jockey3_urb_error_give_up(struct jockey3_chip *chip,
 		 * JOCKEY3_N_URBS completions arrive together.
 		 */
 		crossed_limit = errors == JOCKEY3_MAX_URB_ERRORS;
+		/*
+		 * Here rather than at the next jockey3_stall_work() tick, so
+		 * that no stream starts after the xrun reported below.
+		 */
+		if (crossed_limit)
+			urb_stream->stalled = true;
 	}
 
 	/*
@@ -708,8 +737,10 @@ static void jockey3_capture_callback(struct urb *urb)
 
 	/* Step 1: Safely fetch the pointer and join the safe zone */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
-		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
 			urb_stream->consec_errors = 0;
+			urb_stream->completions++;
+		}
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
@@ -837,8 +868,10 @@ static void jockey3_playback_callback(struct urb *urb)
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		submit_pkts = urb_stream->n_pkts;
 
-		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
 			urb_stream->consec_errors = 0;
+			urb_stream->completions++;
+		}
 
 		if (data_valid && !urb_stream->consec_errors &&
 		    !urb_stream->stopping &&
@@ -966,6 +999,86 @@ static void jockey3_midi_in_callback(struct urb *urb)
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
+ * jockey3_pcm_prepare() and TRIGGER_START then fail for as long as the stall
+ * lasts, because nothing in the driver brings the device back and a stream
+ * must not be started into it.
+ *
+ * A direction that gave up after JOCKEY3_MAX_URB_ERRORS stays stalled whatever
+ * the completions say. jockey3_urb_error_give_up() has marked, logged and
+ * reported that already, so it is no transition here. It is also what an
+ * unplug looks like until the hub notices it.
+ */
+static void jockey3_stall_check(struct jockey3_chip *chip,
+				struct jockey3_pcm_urb_stream *urb_stream, const char *type)
+{
+	bool stalled, was_stalled;
+
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		was_stalled = urb_stream->stalled;
+		stalled = urb_stream->completions == urb_stream->completions_seen ||
+			  urb_stream->consec_errors >= JOCKEY3_MAX_URB_ERRORS;
+		urb_stream->completions_seen = urb_stream->completions;
+		urb_stream->stalled = stalled;
+	}
+
+	if (stalled == was_stalled)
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
@@ -978,6 +1091,13 @@ static void jockey3_stop_urbs(struct jockey3_chip *chip)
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
@@ -1084,10 +1204,14 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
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
@@ -1159,6 +1283,12 @@ static int jockey3_start_urbs(struct jockey3_chip *chip)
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
 
@@ -1355,27 +1485,25 @@ static int jockey3_pcm_close(struct snd_pcm_substream *substream)
  * zone has dropped urb_stream->lock and may freely take the stream lock, so the
  * stream lock -> urb_stream->lock order is never inverted.
  *
- * Return: 0 always; a timeout is logged but cannot usefully be reported.
+ * There is no timeout: going on while a callback is in its safe zone would be
+ * a use-after-free. The wait is short. Nothing in the safe zone sleeps or takes
+ * a mutex, such as the pcm->open_mutex the core holds when it calls this from
+ * snd_pcm_dev_disconnect(), though jockey3_stall_work() can be preempted there.
+ *
+ * Return: 0 always.
  */
 static int jockey3_pcm_sync_stop(struct snd_pcm_substream *substream)
 {
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
 	struct jockey3_pcm_urb_stream *urb_stream =
 		jockey3_get_pcm_urb_stream(chip, substream->stream);
-	long remaining;
 
 	spin_lock_irq(&urb_stream->lock);
-	remaining = wait_event_lock_irq_timeout(urb_stream->drain_wait,
-						urb_stream->callbacks_active == 0,
-						urb_stream->lock,
-						msecs_to_jiffies(1000));
+	wait_event_lock_irq(urb_stream->drain_wait,
+			    urb_stream->callbacks_active == 0,
+			    urb_stream->lock);
 	spin_unlock_irq(&urb_stream->lock);
 
-	if (!remaining)
-		dev_err(&chip->intf0->dev,
-			"Timeout draining %s URB callbacks\n",
-			substream->stream == SNDRV_PCM_STREAM_PLAYBACK ? "playback" : "capture");
-
 	return 0;
 }
 
@@ -1390,8 +1518,8 @@ static int jockey3_pcm_prepare(struct snd_pcm_substream *substream)
 		return -ENODEV;
 
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
-		/* Nothing would move its data; see jockey3_urb_error_give_up() */
-		if (urb_stream->consec_errors >= JOCKEY3_MAX_URB_ERRORS)
+		/* Nothing would move its data; see jockey3_stall_check() */
+		if (urb_stream->stalled)
 			return -EIO;
 
 		urb_stream->dma_off = 0;
@@ -1416,18 +1544,18 @@ static int jockey3_pcm_trigger(struct snd_pcm_substream *substream, int cmd)
 	dev_dbg(&chip->intf0->dev, "PCM trigger stream %d, cmd %d\n", substream->stream, cmd);
 
 	/*
-	 * Refuse only START, once disconnected or given up. STOP must still
-	 * clear @running: the ALSA core ignores the error, and
-	 * jockey3_pcm_sync_stop() relies on @running being false so that no URB
-	 * completion can join the safe zone after it has drained.
+	 * Refuse only START, once disconnected or stalled. STOP must still clear
+	 * @running: the ALSA core ignores the error, and jockey3_pcm_sync_stop()
+	 * relies on @running being false so that no URB completion can join the
+	 * safe zone after it has drained.
 	 */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		switch (cmd) {
 		case SNDRV_PCM_TRIGGER_START:
 			if (jockey3_is_disconnected(chip))
 				return -ENODEV;
-			/* It may have given up since .prepare, which tests it too */
-			if (urb_stream->consec_errors >= JOCKEY3_MAX_URB_ERRORS)
+			/* It may have stalled since .prepare, which tests it too */
+			if (urb_stream->stalled)
 				return -EIO;
 			urb_stream->running = true;
 			break;
@@ -1926,6 +2054,7 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	chip->playback.n_pkts = JOCKEY3_PLAYBACK_N;
 	chip->capture.n_pkts = JOCKEY3_CAPTURE_N;
+	INIT_DELAYED_WORK(&chip->stall_work, jockey3_stall_work);
 
 	ret = jockey3_init_midi_urb(chip);
 	if (ret < 0)
@@ -1968,9 +2097,9 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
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

