Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272507;
	b=Uaukes8LAB0ht6fhEjej0KhyDFDgsmhFANvD5fx6MgAE12ho32abgK4Zx+HLWzz5v4Ke
	 hXOGpXp7Xr1sfGWt7S9ddAmrSAX9sXAjus7EjxTc+sGKY1v65Tk6R5KgCzoLjF1mVGOfL
	 1e+J217jCPMD+nSV71xkiVURVczmBhxPg8P29BACOY1yw7cxoooCWXzM2m37+3+VsaJf6
	 63j8X5rMBWNYmcteC/7Q6nF+CVLMR/5mIja/ogI+m1UhUUBG9EhS17LsqO16Cyrv6l97X
	 N5WiZrlGjo1VbNSH/Ho8PRs6ZH/ggII/dIRLmJkkJPN26rxpLNiLK0Ks1qKFlFXYoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AJQJBXJ5H4lUI46F556mY9Ml+aV9vnDLGHgzeqHodp0=;
	b=LFkNm3lZec7bd08eEi8scdvk3j12s+BXsxmD/Nzf4gkDYlM+9AbfLY0aOO90P5sA/UqH
	 b3lMnRbHoDeVsPpD3A/Ot36EOiOBxrYUopy6j4GawFMuCzhVz7lQxq/LGuvgn/Rk6nfis
	 GRox1UqixOwdlSJIcBsTfi34yo94A9W66BhfMTZ5a3kqic8mwxI9yXe4FGrNSUa5CZtGR
	 IrP0plPHn9sINyO0hjTYkvfLBRDNNc7hsQEczgyW5kwnF6zLVi7B54mh8jICjcP3FWuZ1
	 b6y5v4JD1ma+GYpb3yMI++3R9hi3mMTGg429871EWmrYw0BF6bdmn6I1ux1PgUjnWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRN7odr6;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BF3606A321
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRN7odr6
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68025ff7ea2so3069062d50.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272506; x=1797877306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AJQJBXJ5H4lUI46F556mY9Ml+aV9vnDLGHgzeqHodp0=;
        b=NRN7odr612C2Rzv4t9OKeqIwydtsRTb/wjSIDI34ReEkrMiQshawZXo+1k8bqoiFBc
         rdnQ/MLKV1cfnYmlVMaG7EgYxCimZPkVNQYAheEGTQ3Z62jrgDcig/79BtoB+aVvc37M
         0PudNuvCsNq84WC+BHwRWWSmK/Yvf4h0GQ57/2J0vECgWoAYXt7F+ckWUu41CjNwATbR
         MJg5ibxQbfLvX5cKSxyL/eBt+JWFAZGP82IaNHQ1SvhNEweJYM1vRfAjPeM9Y8RTs/m9
         lmIv66kzWLwRFAVLLyiDjx9d6v+XnmnGtCuKL4NtDjFWMKtjNlcVW8pWDRqYzhlEw0j2
         VBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272506; x=1797877306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AJQJBXJ5H4lUI46F556mY9Ml+aV9vnDLGHgzeqHodp0=;
        b=kzbNOM0GcfflWdBb9KlG6spuxfMgwGwZ6r/fiVqIJ8MSstNdaI3/rEwuBuC0g/m0rC
         gf9YOIrf5L/cbnum+MWlwvkhVlNp7/zWevO25hoaye5h/9EVMe9qQ/j+ASHzC1B9IcaD
         YvxZ5IM1rqwLlP3M0iPFA6aNoRQZxCMLvbQIq7SaQD0fNgLqPr5aErFKfURm+xz3B+om
         xZw9gWylz1fhXgY6mH556NaH7DOq/I2JPwXST7hcBJ1yNPgFZwFNU4ITdvPN2Q2+QFLl
         gbl4WIrb+9WYIKAN3xUZf96Bn2XguPcInRMZSHC75nBjB+TzbUkhrZQmLV57oW804T0W
         j/Pw==
