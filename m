Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390761;
	b=UaXUVVkPFm9vkjRFJDLY0omG8eracm5XNrFrQiC4yci1nxhTHd1WRXxyO+qha6wC8Yrr
	 lQIPrCb0MdeLFPmspaX+00a+ycFQ0c9ta5c9lJjvh4W/K3Eqr4oigbaSAUdjcOz/EeYTq
	 RzPr/5jrTxEc2r5QecjGonc6FujcfH6Z3G61jrWU9IM8g53Ixxqy98ENzonT8iyPhZPaa
	 YxjQyZkffET6eulXXx+R2jS5RfYxM7sO5GDseu0TWqHCdVXX0QshV1fkPmYZXAsggY9jO
	 F5xX4fs62KtK2SW47L9J8ipAEpisDB0SaKfLIbnD14TDUOOOia+HxpL5rqbKjj9WGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzdUc2qp7sQJiWyx/q9Jy8w2Q56ygJtvShwqeRZzBi4=;
	b=Vcwgb8PPFJB/OShxWn4TO+UCIHp79314n0EVhAmR/ImbF5/raqwoN1bfbKdaB5TbEUu2
	 d84c0rgJx2e8PnxkM0uLsVHXc8jGEmdb9dHyZaF3qGslNwWcNj91poRMq3toYPbsDf6TV
	 ctQ1bndtYiJN8nrydy7MLDeNWtaF8mFoESjJmsgCw6UAFGSo2hBRgWBhWn3iZkqo31IA1
	 K5ZAPG15ogFDesF2NO1Zn7vhVqGuUqw33lufYIc7Ak3VpsWC2q3Ci19E6B2e/zsGBP5wE
	 mo1Ua2DfW0Bt7grnQDYAImtEPvMbhnGZukrNxuAEiTCeqY3/yS3TpYmWfN/y0HLWzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU+uDu67;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80BC606A337
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80BC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU+uDu67
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so13182557b3.2
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390759; x=1797995559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzdUc2qp7sQJiWyx/q9Jy8w2Q56ygJtvShwqeRZzBi4=;
        b=dU+uDu67zLx7ADJv3X1jltGHV8t/Js57WTdtwX4L/h3TzWmBC8zY9WjAN9XsfDNyLk
         yNTr8G1agLD+/YDFUSWu0kXDfImKNgrZumTBrkj22oh6Pp8BwtezjQkdqg727hmgfCE3
         Jh3REf3EYSVkjX3Is9H+Np9NJKNiCD3thZ6dPyqN+hvgxer4oTsNs+lEq8qtwxi3KLrq
         gcCrED5+Q1OY/bNBtMhqL/Xb5av+Q5lnXt8Tf1x8ncfbw2MPyZj2dkTidPYh3f2tgPuh
         gvzg+ygXSLJlrSQLL3r06bo2Vrz29CmWxyJBu03n4jJVgb3kYCo2VJjtvWBjjQWp9LyO
         wYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390759; x=1797995559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzdUc2qp7sQJiWyx/q9Jy8w2Q56ygJtvShwqeRZzBi4=;
        b=uSv7pGtxThF9VR6Y8QDMTP3cYUmmkQ5t2OOTaG2wGgSvtuXp/waEXb4RCKrt3wfNk0
         EHJCgRfqEETh8dB7cCvyqI020c1Jg+5Li2Zhl7S/avX405BxtQ2Tb0tBGAgqoGIGey11
         P5geu2Fh9CgbpsRRFrarbhCbz47ynBMzqpNErLMTab/i1mxTJbkf8S4hspb+MizmiFrh
         3abMshIEyhyuPFos8vJ3OCJ35pUeoJx1dJ7QVujwiDe81WeFl4hbRo2Xfv40n/yUq1ew
         auTRAShCJb7oivKT7twK1/U+/HbobT7WBrWqjxM9bT6MrtSC55gA3kH8XRUoEunNXa7c
         8aBA==
X-Forwarded-Encrypted: i=1; AL+hErEuTz94Xd72KykwTe8jxbYZpLxK1t+KLuZ98DaHHc/gRoW/3VSZKiTamRtlbdIFM30YdIJzLtDRlT2gEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTpRDdku12Hl4pux8LMZ6Vodwo9/pMQB+9DW+5CGb1MBLk3xkl
	anyjrYxu9x/WaD0pHm7Bhu+PcIuo47PuCSAXi8nmcxUQVbDeMlTxDqfd
X-Gm-Gg: AZFdTZey2XfzQ7TfntzqqnjYfxLoxBUswtuE3Ny6JgCOyG7eHXbf3T0JuIU1uERLavc
	Ph4RTnBg7mfP3f4RQL6d7K+K2lQHC7lZ0Ph7y4HYz/dH8pDiHSfvAfjHnV07EL+xFO2uXon9iyk
	CXnN0BGV7eYLB1KX8HQiH+GyPz1YMyCn9y8yZSQPcgOjpFI1f9xTPsJyA9dQtRHAkGDpZj7MUxR
	a6tR3KGC5k6eEnkm7ynpB9l4yym5Oid59uvEj7twOdABUB/pENDaBK/1tfIlHWzzU+invYzrkoZ
	Xhul1CghF71k0hlm4zpnbyTYAvZfS4EDd2Qg/O94oqkN8pZFGk/BFTkzxB1BHcYsDDQRgrfrbU6
	lfw/FbmzhDM9Yagja7oqzIi2pAHqS+fmYhsrWijPSmq94qPdbK8cPUhB++E7QG+7N7jAJXDkKbd
	kCorGcUT+uzl/xOxI6E0hSpgZcvffPT7BGQtCYi/CSDPv3lH2lG+guQWyjh9ZWWJCXXjEJp3YGz
	LDiUoGXNK9MdE+Cap43QHXWyZhixSjIPlWlKlblElHcHbig9Ns+WVpFIB2TZ8otaMgpNfGgs/yQ
	rsz8V3iKggd3zhDEIoY4JyoxJ6dl+j3ynixr1e4KRwTVv5w/kELs8+o0KjpXE5Xht4F899WP5dz
	x1zoqTJ9FI6aiO0t9eURhklddMdA7C6pDJQZ+UZj/y1WWqopPXwf382MGYJbfz1Np7xCAf79yKl
	T5pM//M/SU8bReMiQAsGw9oFPh4UHj
X-Received: by 2002:a05:690c:7089:b0:8b1:88ad:1fce with SMTP id 00721157ae682-8b7bb31840cmr5210397b3.42.1797390758635;
        Tue, 15 Dec 2026 19:12:38 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:12:37 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 02/13] ALSA: jockey3: Start the bulk streams
Date: Tue, 15 Dec 2026 23:12:03 -0400
Message-ID: <20261216031214.1454822-3-fvdpol@gmail.com>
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

Bring up the transport: program the device to 44.1 kHz, set its
streaming bit, and keep a ring of bulk URBs running on all three
endpoints for as long as the device is bound.

 - EP 0x05 OUT carries playback packets. Each packet reserves a slot
   for one MIDI OUT byte, followed by a sync byte and padding.
 - EP 0x86 IN carries capture packets.
 - EP 0x83 IN carries MIDI input.