X-Forwarded-Encrypted: i=1; AL+hErGKZhtY4AyNy9KHNMadJW0tloeTog/inzvjZvo0odqZGq7evocv2Z7FXrT0zDiNz4QVJE2xhcBJvUtbmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFM1eDKnR5b2KS5rv+Ry4AU9SU/MSymQ+GJFcgyhVTpwQ+b75v
	4T8rTKgl0Fk6QBpDVFZFFgCx+yT0ZD+wGCIJtvtI8usg5XwXWMrrZEfZ
X-Gm-Gg: AZFdTZeF++t4aBKFdJHgl/+i3fHwLlrq1pfYzvtHKKsNgId9jNaQcs3FUzkQIn2jms9
	wgTiJkhzytIZ9T9sId73e2PTYdBUHoeadpHJeYyJ8ryL+/PXhZr78rMomV1JgAf8Dn6Ws5jhYpE
	v2UXt4I9liZ7a1eKmGlQAuNjbKZmCR6vc2mndqEEMEeh0YncosB7ny6vGArR6ZubMlb06Li4nPx
	x+3IqjDjWHyWkhG5DaSVSkhtXwSAB5Qef0l1edmFR80jyWLCzteZSIeL59rkNaFhxdxswzerRWU
	K3H0FGqFQg5KCkluXvO58FRfAcL/iVv0oDYUHtEeXQ+9rNYqrQn4iMKgAqvS2UJWnTvLxpiXSa+
	VmXNRRMMK3sNwWCEM2y3Y+sZh3c9kT8MssRqyRTTpueb/ylL7Go0Fe+LiUdfwaZm/HCA/WQCmo8
	fqbvccreKP5W+MgdUZqDkgiWloVZsic2LBf0GHqMC5VJMjT5eUJc/F3/AqBY5BKTzf+V0aqGSKK
	ix8A1o6TbULUCk+ghtSVGWPf8JSau8jBEAHOi2lD81Xf1f1KvvCuD7MCwP9aWvIFZWHNlasqdsh
	CKqcaU+HfAxGQQiWsbvYlfcQcS/yio5VkuVymTAHk8GGDY9i4IC8krzli1Q9wKana9X0zWrG/ip
	dCTtkLE2qIyhg6uSBGMSWOln2P64P9/+0FuKGMSwhHq/oU5pOkjGk8BPxGM/OTA==
X-Received: by 2002:a05:690e:484a:b0:67d:e5df:7fa5 with SMTP id 956f58d0204a3-680644f772fmr1154920d50.135.1797272505531;
        Mon, 14 Dec 2026 10:21:45 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:45 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 04/13] ALSA: jockey3: Add PCM capture
Date: Mon, 14 Dec 2026 14:20:50 -0400
Message-ID: <20261214182100.412414-5-fvdpol@gmail.com>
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

Add the 6-channel, 24-bit capture stream and the decoder for the
Ploytec capture frame.

The capture URBs have been running since the transport patch. Their
completion handler now decodes each packet into the ALSA buffer while
the stream is triggered, with the same locking and safe-zone rules as
playback.

The capture channels are two stereo line inputs and a microphone. None
of them is a speaker position, so the channel map leaves all of them
unpositioned.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c       | 138 ++++++++++++++++++++++++++++--
 sound/usb/jockey3/ploytec_codec.c |  66 +++++++++++++-
 sound/usb/jockey3/ploytec_codec.h |   9 +-
 3 files changed, 204 insertions(+), 9 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 7344221c419f9..6e823c2264884 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -77,7 +77,7 @@ MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
  * - EP 0x83 IN:  MIDI input
  *
  * Audio is not sample-interleaved but bit-plane interleaved; see
- * ploytec_codec.c for the wire format and the encode implementation.
+ * ploytec_codec.c for the wire format and the encode/decode implementations.
  *
  * URBs run free for the lifetime of the device rather than being started and
  * stopped around PCM use: the playback stream must keep flowing because it
@@ -342,6 +342,60 @@ static bool jockey3_process_out_packet(struct jockey3_chip *chip, u8 *urb_buf)
 	return false;
 }
 