The streams are not started and stopped around PCM use. MIDI OUT rides
in the playback packets, and the device expects a continuous packet
stream. Later patches therefore only change what goes into and comes out
of the packets. For now the playback packets carry silence and the idle
MIDI byte, and whatever arrives on the two IN endpoints is discarded.

A transport error does not disable a stream at once. The completion
handlers resubmit until JOCKEY3_MAX_URB_ERRORS consecutive errors have
been seen, then give up on that direction.

jockey3_stop_urbs() fences the completion handlers before it kills the
URBs, so a handler cannot put a URB back on an anchor that is being
drained. The "Locking" comment introduces the three spinlocks involved.

ploytec_proto.c gains the rate and streaming requests. The vendor
drivers program the rate in two shapes, one for a cold start and one for
a change on a running device. Both are added here because they are one
sequence; the second gets its caller when rate switching is added.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c       | 801 +++++++++++++++++++++++++++++-
 sound/usb/jockey3/ploytec_proto.c | 153 ++++++
 sound/usb/jockey3/ploytec_proto.h |  21 +
 3 files changed, 967 insertions(+), 8 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index f6473ff7b32de..a2ae5606abd52 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/types.h>
+#include <linux/atomic.h>
 #include <linux/module.h>
 #include <linux/usb.h>
+#include <linux/slab.h>
 #include <linux/delay.h>
 #include <linux/bitops.h>
 #include <linux/mutex.h>
@@ -69,6 +71,10 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *   a reserved slot of every packet (see PLOYTEC_MIDI_OUT_OFFSET)
  * - EP 0x86 IN:  PCM capture
  * - EP 0x83 IN:  MIDI input
+ *
+ * URBs run free for the lifetime of the device rather than being started and
+ * stopped around PCM use: the playback stream must keep flowing because it
+ * carries MIDI OUT, and the device expects a continuous packet stream.
  */
 
 /**
@@ -87,11 +93,11 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  *
  * - jockey3_disconnect(), for whichever interface goes first, does everything
  *   that must happen while the device is still there: latch
- *   JOCKEY3_FLAG_DISCONNECTED, release the other interface, and hand the card
- *   to snd_card_free_when_closed().
+ *   JOCKEY3_FLAG_DISCONNECTED, kill the URBs, release the other interface, and
+ *   hand the card to snd_card_free_when_closed().
  *
  * - jockey3_card_free(), reached through card->private_free once the last file
- *   descriptor is closed, frees the transfer buffer and gives the card slot
+ *   descriptor is closed, frees the buffers and URBs and gives the card slot
  *   back. It runs arbitrarily long after the disconnect and must attempt no
  *   USB operation, though the objects themselves stay referenced until it
  *   returns; see jockey3_free_resources().
@@ -105,6 +111,47 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * open even there.
  */
 
+/**
+ * DOC: Locking
+ *
+ * There are three locks, all IRQ-safe spinlocks: playback.lock,
+ * capture.lock and midi_lock. They are never nested inside one another;
+ * anything that needs more than one takes them in sequence, not nested.
+ * They are the innermost locks of this driver, but not leaves: URBs are
+ * submitted under them, which takes locks of the host controller driver.
+ */
+
+#define JOCKEY3_N_URBS 8
+
+/* Consecutive URB transport errors tolerated before a direction is given up on */
+#define JOCKEY3_MAX_URB_ERRORS 8
+
+/**
+ * struct jockey3_pcm_urb_stream - per-direction PCM streaming state
+ * @anchor: anchor holding the submitted URBs, for stop/kill
+ * @urbs: the URB ring
+ * @bufs: transfer buffer for each URB
+ * @urbs_in_flight: number of submitted URBs; diagnostic, must reach 0 after a stop
+ * @lock: protects the fields marked "@lock" below; IRQ-safe
+ * @stopping: set by jockey3_stop_urbs() before the anchor is killed, cleared by
+ *	jockey3_start_urbs(); @lock. Tested by the completion handler inside the
+ *	same critical section that anchors and resubmits, so a callback can never
+ *	re-anchor a URB after the kill has drained the anchor.
+ * @consec_errors: consecutive URB transport errors; @lock. Reset by a
+ *	successful completion while below JOCKEY3_MAX_URB_ERRORS, and by
+ *	jockey3_start_urbs(). Once it reaches the limit the direction has given
+ *	up: no URB of it is resubmitted, successful or not, until the next start.
+ */
+struct jockey3_pcm_urb_stream {
+	struct usb_anchor anchor;
+	struct urb *urbs[JOCKEY3_N_URBS];
+	unsigned char *bufs[JOCKEY3_N_URBS];
+	atomic_t urbs_in_flight;
+	spinlock_t lock;	/* protects this stream's state; IRQ-safe */
+	bool stopping;
+	unsigned int consec_errors;
+};
+
 /**
  * struct jockey3_chip - per-device driver state
  * @card: the ALSA card; read-only after probe
@@ -116,6 +163,13 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * @intf1: interface 1, claimed explicitly because it owns EP 0x86
  * @flags: JOCKEY3_FLAG_* bits, atomic bitops
  * @dev_idx: card slot held in jockey3_devices_used
+ * @midi_in_urb: the single MIDI IN URB; not anchored, killed directly
+ * @midi_in_buf: transfer buffer for @midi_in_urb
+ * @midi_lock: protects the MIDI fields; IRQ-safe
+ * @midi_stopping: see jockey3_pcm_urb_stream.stopping; @midi_lock
+ * @midi_consec_errors: consecutive MIDI IN URB errors; @midi_lock
+ * @playback: playback streaming state
+ * @capture: capture streaming state
  */
 struct jockey3_chip {
 	struct snd_card *card;
@@ -124,6 +178,17 @@ struct jockey3_chip {
 	struct usb_interface *intf1;
 	unsigned long flags;
 	unsigned int dev_idx;
+
+	/* MIDI Path */
+	struct urb *midi_in_urb;
+	unsigned char *midi_in_buf;
+	spinlock_t midi_lock;	/* protects the MIDI fields; IRQ-safe */
+	bool midi_stopping;
+	unsigned int midi_consec_errors;
+
+	/* PCM urb streams */
+	struct jockey3_pcm_urb_stream playback;
+	struct jockey3_pcm_urb_stream capture;
 };
 
 static struct usb_driver jockey3_driver;
@@ -176,6 +241,578 @@ static inline bool jockey3_is_disconnected(const struct jockey3_chip *chip)
 	return test_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
 }
 
+enum jockey3_urb_state {
+	JOCKEY3_URB_OK,		/* completed normally */
+	JOCKEY3_URB_STOPPED,	/* teardown in progress; return without resubmitting */
+	JOCKEY3_URB_ERROR,	/* transport error, potentially transient */
+};
+
+static inline enum jockey3_urb_state jockey3_urb_check(const struct urb *urb)
+{
+	if (likely(urb->status == 0))
+		return JOCKEY3_URB_OK;
+
+	if (urb->status == -ENOENT || urb->status == -ECONNRESET || urb->status == -ESHUTDOWN)
+		return JOCKEY3_URB_STOPPED;
+
+	return JOCKEY3_URB_ERROR;
+}
+
+/**
+ * jockey3_warn_unexpected_stop() - report a URB that someone else cancelled
+ * @chip: driver state
+ * @stopping: whether this direction's teardown fence was set
+ * @status: the urb->status that retired the URB
+ * @type: direction name, for the log message
+ *
+ * -ENOENT, -ECONNRESET and -ESHUTDOWN normally mean the driver killed the URB
+ * itself, and jockey3_urb_check() maps them to JOCKEY3_URB_STOPPED on that
+ * assumption. Nothing verifies it: the USB core flushes an endpoint's URBs from
+ * usb_disable_endpoint(), so an alt-setting change or an endpoint teardown
+ * started anywhere else retires the whole ring by the same route, and every URB
+ * of the direction would return here without a word.
+ *
+ * A physical unplug arrives here too and is not worth reporting.
+ * usb_disconnect() moves the device to USB_STATE_NOTATTACHED before unbinding
+ * the interfaces, so URBs that complete ahead of jockey3_disconnect() are
+ * recognized by that rather than mistaken for an unexplained teardown.
+ *
+ * This is defensive. No failure observed so far has been traced to this path.
+ */
+static void jockey3_warn_unexpected_stop(struct jockey3_chip *chip, bool stopping,
+					 int status, const char *type)
+{
+	if (stopping || jockey3_is_disconnected(chip))
+		return;
+
+	if (chip->dev->state == USB_STATE_NOTATTACHED)
+		return;
+
+	/* Ratelimited: a whole ring of URBs retires together */
+	dev_warn_ratelimited(&chip->intf0->dev,
+			     "%s URB cancelled without a driver-initiated stop: %d\n",
+			     type, status);
+}
+
+/**
+ * jockey3_err_device_gone() - did the device simply leave?
+ * @err: a transfer's return value
+ *
+ * Keyed on the error code, not on jockey3_is_disconnected(): a failed reset
+ * also leaves the device %USB_STATE_NOTATTACHED and sets that flag on its way
+ * to unbinding, and that one is a fault worth logging.
+ *
+ * Return: true if @err means the device is gone rather than misbehaving.
+ */
+static bool jockey3_err_device_gone(int err)
+{
+	return err == -ENODEV || err == -ESHUTDOWN;
+}
+
+/*
+ * An unplug fails every in-flight URB's resubmit at once, so demote that case
+ * as the submit and rate paths do. Log level only: @consec_errors comes from
+ * jockey3_urb_error_give_up() and the completion status, not from here.
+ */
+static void jockey3_resubmit_failed(struct jockey3_chip *chip, int err, const char *what)
+{
+	if (jockey3_err_device_gone(err)) {
+		dev_dbg(&chip->intf0->dev,
+			"Not resubmitting the %s URB: device is gone (%d)\n", what, err);
+		return;
+	}
+
+	dev_err(&chip->intf0->dev, "Failed to resubmit %s URB: %d\n", what, err);
+}
+
+/**
+ * jockey3_urb_error_give_up() - account for a URB transport error
+ * @chip: driver state
+ * @urb_stream: the affected direction
+ * @status: the urb->status that was seen
+ * @type: direction name, for log messages
+ *
+ * Accounts for a transport error (-EPROTO, -EPIPE, -EOVERFLOW, -ETIME, ...).
+ *
+ * These are frequently transient -- marginal cabling and some host controllers
+ * produce them routinely -- so a single one must not disable the card. Keep
+ * resubmitting while the consecutive count stays below JOCKEY3_MAX_URB_ERRORS;
+ * at the limit, stop the whole direction.
+ *
+ * The stop is for the whole ring, not just the URB that crossed the limit:
+ * the completion handlers resubmit nothing while the count is at the limit,
+ * and a success does not reset it. Otherwise each burst would cost the URBs
+ * it hit, one success would let the rest carry on, and the ring would run on
+ * short until the device's FIFO underran, with nothing logged but a
+ * "stopped" that was not true.
+ *
+ * Return: true if the caller should give up and not resubmit.
+ */
+static bool jockey3_urb_error_give_up(struct jockey3_chip *chip,
+				      struct jockey3_pcm_urb_stream *urb_stream,
+				      int status, const char *type)
+{
+	unsigned int errors;
+	bool crossed_limit;
+
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		errors = ++urb_stream->consec_errors;
+		/*
+		 * The increment and this test share one critical section, so
+		 * exactly one caller observes the transition even though up to
+		 * JOCKEY3_N_URBS completions arrive together.
+		 */
+		crossed_limit = errors == JOCKEY3_MAX_URB_ERRORS;
+	}
+
+	/*
+	 * Already given up. When the device goes away every one of the
+	 * JOCKEY3_N_URBS in-flight URBs completes with an error, so without this
+	 * the limit would be re-reported once per URB (and the stream stopped
+	 * repeatedly). Report the transition only.
+	 */
+	if (errors > JOCKEY3_MAX_URB_ERRORS)
+		return true;
+
+	dev_err_ratelimited(&chip->intf0->dev, "%s URB error: %d (%u consecutive)\n",
+			    type, status, errors);
+
+	if (!crossed_limit)
+		return false;
+
+	dev_err(&chip->intf0->dev, "%s stopped after %u consecutive URB errors\n", type, errors);
+
+	return true;
+}
+
+static void jockey3_capture_callback(struct urb *urb)
+{
+	struct jockey3_chip *chip = urb->context;
+	struct jockey3_pcm_urb_stream *urb_stream = &chip->capture;
+	bool data_valid = true;
+	bool stopping;
+	int ret;
+
+	atomic_dec(&urb_stream->urbs_in_flight);
+
+	switch (jockey3_urb_check(urb)) {
+	case JOCKEY3_URB_STOPPED:
+		scoped_guard(spinlock_irqsave, &urb_stream->lock)
+			stopping = urb_stream->stopping;
+		jockey3_warn_unexpected_stop(chip, stopping, urb->status, "Capture");
+		return;
+	case JOCKEY3_URB_ERROR:
+		if (jockey3_urb_error_give_up(chip, urb_stream, urb->status, "Capture"))
+			return;
+		/* Transient: resubmit, but this buffer holds no usable data */
+		data_valid = false;
+		break;
+	case JOCKEY3_URB_OK:
+		break;
+	}
+
+	if (unlikely(jockey3_is_disconnected(chip)))
+		return;
+
+	ret = 0;
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+			urb_stream->consec_errors = 0;
+
+		/* Resubmit or stop, as in jockey3_playback_callback() */
+		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
+		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			atomic_inc(&urb_stream->urbs_in_flight);
+			usb_anchor_urb(urb, &urb_stream->anchor);
+			ret = usb_submit_urb(urb, GFP_ATOMIC);
+			if (ret < 0) {
+				atomic_dec(&urb_stream->urbs_in_flight);
+				usb_unanchor_urb(urb);
+			}
+		}
+	}
+	if (ret < 0)
+		jockey3_resubmit_failed(chip, ret, "capture");
+}
+
+/*
+ * Fill a playback buffer, at its full allocated width, with idle packets:
+ * silent samples, the MIDI idle byte, the sync byte and a zero gap. The URBs
+ * jockey3_start_urbs() submits carry their buffer as it stands, before any
+ * completion handler has refilled it, so it primes every buffer with this
+ * before each start -- the first one, and every restart after a stop that
+ * killed the ring mid-stream. Otherwise a restart would resend what the
+ * buffers last held: audio of the previous stream, and MIDI bytes already
+ * taken from rawmidi, which would go out a second time or out of order. MIDI
+ * bytes in flight at a stop are lost instead, which is the lesser evil.
+ */
+static void jockey3_init_out_buf(u8 *buf)
+{
+	memset(buf, 0, PLOYTEC_PKT_SIZE);
+	buf[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+	buf[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+}
+
+static void jockey3_playback_callback(struct urb *urb)
+{
+	struct jockey3_chip *chip = urb->context;
+	struct jockey3_pcm_urb_stream *urb_stream = &chip->playback;
+	unsigned char *buf = (unsigned char *)urb->transfer_buffer;
+	bool data_valid = true;
+	bool stopping;
+	int i, ret;
+
+	atomic_dec(&urb_stream->urbs_in_flight);
+
+	switch (jockey3_urb_check(urb)) {
+	case JOCKEY3_URB_STOPPED:
+		scoped_guard(spinlock_irqsave, &urb_stream->lock)
+			stopping = urb_stream->stopping;
+		jockey3_warn_unexpected_stop(chip, stopping, urb->status, "Playback");
+		return;
+	case JOCKEY3_URB_ERROR:
+		if (jockey3_urb_error_give_up(chip, urb_stream, urb->status, "Playback"))
+			return;
+		data_valid = false;
+		break;
+	case JOCKEY3_URB_OK:
+		break;
+	}
+
+	if (unlikely(jockey3_is_disconnected(chip)))
+		return;
+
+	/*
+	 * Every packet reserves one slot for a MIDI OUT byte. Nothing feeds it
+	 * yet, so it carries the idle byte.
+	 */
+	buf[PLOYTEC_MIDI_OUT_OFFSET] = PLOYTEC_MIDI_IDLE_BYTE;
+
+	/* Ploytec Sync byte and gap padding */
+	buf[PLOYTEC_SYNC_BYTE_OFFSET] = PLOYTEC_SYNC_BYTE_VALUE;
+	for (i = PLOYTEC_SYNC_BYTE_OFFSET + 1; i < PLOYTEC_PKT_SIZE; i++)
+		buf[i] = 0x00;
+
+	ret = 0;
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
+			urb_stream->consec_errors = 0;
+
+		/*
+		 * Keep resubmitting the URB while the interface is alive and
+		 * this direction has not given up (see
+		 * jockey3_urb_error_give_up()). The 'stopping' test and the
+		 * anchor+submit below must stay in this one critical section:
+		 * that is what stops a URB being re-added to an anchor
+		 * jockey3_stop_urbs() has already drained.
+		 */
+		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
+		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
+			atomic_inc(&urb_stream->urbs_in_flight);
+			usb_anchor_urb(urb, &urb_stream->anchor);
+			ret = usb_submit_urb(urb, GFP_ATOMIC);
+			if (ret < 0) {
+				atomic_dec(&urb_stream->urbs_in_flight);
+				usb_unanchor_urb(urb);
+			}
+		}
+	}
+	if (ret < 0)
+		jockey3_resubmit_failed(chip, ret, "playback");
+}
+
+static void jockey3_midi_in_callback(struct urb *urb)
+{
+	struct jockey3_chip *chip = urb->context;
+	unsigned int errors;
+	bool stopping;
+	int ret;
+
+	switch (jockey3_urb_check(urb)) {
+	case JOCKEY3_URB_STOPPED:
+		scoped_guard(spinlock_irqsave, &chip->midi_lock)
+			stopping = chip->midi_stopping;
+		jockey3_warn_unexpected_stop(chip, stopping, urb->status, "MIDI IN");
+		return;
+	case JOCKEY3_URB_ERROR:
+		scoped_guard(spinlock_irqsave, &chip->midi_lock)
+			errors = ++chip->midi_consec_errors;
+
+		/* Already given up; see jockey3_urb_error_give_up() */
+		if (errors > JOCKEY3_MAX_URB_ERRORS)
+			return;
+
+		dev_err_ratelimited(&chip->intf0->dev,
+				    "MIDI IN URB error: %d (%u consecutive)\n",
+				    urb->status, errors);
+		if (errors == JOCKEY3_MAX_URB_ERRORS) {
+			dev_err(&chip->intf0->dev,
+				"MIDI IN stopped after %u consecutive URB errors\n", errors);
+			return;
+		}
+		break;
+	case JOCKEY3_URB_OK:
+		break;
+	}
+
+	if (unlikely(jockey3_is_disconnected(chip)))
+		return;
+
+	/*
+	 * Nothing consumes the payload yet, but the endpoint is kept polled: the
+	 * device is only ever run with all three bulk endpoints serviced.
+	 */
+	ret = 0;
+	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
+		if (!urb->status)
+			chip->midi_consec_errors = 0;
+
+		if (!chip->midi_stopping && !jockey3_is_disconnected(chip))
+			ret = usb_submit_urb(urb, GFP_ATOMIC);
+	}
+	if (ret < 0)
+		jockey3_resubmit_failed(chip, ret, "MIDI IN");
+}
+
+/**
+ * jockey3_stop_urbs() - stop all PCM and MIDI URBs
+ * @chip: driver state
+ *
+ * Fences the completion handlers, then kills every URB. Sleeps, so it must not
+ * be called from atomic context. On return no completion handler is running and
+ * none can resubmit.
+ */
+static void jockey3_stop_urbs(struct jockey3_chip *chip)
+{
+	dev_dbg(&chip->intf0->dev, "Stopping all URBs\n");
+
+	/*
+	 * Fence the completion handlers before killing anything. Each 'stopping'
+	 * store pairs with the test the matching handler makes while holding the
+	 * same lock it uses to anchor and resubmit, so once these guards are
+	 * released no handler can add a URB back to an anchor we are about to
+	 * drain. The spinlocks provide the required ordering; no explicit barrier
+	 * is needed.
+	 */
+	scoped_guard(spinlock_irqsave, &chip->playback.lock)
+		chip->playback.stopping = true;
+	scoped_guard(spinlock_irqsave, &chip->capture.lock)
+		chip->capture.stopping = true;
+	scoped_guard(spinlock_irqsave, &chip->midi_lock)
+		chip->midi_stopping = true;
+
+	/*
+	 * usb_kill_urb()/usb_kill_anchored_urbs() do not return until the
+	 * completion handler of each URB has finished, so no callback can still
+	 * be running once these return.
+	 *
+	 * That holds for the anchored form too, although it reads like a
+	 * use-after-free: __usb_hcd_giveback_urb() does unanchor before
+	 * urb->complete(), so the kill loop cannot find a running handler on the
+	 * list. anchor->suspend_wakeups covers it -- raised before the unanchor
+	 * and dropped after complete() returns, and usb_kill_anchored_urbs()
+	 * drains until usb_anchor_check_wakeup() sees it zero.
+	 */
+	usb_kill_urb(chip->midi_in_urb);
+	usb_kill_anchored_urbs(&chip->playback.anchor);
+	usb_kill_anchored_urbs(&chip->capture.anchor);
+
+	/*
+	 * Every completion handler has run, so no URB is in flight. Log it if
+	 * the counts disagree.
+	 */
+	if (atomic_read(&chip->playback.urbs_in_flight) != 0)
+		dev_err(&chip->intf0->dev, "Inconsistent URB in-flight count: playback=%d != 0\n",
+			atomic_read(&chip->playback.urbs_in_flight));
+	if (atomic_read(&chip->capture.urbs_in_flight) != 0)
+		dev_err(&chip->intf0->dev, "Inconsistent URB in-flight count: capture=%d != 0\n",
+			atomic_read(&chip->capture.urbs_in_flight));
+}
+
+/*
+ * Demote an unplug. -%ENOENT stays loud: the endpoints were disabled while the
+ * driver is still bound, which takes a device reset to undo.
+ *
+ * @slot is the ring slot, or -1 for the single MIDI IN URB.
+ */
+static void jockey3_submit_failed(struct jockey3_chip *chip, int err,
+				  const char *what, int slot)
+{
+	if (jockey3_err_device_gone(err)) {
+		if (slot < 0)
+			dev_dbg(&chip->intf0->dev,
+				"Not submitting the %s URB: device is gone (%d)\n", what, err);
+		else
+			dev_dbg(&chip->intf0->dev,
+				"Not submitting %s URB %d: device is gone (%d)\n",
+				what, slot, err);
+		return;
+	}
+
+	if (slot < 0)
+		dev_err(&chip->intf0->dev, "Failed to submit the %s URB: %d\n", what, err);
+	else
+		dev_err(&chip->intf0->dev, "Failed to submit %s URB %d: %d\n",
+			what, slot, err);
+}
+
+/**
+ * jockey3_start_urbs() - submit all PCM and MIDI URBs
+ * @chip: driver state
+ *
+ * Clears the stop fences and error budgets, then submits the full URB ring for
+ * both directions plus the MIDI IN URB. Uses GFP_KERNEL, so process context
+ * only. A failure to submit one URB does not prevent the others being tried.
+ *
+ * The return value must be checked. Only a completion handler resubmits a URB,
+ * so a ring that comes up short stays short: nothing retries the URBs that
+ * failed here, and the direction runs at reduced depth for as long as the
+ * device stays bound, with no bookkeeping that would ever notice.
+ *
+ * Return: 0 on success, or the first submit error encountered.
+ */
+static int jockey3_start_urbs(struct jockey3_chip *chip)
+{
+	int i, ret, first_err = 0;
+	int n_playback = 0, n_capture = 0;
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	dev_dbg(&chip->intf0->dev, "Starting all URBs\n");
+
+	/*
+	 * Clear the error budget as well: a stream that was given up on must get
+	 * a fresh JOCKEY3_MAX_URB_ERRORS allowance, otherwise the first error
+	 * after a restart would immediately exceed the stale count and give up
+	 * again with no retries.
+	 */
+	scoped_guard(spinlock_irqsave, &chip->playback.lock) {
+		chip->playback.stopping = false;
+		chip->playback.consec_errors = 0;
+	}
+	scoped_guard(spinlock_irqsave, &chip->capture.lock) {
+		chip->capture.stopping = false;
+		chip->capture.consec_errors = 0;
+	}
+	scoped_guard(spinlock_irqsave, &chip->midi_lock) {
+		chip->midi_stopping = false;
+		chip->midi_consec_errors = 0;
+	}
+
+	/* Every URB of the ring is idle here, so its buffer is ours to rewrite */
+	for (i = 0; i < JOCKEY3_N_URBS; i++)
+		jockey3_init_out_buf(chip->playback.bufs[i]);
+
+	for (i = 0; i < JOCKEY3_N_URBS; i++) {
+		atomic_inc(&chip->playback.urbs_in_flight);
+		usb_anchor_urb(chip->playback.urbs[i], &chip->playback.anchor);
+		ret = usb_submit_urb(chip->playback.urbs[i], GFP_KERNEL);
+		if (ret < 0) {
+			atomic_dec(&chip->playback.urbs_in_flight);
+			usb_unanchor_urb(chip->playback.urbs[i]);
+			jockey3_submit_failed(chip, ret, "playback", i);
+			if (!first_err)
+				first_err = ret;
+		} else {
+			n_playback++;
+		}
+
+		atomic_inc(&chip->capture.urbs_in_flight);
+		usb_anchor_urb(chip->capture.urbs[i], &chip->capture.anchor);
+		ret = usb_submit_urb(chip->capture.urbs[i], GFP_KERNEL);
+		if (ret < 0) {
+			atomic_dec(&chip->capture.urbs_in_flight);
+			usb_unanchor_urb(chip->capture.urbs[i]);
+			jockey3_submit_failed(chip, ret, "capture", i);
+			if (!first_err)
+				first_err = ret;
+		} else {
+			n_capture++;
+		}
+	}
+	ret = usb_submit_urb(chip->midi_in_urb, GFP_KERNEL);
+	if (ret < 0) {
+		jockey3_submit_failed(chip, ret, "MIDI IN", -1);
+		if (!first_err)
+			first_err = ret;
+	}
+
+	if (n_playback < JOCKEY3_N_URBS || n_capture < JOCKEY3_N_URBS) {
+		if (jockey3_err_device_gone(first_err))
+			dev_dbg(&chip->intf0->dev,
+				"Started only %d/%d playback and %d/%d capture URBs; device is gone\n",
+				n_playback, JOCKEY3_N_URBS, n_capture, JOCKEY3_N_URBS);
+		else
+			dev_err(&chip->intf0->dev,
+				"Started only %d/%d playback and %d/%d capture URBs; ring will not refill\n",
+				n_playback, JOCKEY3_N_URBS, n_capture, JOCKEY3_N_URBS);
+	}
+
+	return first_err;
+}
+
+/*
+ * Log a failed rate-programming step at the severity it deserves: an unplug
+ * is not an error.
+ */
+static void jockey3_rate_step_failed(struct jockey3_chip *chip, int err, const char *what)
+{
+	if (jockey3_err_device_gone(err)) {
+		dev_dbg(&chip->intf0->dev, "%s: device is gone (%d)\n", what, err);
+		return;
+	}
+
+	dev_err(&chip->intf0->dev, "%s: %d\n", what, err);
+}
+
+static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool cold_init)
+{
+	int ret;
+	u32 current_hw_rate;
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	dev_dbg(&chip->intf0->dev, "Setting rate to %u Hz\n", rate);
+
+	ret = ploytec_initialize_device(chip->intf0, !cold_init, NULL);
+	if (ret < 0) {
+		jockey3_rate_step_failed(chip, ret, "Failed to initialize device to change rate");
+		return ret;
+	}
+
+	ret = ploytec_get_rate(chip->intf0, PLOYTEC_RATE_IDX_DEVICE, &current_hw_rate);
+	if (ret < 0) {
+		jockey3_rate_step_failed(chip, ret, "Failed to read current hardware rate");
+		return ret;
+	}
+	dev_dbg(&chip->intf0->dev, "Current hardware rate: %u Hz\n", current_hw_rate);
+
+	/*
+	 * Program the rate even when the device already reports it. Skipping the
+	 * write on a match would silently elide it during probe every time,
+	 * since initialization always asks for 44100 Hz and that is also the
+	 * device's power-on default. The write evidently does more than set a
+	 * frequency; no vendor initialization omits it. See
+	 * re/usb/init_timing_comparison.md.
+	 */
+	dev_dbg(&chip->intf0->dev, "Setting hardware rate: %u Hz\n", rate);
+	ret = ploytec_set_rate(chip->intf0, rate, cold_init);
+	if (ret < 0) {
+		jockey3_rate_step_failed(chip, ret, "Failed to set rate");
+		return ret;
+	}
+	ret = ploytec_start_streaming(chip->intf0);
+	if (ret < 0) {
+		jockey3_rate_step_failed(chip, ret, "Failed to start streaming after rate change");
+		return ret;
+	}
+
+	dev_dbg(&chip->intf0->dev, "Rate set OK\n");
+	return 0;
+}
+
 static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version)
 {
 	int ret;
@@ -189,6 +826,12 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
 		return ret;
 	}
 