+static bool jockey3_process_in_packet(struct jockey3_chip *chip, const u8 *urb_buf)
+{
+	struct snd_pcm_substream *substream = chip->capture.substream;
+	struct jockey3_pcm_urb_stream *urb_stream = &chip->capture;
+	struct snd_pcm_runtime *runtime;
+	unsigned int pcm_buffer_size;
+	unsigned int alsa_frame_size;
+	unsigned int frames_in_batch;
+	unsigned int bytes_left;
+	int f = 0;
+
+	if (unlikely(!substream || !substream->runtime))
+		return false;
+
+	runtime = substream->runtime;
+	if (unlikely(!runtime->dma_area))
+		return false;
+
+	pcm_buffer_size = snd_pcm_lib_buffer_bytes(substream);
+	alsa_frame_size = runtime->channels * 3; // 6 * 3 = 18 bytes
+
+	while (f < PLOYTEC_CAPTURE_FRAMES) {
+		frames_in_batch = PLOYTEC_CAPTURE_FRAMES - f;
+		bytes_left = pcm_buffer_size - urb_stream->dma_off;
+
+		/* Respect circular buffer wrap-around */
+		if (bytes_left < frames_in_batch * alsa_frame_size)
+			frames_in_batch = bytes_left / alsa_frame_size;
+
+		if (frames_in_batch == 0)
+			break;
+
+		ploytec_decode_batch(runtime->dma_area + urb_stream->dma_off,
+				     urb_buf + f * PLOYTEC_CAPTURE_FRAME_SIZE,
+				     frames_in_batch);
+
+		/* Advance pointers */
+		urb_stream->dma_off += frames_in_batch * alsa_frame_size;
+		if (urb_stream->dma_off >= pcm_buffer_size)
+			urb_stream->dma_off -= pcm_buffer_size;
+
+		urb_stream->period_off += frames_in_batch * alsa_frame_size;
+
+		f += frames_in_batch;
+	}
+
+	if (urb_stream->period_off >= runtime->period_size * alsa_frame_size) {
+		urb_stream->period_off %= runtime->period_size * alsa_frame_size;
+		return true;
+	}
+
+	return false;
+}
+
 enum jockey3_urb_state {
 	JOCKEY3_URB_OK,		/* completed normally */
 	JOCKEY3_URB_STOPPED,	/* teardown in progress; return without resubmitting */
@@ -529,7 +583,10 @@ static void jockey3_capture_callback(struct urb *urb)
 {
 	struct jockey3_chip *chip = urb->context;
 	struct jockey3_pcm_urb_stream *urb_stream = &chip->capture;
+	struct snd_pcm_substream *substream = NULL;
+	bool period_elapsed = false;
 	bool data_valid = true;
+	bool active = false;
 	bool stopping;
 	int ret;
 
@@ -554,11 +611,39 @@ static void jockey3_capture_callback(struct urb *urb)
 	if (unlikely(jockey3_is_disconnected(chip)))
 		return;
 
-	ret = 0;
+	if (data_valid && unlikely(urb->actual_length < PLOYTEC_PKT_SIZE)) {
+		dev_err_ratelimited(&chip->intf0->dev,
+				    "Capture URB too small: %d; required at least %d\n",
+				    urb->actual_length, PLOYTEC_PKT_SIZE);
+		data_valid = false;
+	}
+
+	/* Step 1: Safely fetch the pointer and join the safe zone */
 	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
 		if (data_valid && urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS)
 			urb_stream->consec_errors = 0;
 
+		if (data_valid && !urb_stream->consec_errors &&
+		    !urb_stream->stopping &&
+		    urb_stream->running && urb_stream->substream) {
+			urb_stream->callbacks_active++;
+			active = true;
+			substream = urb_stream->substream;
+
+			period_elapsed = jockey3_process_in_packet(chip, urb->transfer_buffer);
+		}
+	}
+
+	/* Step 2: the safe zone, as in jockey3_playback_callback() */
+	if (period_elapsed && substream)
+		snd_pcm_period_elapsed(substream);
+
+	ret = 0;
+	scoped_guard(spinlock_irqsave, &urb_stream->lock) {
+		/* Leave the safe zone; last one out wakes any waiter */
+		if (active && !--urb_stream->callbacks_active)
+			wake_up(&urb_stream->drain_wait);
+
 		/* Resubmit or stop, as in jockey3_playback_callback() */
 		if (!urb_stream->stopping && !jockey3_is_disconnected(chip) &&
 		    urb_stream->consec_errors < JOCKEY3_MAX_URB_ERRORS) {
@@ -1032,6 +1117,26 @@ static const struct snd_pcm_hardware jockey3_pcm_hw_playback = {
 	.periods_max		= 1024,
 };
 
+static const struct snd_pcm_hardware jockey3_pcm_hw_capture = {
+	.info			= JOCKEY3_PCM_INFO,
+	.formats		= SNDRV_PCM_FMTBIT_S24_3LE,
+	.rates			= JOCKEY3_PCM_RATES,
+	.rate_min		= 44100,
+	.rate_max		= 44100,
+	.channels_min		= 6,
+	.channels_max		= 6,
+	.buffer_bytes_max	= 1024 * 1024,
+	/*
+	 * One capture URB carries one packet of 8 frames * 6 channels * 3 bytes
+	 * = 144 bytes; see the playback .period_bytes_min comment above for why
+	 * the minimum must cover at least one packet.
+	 */
+	.period_bytes_min	= PLOYTEC_CAPTURE_FRAMES * PLOYTEC_CAPTURE_PCM_FRAME_SIZE,
+	.period_bytes_max	= 512 * 1024,
+	.periods_min		= 2,
+	.periods_max		= 1024,
+};
+
 static int jockey3_pcm_open(struct snd_pcm_substream *substream)
 {
 	struct jockey3_chip *chip = snd_pcm_substream_chip(substream);
@@ -1045,7 +1150,8 @@ static int jockey3_pcm_open(struct snd_pcm_substream *substream)
 	if (jockey3_is_disconnected(chip))
 		return -ENODEV;
 
-	runtime->hw = jockey3_pcm_hw_playback;
+	runtime->hw = substream->stream == SNDRV_PCM_STREAM_PLAYBACK ?
+		      jockey3_pcm_hw_playback : jockey3_pcm_hw_capture;
 
 	/* The period accounting assumes a whole number of periods per buffer */
 	ret = snd_pcm_hw_constraint_integer(runtime, SNDRV_PCM_HW_PARAM_PERIODS);
@@ -1458,9 +1564,15 @@ static int jockey3_validate_endpoints(struct usb_interface *intf0, struct usb_in
  *
  * The one exception is the playback Master pair, which is marked FL/FR so that
  * userspace (PipeWire and friends) can identify the device's primary output.
+ * There is no equivalent notion for the inputs, so capture is left entirely
+ * unpositioned.
  *
  * Physical layout:
  *   Playback: 1-2 Master Out L/R, 3-4 Headphone L/R
+ *   Capture:  1-2 Input 1 L/R, 3-4 Input 2 L/R, 5-6 Microphone
+ *
+ * The microphone is mono: the balanced input stage feeds the same analog
+ * signal to both converters, so channels 5 and 6 carry identical content.
  */
 static const struct snd_pcm_chmap_elem jockey3_playback_chmap[] = {
 	{ .channels = 4,
@@ -1469,9 +1581,17 @@ static const struct snd_pcm_chmap_elem jockey3_playback_chmap[] = {
 	{ }
 };
 
+static const struct snd_pcm_chmap_elem jockey3_capture_chmap[] = {
+	{ .channels = 6,
+	  .map = { SNDRV_CHMAP_UNKNOWN, SNDRV_CHMAP_UNKNOWN,
+		   SNDRV_CHMAP_UNKNOWN, SNDRV_CHMAP_UNKNOWN,
+		   SNDRV_CHMAP_UNKNOWN, SNDRV_CHMAP_UNKNOWN } },
+	{ }
+};
+
 static int jockey3_init_pcm(struct jockey3_chip *chip)
 {
-	int ret = snd_pcm_new(chip->card, CARD_NAME " Audio", 0, 1, 0, &chip->pcm);
+	int ret = snd_pcm_new(chip->card, CARD_NAME " Audio", 0, 1, 1, &chip->pcm);
 
 	if (ret < 0)
 		return ret;
@@ -1479,10 +1599,16 @@ static int jockey3_init_pcm(struct jockey3_chip *chip)
 	strscpy(chip->pcm->name, CARD_NAME " Audio", sizeof(chip->pcm->name));
 	chip->pcm->private_data = chip;
 	snd_pcm_set_ops(chip->pcm, SNDRV_PCM_STREAM_PLAYBACK, &jockey3_pcm_ops);
+	snd_pcm_set_ops(chip->pcm, SNDRV_PCM_STREAM_CAPTURE, &jockey3_pcm_ops);
 	snd_pcm_set_managed_buffer_all(chip->pcm, SNDRV_DMA_TYPE_VMALLOC, NULL, 0, 0);
 
-	return snd_pcm_add_chmap_ctls(chip->pcm, SNDRV_PCM_STREAM_PLAYBACK,
-				      jockey3_playback_chmap, 4, 0, NULL);
+	ret = snd_pcm_add_chmap_ctls(chip->pcm, SNDRV_PCM_STREAM_PLAYBACK,
+				     jockey3_playback_chmap, 4, 0, NULL);
+	if (ret < 0)
+		return ret;
+
+	return snd_pcm_add_chmap_ctls(chip->pcm, SNDRV_PCM_STREAM_CAPTURE,
+				      jockey3_capture_chmap, 6, 0, NULL);
 }
 
 static void jockey3_setup_card_names(struct jockey3_chip *chip, int driver_info)
diff --git a/sound/usb/jockey3/ploytec_codec.c b/sound/usb/jockey3/ploytec_codec.c
index 2c431853b8434..6cbbc26ac5cac 100644
--- a/sound/usb/jockey3/ploytec_codec.c
+++ b/sound/usb/jockey3/ploytec_codec.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
  *   ALSA driver for Reloop Jockey 3 devices
- *   Ploytec PCM encoding functions for the S24_3LE format (3 bytes per sample)
+ *   Ploytec PCM encoding/decoding functions for the S24_3LE format (3 bytes per sample)
  *
  *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
  */
@@ -85,6 +85,55 @@ static inline void ploytec_encode_s24_3le(u8 *dest, const u8 *src)
 	}
 }
 
+/**
+ * ploytec_decode_s24_3le() - Decode 64-byte Ploytec frame to 6-channel S24_3LE
+ * @dest: 18-byte destination buffer (6 channels * 3 bytes)
+ * @src: 64-byte source buffer
+ *
+ * Ploytec Bit-Plane Interleaving (Capture):
+ * Similar to encoding, the capture path interleaves 3 pairs of channels
+ * into bit-planes (bit 0, 1, and 2 of each byte).
+ * - Bytes 0x00-0x17: Pair 1 (bits 0,1,2)
+ * - Bytes 0x20-0x37: Pair 2 (bits 0,1,2)
+ */
+static inline void ploytec_decode_s24_3le(u8 *dest, const u8 *src)
+{
+	int i;
+
+	memset(dest, 0, 18);
+	for (i = 0; i < 8; i++) {
+		/* Channel 1: odd channel 1 (bit 0 of bytes 0x00-0x17) */
+		dest[0x00] |= ((src[0x10 + i] & 0x01) << (7 - i));	// Ch1 LSB byte
+		dest[0x01] |= ((src[0x08 + i] & 0x01) << (7 - i));
+		dest[0x02] |= ((src[0x00 + i] & 0x01) << (7 - i));	// Ch1 MSB byte
+
+		/* Channel 2: even channel 2 (bit 0 of bytes 0x20-0x37) */
+		dest[0x03] |= ((src[0x30 + i] & 0x01) << (7 - i));
+		dest[0x04] |= ((src[0x28 + i] & 0x01) << (7 - i));
+		dest[0x05] |= ((src[0x20 + i] & 0x01) << (7 - i));
+
+		/* Channel 3: odd channel 3 (bit 1 of bytes 0x00-0x17) */
+		dest[0x06] |= (((src[0x10 + i] & 0x02) >> 1) << (7 - i));
+		dest[0x07] |= (((src[0x08 + i] & 0x02) >> 1) << (7 - i));
+		dest[0x08] |= (((src[0x00 + i] & 0x02) >> 1) << (7 - i));
+
+		/* Channel 4: even channel 4 (bit 1 of bytes 0x20-0x37) */
+		dest[0x09] |= (((src[0x30 + i] & 0x02) >> 1) << (7 - i));
+		dest[0x0A] |= (((src[0x28 + i] & 0x02) >> 1) << (7 - i));
+		dest[0x0B] |= (((src[0x20 + i] & 0x02) >> 1) << (7 - i));
+
+		/* Channel 5: odd channel 5 (bit 2 of bytes 0x00-0x17) */
+		dest[0x0C] |= (((src[0x10 + i] & 0x04) >> 2) << (7 - i));
+		dest[0x0D] |= (((src[0x08 + i] & 0x04) >> 2) << (7 - i));
+		dest[0x0E] |= (((src[0x00 + i] & 0x04) >> 2) << (7 - i));
+
+		/* Channel 6: even channel 6 (bit 2 of bytes 0x20-0x37) */
+		dest[0x0F] |= (((src[0x30 + i] & 0x04) >> 2) << (7 - i));
+		dest[0x10] |= (((src[0x28 + i] & 0x04) >> 2) << (7 - i));
+		dest[0x11] |= (((src[0x20 + i] & 0x04) >> 2) << (7 - i));
+	}
+}
+
 /**
  * ploytec_encode_batch() - Encode a number of 4-channel S24_3LE to 48-byte Ploytec frames
  * @dest: n_frames * 48-byte destination buffer (Ploytec playback frame)
@@ -99,3 +148,18 @@ void ploytec_encode_batch(u8 *dest, const u8 *src, const int n_frames)
 		src += PLOYTEC_PLAYBACK_PCM_FRAME_SIZE;
 	}
 }
+
+/**
+ * ploytec_decode_batch() - Decode a number of 64-byte Ploytec frames to 6-channel S24_3LE
+ * @dest: n_frames * 18-byte destination buffer (6 channels * 3 bytes)
+ * @src: n_frames * 64-byte source buffer
+ * @n_frames: number of frames to process in this batch
+ */
+void ploytec_decode_batch(u8 *dest, const u8 *src, const int n_frames)
+{
+	for (int f = 0; f < n_frames; f++) {
+		ploytec_decode_s24_3le(dest, src);
+		dest += PLOYTEC_CAPTURE_PCM_FRAME_SIZE;
+		src += PLOYTEC_CAPTURE_FRAME_SIZE;
+	}
+}
diff --git a/sound/usb/jockey3/ploytec_codec.h b/sound/usb/jockey3/ploytec_codec.h
index 32660f1b4350a..0ee0d38099bf2 100644
--- a/sound/usb/jockey3/ploytec_codec.h
+++ b/sound/usb/jockey3/ploytec_codec.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0-or-later */
 /*
  *   ALSA driver for Reloop Jockey 3 devices
- *   Ploytec PCM encoding functions for the S24_3LE format (3 bytes per sample)
+ *   Ploytec PCM encoding/decoding functions for the S24_3LE format (3 bytes per sample)
  *
  *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
  */
@@ -12,7 +12,7 @@
 #include <linux/types.h>
 
 /*
- * Playback: 4 channels of S24_3LE (3 bytes/sample).
+ * Playback: 4 channels, capture: 6 channels, both S24_3LE (3 bytes/sample).
  * The *_FRAME_SIZE values are the Ploytec wire format; the *_PCM_FRAME_SIZE
  * values are the corresponding ALSA-side frame.
  */
@@ -20,7 +20,12 @@
 #define PLOYTEC_PLAYBACK_FRAME_SIZE	48
 #define PLOYTEC_PLAYBACK_PCM_FRAME_SIZE	12	// 4 channels * 3 bytes
 
+#define PLOYTEC_CAPTURE_FRAMES		8	// number of samples per frame
+#define PLOYTEC_CAPTURE_FRAME_SIZE	64
+#define PLOYTEC_CAPTURE_PCM_FRAME_SIZE	18	// 6 channels * 3 bytes
+
 /* batching of the sample processing */
 void ploytec_encode_batch(u8 *dest, const u8 *src, const int n_frames);
+void ploytec_decode_batch(u8 *dest, const u8 *src, const int n_frames);
 
 #endif /* __SOUND_USB_JOCKEY3_PLOYTEC_CODEC_H */
-- 
2.47.3