+	ret = ploytec_start_streaming(chip->intf0);
+	if (ret < 0) {
+		dev_err(&chip->intf0->dev, "Ploytec failed to start streaming: %d\n", ret);
+		return ret;
+	}
+
 	dev_dbg(&chip->intf0->dev, "Ploytec initialized successfully\n");
 	return 0;
 }
@@ -196,6 +839,7 @@ static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version
 static int jockey3_initialize(struct jockey3_chip *chip, int model)
 {
 	int ret;
+	int rate;
 	u32 fw_version = 0;
 
 	/*
@@ -246,6 +890,24 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
 			 (fw_version >> 16) & 0xFF, (fw_version >> 8) & 0xFF,
 			 (fw_version >> 4) & 0x0F, fw_version & 0x0F);
 
+	rate = 44100;	// default sample rate at power-on
+	ret = jockey3_set_rate(chip, rate, true);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * Fail the probe: a device that cannot accept its URBs has no working
+	 * audio and no MIDI OUT.
+	 */
+	ret = jockey3_start_urbs(chip);
+	if (ret < 0) {
+		dev_err(&chip->intf0->dev, "Failed to start URBs during initialization: %d\n",
+			ret);
+		return ret;
+	}
+
+	dev_dbg(&chip->intf0->dev, "Initialization complete.\n");
+
 	return 0;
 }
 
@@ -254,7 +916,7 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
  * back. NULL-safe throughout, so it is correct at any point of a half-built
  * probe as well as at the end of the device's life.
  *
- * One rule governs what may go in here, stemming from where it runs:
+ * Two rules govern what may go in here, both stemming from where it runs:
  * card->private_free, i.e. after the last file descriptor on the card is
  * closed, which on an unplug is arbitrarily long after jockey3_disconnect().
  *
@@ -263,9 +925,22 @@ static int jockey3_initialize(struct jockey3_chip *chip, int model)
  *    they are unbound by now and the hardware may be gone. Reading is safe,
  *    talking is not. The dev_dbg(&chip->intf0->dev, ...) idiom is avoided too:
  *    the interface is no longer ours, so the attribution would be wrong.
+ *  - The URBs must already be dead. jockey3_disconnect() kills them, and so
+ *    does probe's error path, both before the card is released.
  */
 static void jockey3_free_resources(struct jockey3_chip *chip)
 {
+	int i;
+
+	for (i = 0; i < JOCKEY3_N_URBS; i++) {
+		usb_free_urb(chip->playback.urbs[i]);
+		kfree(chip->playback.bufs[i]);
+		usb_free_urb(chip->capture.urbs[i]);
+		kfree(chip->capture.bufs[i]);
+	}
+	usb_free_urb(chip->midi_in_urb);
+	kfree(chip->midi_in_buf);
+
 	jockey3_release_slot(chip->dev_idx);
 
 	/* Last, reversing jockey3_probe(): everything above may read these. */
@@ -279,6 +954,72 @@ static void jockey3_card_free(struct snd_card *card)
 	jockey3_free_resources(card->private_data);
 }
 
+static int jockey3_init_midi_urb(struct jockey3_chip *chip)
+{
+	struct usb_device *dev = chip->dev;
+
+	chip->midi_in_buf = kmalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+	if (!chip->midi_in_buf)
+		return -ENOMEM;
+
+	chip->midi_in_urb = usb_alloc_urb(0, GFP_KERNEL);
+	if (!chip->midi_in_urb)
+		return -ENOMEM;
+
+	usb_fill_bulk_urb(chip->midi_in_urb, dev,
+			  usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_MIDI_IN),
+			  chip->midi_in_buf, PLOYTEC_PKT_SIZE,
+			  jockey3_midi_in_callback, chip);
+
+	return 0;
+}
+
+static int jockey3_init_playback_urbs(struct jockey3_chip *chip)
+{
+	struct usb_device *dev = chip->dev;
+	int i;
+
+	for (i = 0; i < JOCKEY3_N_URBS; i++) {
+		chip->playback.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		if (!chip->playback.bufs[i])
+			return -ENOMEM;
+
+		chip->playback.urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
+		if (!chip->playback.urbs[i])
+			return -ENOMEM;
+
+		usb_fill_bulk_urb(chip->playback.urbs[i], dev,
+				  usb_sndbulkpipe(dev, PLOYTEC_EP_NUM_PCM_OUT),
+				  chip->playback.bufs[i], PLOYTEC_PKT_SIZE,
+				  jockey3_playback_callback, chip);
+	}
+
+	return 0;
+}
+
+static int jockey3_init_capture_urbs(struct jockey3_chip *chip)
+{
+	struct usb_device *dev = chip->dev;
+	int i;
+
+	for (i = 0; i < JOCKEY3_N_URBS; i++) {
+		chip->capture.bufs[i] = kzalloc(PLOYTEC_PKT_SIZE, GFP_KERNEL);
+		if (!chip->capture.bufs[i])
+			return -ENOMEM;
+
+		chip->capture.urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
+		if (!chip->capture.urbs[i])
+			return -ENOMEM;
+
+		usb_fill_bulk_urb(chip->capture.urbs[i], dev,
+				  usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_PCM_IN),
+				  chip->capture.bufs[i], PLOYTEC_PKT_SIZE,
+				  jockey3_capture_callback, chip);
+	}
+
+	return 0;
+}
+
 static bool jockey3_has_bulk_endpoint(struct usb_interface *intf, u8 ep_num, bool out)
 {
 	struct usb_host_interface *alts;
@@ -397,11 +1138,36 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	chip->intf1 = usb_get_intf(intf1);
 	chip->flags = 0;
 
+	spin_lock_init(&chip->midi_lock);
+	spin_lock_init(&chip->playback.lock);
+	spin_lock_init(&chip->capture.lock);
+
+	init_usb_anchor(&chip->playback.anchor);
+	init_usb_anchor(&chip->capture.anchor);
+
 	/*
 	 * From here on every failure goes to err_free_card, and the card slot is
 	 * given back by jockey3_free_resources() rather than by err_free_idx.
 	 */
 	card->private_free = jockey3_card_free;
+	/*
+	 * card->private_data is zeroed by snd_card_new(), but be explicit:
+	 * this one is load-bearing for the stop bookkeeping.
+	 */
+	atomic_set(&chip->playback.urbs_in_flight, 0);
+	atomic_set(&chip->capture.urbs_in_flight, 0);
+
+	ret = jockey3_init_midi_urb(chip);
+	if (ret < 0)
+		goto err_free_card;
+
+	ret = jockey3_init_playback_urbs(chip);
+	if (ret < 0)
+		goto err_free_card;
+
+	ret = jockey3_init_capture_urbs(chip);
+	if (ret < 0)
+		goto err_free_card;
 
 	/* Interface 1 owns the capture endpoint (0x86) */
 	ret = usb_driver_claim_interface(&jockey3_driver, intf1, chip);
@@ -426,10 +1192,11 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 
 err_free_card:
 	/*
-	 * Same order as jockey3_disconnect(): latch DISCONNECTED, and only then
-	 * let go of interface 1 and the card. All of it is safe on a half-built
-	 * chip -- everything jockey3_free_resources() touches is NULL until it
-	 * is allocated.
+	 * Same order as jockey3_disconnect(): latch DISCONNECTED, kill the URBs,
+	 * and only then let go of interface 1 and the card. All of it is safe on
+	 * a half-built chip -- the locks and anchors are initialized above with
+	 * no failure point between, and everything jockey3_free_resources()
+	 * touches is NULL until it is allocated.
 	 *
 	 * snd_card_free_when_closed() rather than snd_card_free(), as in
 	 * jockey3_disconnect(); see DOC: Resource lifetime.
@@ -441,6 +1208,7 @@ static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id
 	 */
 	usb_set_intfdata(intf, NULL);
 	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
+	jockey3_stop_urbs(chip);
 	usb_driver_release_interface(&jockey3_driver, intf1);
 	snd_card_free_when_closed(card);
 	return ret;
@@ -472,6 +1240,8 @@ static void jockey3_disconnect(struct usb_interface *intf)
 	if (chip && !test_and_set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags)) {
 		other = intf == chip->intf0 ? chip->intf1 : chip->intf0;
 
+		jockey3_stop_urbs(chip);
+
 		/*
 		 * Release the other interface here, not from card->private_free:
 		 * that runs when the last file descriptor is closed, by which time
@@ -506,6 +1276,21 @@ MODULE_DEVICE_TABLE(usb, jockey3_ids);
 
 static struct usb_driver jockey3_driver = {
 	.name = "snd-reloop-jockey3",
+	/*
+	 * Tear our own URBs down rather than having the core do it first.
+	 *
+	 * Without this, usb_unbind_interface() calls usb_disable_interface()
+	 * before jockey3_disconnect(), so on an ordinary module unload the whole
+	 * ring retires with -ESHUTDOWN while the driver still believes it is
+	 * running -- indistinguishable, from inside the completion handler, from
+	 * an endpoint torn down behind our back. jockey3_disconnect() already
+	 * kills every URB, which is exactly the contract this flag asks for.
+	 *
+	 * It applies only while the device is still attached; on a physical
+	 * unplug the core kills the URBs first regardless, which is why the
+	 * completion path also tests USB_STATE_NOTATTACHED.
+	 */
+	.soft_unbind = 1,
 	.probe = jockey3_probe,
 	.disconnect = jockey3_disconnect,
 	.id_table = jockey3_ids
diff --git a/sound/usb/jockey3/ploytec_proto.c b/sound/usb/jockey3/ploytec_proto.c
index 56041128d9733..c4f90da8bff27 100644
--- a/sound/usb/jockey3/ploytec_proto.c
+++ b/sound/usb/jockey3/ploytec_proto.c
@@ -199,3 +199,156 @@ int ploytec_initialize_device(struct usb_interface *intf, bool bounce_alt0, u32
 
 	return ploytec_get_status(intf, &status);
 }
+
+/**
+ * ploytec_start_streaming - Trigger the device to start streaming
+ * @intf: USB interface
+ *
+ * Reads the status byte and writes it back with the STREAMING bit set. The
+ * write is unconditional, which is the whole point: the device already
+ * reports STREAMING set after a rate change, so a conditional write would
+ * never be issued there at all. Ending a rate change with a second status
+ * read instead left the capture endpoint failing to restart after roughly one
+ * rate change in six, so the write evidently does more than set a bit -- see
+ * re/rate_change_stall.md.
+ *
+ * The vendors do not read the status back afterwards, so neither do we.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ploytec_start_streaming(struct usb_interface *intf)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	u8 status;
+	int ret;
+
+	ret = ploytec_get_status(intf, &status);
+	if (ret < 0)
+		return ret;
+	dev_dbg(&intf->dev, "Start Streaming: Status: 0x%02x\n", status);
+
+	return usb_control_msg_send(dev, 0, PLOYTEC_SET_STATUS, PLOYTEC_SET_STATUS_TYPE,
+				    status | PLOYTEC_STATUS_STREAMING,
+				    0, NULL, 0, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+}
+
+/**
+ * ploytec_get_rate - Read hardware sample rate
+ * @intf: USB interface
+ * @index: wIndex to read from -- PLOYTEC_RATE_IDX_DEVICE before programming,
+ *	PLOYTEC_RATE_IDX_PCM_IN to verify afterwards
+ * @rate: Pointer to store the rate
+ *
+ * The wIndex is not cosmetic. The device answers both forms: the vendor
+ * drivers read the live rate device-wide and always verify against the
+ * capture endpoint.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ploytec_get_rate(struct usb_interface *intf, u16 index, u32 *rate)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	u8 buf[3];
+	int ret;
+
+	ret = usb_control_msg_recv(dev, 0, PLOYTEC_REQ_GET_RATE, PLOYTEC_REQ_GET_RATE_TYPE,
+				   0x0100, index,
+				   buf, 3, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	*rate = (u32)buf[0] | ((u32)buf[1] << 8) | ((u32)buf[2] << 16);
+	return 0;
+}
+
+/**
+ * ploytec_set_rate - Set hardware sample rate
+ * @intf: USB interface
+ * @rate: Sample rate in Hz
+ * @cold_init: true when this programs the rate as part of bringing the device
+ *	up, false when it changes the rate of a device already running
+ *
+ * The vendor drivers use two shapes here, and the difference is not cosmetic.
+ * A cold init starts programming the rate after a short gap; a rate change
+ * waits longer, writes once, pauses, then repeats the burst. Both end the
+ * burst on the capture endpoint and verify from it, which is the invariant
+ * that holds across every captured vendor sequence on both platforms; the
+ * write count itself is not load-bearing. The sleeps below stand in for
+ * windows in which the vendor host sends nothing at all -- it is waiting, not
+ * polling. See re/usb/init_timing_comparison.md.
+ *
+ * Return: 0 on success, %-EIO if the device reads back another rate than it was
+ * given, or the error of the control transfer that failed.
+ */
+int ploytec_set_rate(struct usb_interface *intf, u32 rate, bool cold_init)
+{
+	static const u16 burst_index[] = {
+		PLOYTEC_RATE_IDX_PCM_IN,
+		PLOYTEC_RATE_IDX_PCM_OUT,
+		PLOYTEC_RATE_IDX_PCM_IN,
+		PLOYTEC_RATE_IDX_PCM_OUT,
+		PLOYTEC_RATE_IDX_PCM_IN,
+	};
+	struct usb_device *dev = interface_to_usbdev(intf);
+	u8 buf[3];
+	u32 current_hw_rate = 0;
+	unsigned int i;
+	int ret;
+
+	dev_dbg(&intf->dev, "Setting rate %u Hz (%s)\n",
+		rate, cold_init ? "cold init" : "rate change");
+
+	buf[0] = rate & 0xFF;
+	buf[1] = (rate >> 8) & 0xFF;
+	buf[2] = (rate >> 16) & 0xFF;
+
+	if (cold_init) {
+		/* A fresh device gets a short gap and no separate first write. */
+		usleep_range(14000, 15000);
+	} else {
+		/* A rate change waits before touching the rate at all. */
+		usleep_range(50000, 51000);
+
+		ret = usb_control_msg_send(dev, 0, PLOYTEC_SET_RATE, PLOYTEC_SET_RATE_TYPE,
+					   0x0100, PLOYTEC_RATE_IDX_PCM_IN,
+					   buf, 3, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+		if (ret < 0) {
+			dev_err(&intf->dev, "Failed to set rate on EP 0x86: %d\n", ret);
+			return ret;
+		}
+
+		/* Write once, pause, then repeat the burst. */
+		usleep_range(10000, 11000);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(burst_index); i++) {
+		ret = usb_control_msg_send(dev, 0, PLOYTEC_SET_RATE, PLOYTEC_SET_RATE_TYPE,
+					   0x0100, burst_index[i],
+					   buf, 3, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+		if (ret < 0) {
+			dev_err(&intf->dev, "Failed to set rate on EP 0x%02x: %d\n",
+				burst_index[i], ret);
+			return ret;
+		}
+	}
+
+	ret = ploytec_get_rate(intf, PLOYTEC_RATE_IDX_PCM_IN, &current_hw_rate);
+	if (ret < 0)
+		return ret;
+	if (current_hw_rate != rate) {
+		dev_err(&intf->dev, "Rate mismatch! Requested %u Hz, Hardware at %u Hz\n",
+			rate, current_hw_rate);
+		return -EIO;
+	}
+	dev_dbg(&intf->dev, "Rate verified as %u Hz\n", current_hw_rate);
+
+	/*
+	 * Every vendor sequence goes quiet between verifying the rate and
+	 * programming the status byte, which is the caller's next step in
+	 * ploytec_start_streaming(). The window does not vary with the rate,
+	 * so there is nothing to scale.
+	 */
+	usleep_range(50000, 51000);
+
+	return 0;
+}
diff --git a/sound/usb/jockey3/ploytec_proto.h b/sound/usb/jockey3/ploytec_proto.h
index 6250d51f5886a..0f3b67b38e1f3 100644
--- a/sound/usb/jockey3/ploytec_proto.h
+++ b/sound/usb/jockey3/ploytec_proto.h
@@ -30,10 +30,28 @@
 #define PLOYTEC_EP_NUM_MIDI_IN		0x03	// MIDI In (EP 0x83)
 
 /* Protocol Commands */
+#define PLOYTEC_SET_RATE		0x01	// bRequest to set sample rate
+#define PLOYTEC_SET_RATE_TYPE		0x22	// bmRequestType to set sample rate
+#define PLOYTEC_SET_STATUS		0x49	// bRequest to set device status
+#define PLOYTEC_SET_STATUS_TYPE		0x40	// bmRequestType to set device status
 #define PLOYTEC_REQ_STATUS		0x49	// bRequest to get device status
 #define PLOYTEC_REQ_STATUS_TYPE		0xC0	// bmRequestType to get device status
 #define PLOYTEC_REQ_FIRMWARE		0x56	// bRequest to get firmware version
 #define PLOYTEC_REQ_FIRMWARE_TYPE	0xC0	// bmRequestType to get firmware version
+#define PLOYTEC_REQ_GET_RATE		0x81	// bRequest to get current sample rate
+#define PLOYTEC_REQ_GET_RATE_TYPE	0xA2	// bmRequestType to get current sample rate
+
+/*
+ * wIndex values for the rate requests: zero addresses the device as a whole,
+ * an endpoint address addresses one stream. Both forms are needed -- see
+ * re/protocol_analysis.md.
+ */
+#define PLOYTEC_RATE_IDX_DEVICE		0x0000	// device-wide, used before programming
+#define PLOYTEC_RATE_IDX_PCM_IN		(PLOYTEC_EP_NUM_PCM_IN | USB_DIR_IN)	// 0x86
+#define PLOYTEC_RATE_IDX_PCM_OUT	(PLOYTEC_EP_NUM_PCM_OUT)		// 0x05
+
+/* Status Bits (bits 0-4 are observed but not understood, and unused) */
+#define PLOYTEC_STATUS_STREAMING	0x20
 
 /* Timeout for the EP0 control transfers above, in milliseconds */
 #define PLOYTEC_CTRL_TIMEOUT_MS		2000
@@ -48,6 +66,9 @@
  * embedded struct device is bound to.
  */
 int ploytec_initialize_device(struct usb_interface *intf, bool bounce_alt0, u32 *fw_version);
+int ploytec_start_streaming(struct usb_interface *intf);
+int ploytec_get_rate(struct usb_interface *intf, u16 index, u32 *rate);
+int ploytec_set_rate(struct usb_interface *intf, u32 rate, bool cold_init);
 int ploytec_get_firmware(struct usb_interface *intf, u32 *fw_version);
 int ploytec_get_status(struct usb_interface *intf, u8 *status);
 bool ploytec_ctrl_ep_unresponsive(int err);
-- 
2.47.3

