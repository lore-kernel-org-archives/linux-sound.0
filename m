Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422021;
	b=AmRh3DUfxpmWSztSu6H5D16HDAUbSJBkOVJ1vkV0QRQRllGgc4MDHI9Pdse8o2XgrbxQ
	 ImR/5B0GyBop3c02W+Yms40ePPCvp/+O/cV9FtG95ZCKNK5ONgrqCZ0thq7pVpeV3sfiJ
	 E81A0iqNE70B1/b9yZ/yLK4+INB+LtATWaqUFzJlbqekLEgPZFbVJ4xRjoq57zJPu3aYa
	 XPEI/+3mM97r04PjNoU+KU6oBz9OHmqgnJHMcCaUsrM7n7DZnm2hIS/y+10ljW2RZh0KL
	 pzdQJ+GnftMjw2CfNAQOabn/JIe2Wk0zxsLrBg/tdi3FxnudoVo1utWkddYesCx1Mnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422021;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GyOIOfiDQjuwu7Hln3hjMLVbaLk1hK5x4IoKP6wrOqQ=;
	b=JQPSLqO4/Bk2XL8ZFQ97Kaat3k0GkElIaguqdJsozPXjI3tDsvVBA/0eeRJutPdOpIqy
	 kGBJn/To4RBDAttKiZeSe8Mzmwb8Eq8b1+1vtPYpj+w8eQc3Ile/BYCyx6rCcf/k/G8M3
	 bnvd+KsHBdu5eSQ1Go+Mfr+2lhqThYccKjK5l0LxAn9T204+it8CdTUASzcYB8KN/M+bB
	 vg1//b5XUTdtLeDHpruJhdetOrovNNL69rmQ5ZHMC1xpFrGV0mM+1M4FWIS/KTO9RUAjV
	 vkVgr2hUK5x4bF3Fw9skvbfB3wFn1XThP9V6omOatcKZ9EDgodkUskAgB/GwXS6T51g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt3cN9n1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71104606A31D;
	Wed, 16 Dec 2026 11:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vt3cN9n1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797422021;
	b=USJeZZtR6BnBTrWaQeNiZz/A/QPImwb0xC23H6/UP5tsr+JlQz+KXRx2nsMmZP01G332
	 OwtxfHLUWomweZYrbDh/xL+yaFJ3EcsuQGnovmTzuTUDNSZu0xIE0Z2+dYPhZCgCQooan
	 5YD2y4dzu5XcfAPso4b9rcnYOk0udFa6RUpZ3nllGNIZec4IiPYxos1EQrCn0CFEda/yX
	 hQ3lojfqQbaU3kIHj7gydZbS8QKa1J6K7EPM+SHmUuGdB8neQQh3RyzA2+1Ww7K/kxfCM
	 sbU2+0i7lWrd97UJTs11CCHDoC4vk8RcFRfXCD3taZOxfzubF62mftWHh9MN6Yw430A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797422021;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GyOIOfiDQjuwu7Hln3hjMLVbaLk1hK5x4IoKP6wrOqQ=;
	b=jNCq3R1KsplomcZjwmA2PJD7rEV+CIoP9+ddBbZGOGpxMvhIGC29YDPvc28ieknPedBt
	 WAyEOJ1QGFc/2FDhwAqJCeGScr2i3N6TYNkfw3nJvYPkEwt0eUl3HZUL677PNAFw19RJw
	 aiDBv69fHzpQPwfZiLDUCu382Q5TuBtX1nyCgJUU92P9AU/wxyFLiWO2F8VOwZ6AMdYKT
	 8MLklZK9r1dXRRs4aYfD4cQEXEG4o0mIl0eOGQonpoo+rLJCh9qIw8vPkcH50GaUVtN9t
	 tnWCmd+N292EFGWpCJZrY5ZpCGL2/pFfvsrzjfIGK74bshGtZRgqJeDqYp4Dk7SdwRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1C821F00936;
	Wed, 16 Dec 2026 11:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422021;
	bh=GyOIOfiDQjuwu7Hln3hjMLVbaLk1hK5x4IoKP6wrOqQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=Vt3cN9n1sLwNgIwZlPEZBEeFdVFfVDiSvpDIh6+BgjzZDgqkWK2teHOdOds4z64x8
	 7tlVThBoVxwf55N87anSbeYglly5/fq69frqjZl9MOV0uRVFvs4/2IQHOO939mRYdZ
	 6GjloRPl68vLLkY/jsWFTuIBE4dSXCywJ4lhVxEtUm/vToHqPj5eXq5dulUpbJN2KS
	 NqBPcMhTi+o4w9wN/R9h2BLcYlzo0sJy4rDFOU7JVHoZyW3D+Aq9hiiT2gDD6zL3tW
	 Ol8tXSUNN8F9x9wrcMQVJ1Cyn00gZ4skp0mX9NuEfGCcDJ9/q+FsshYlpIkuxHT7/O
	 fsztonzJt57gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 105FE5467F;
	Wed, 16 Dec 2026 11:53:40 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: aloop: Fix format mismatch bypass via
 paused/suspended capture
Date: Wed, 16 Dec 2026 19:53:38 +0800
Message-ID: <20261216115338.399-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422018; l=7022;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=FZpuH2owkmPz3GJibK0E81Y5wn6WXqFEl+LQDba00UQ=;
 b=wA5RwMEk3b6ZqYrQjmEc2XxUSHA5ApCVazLGAHqcMzLgEohM1JricgMx6F8JCbl4C0Zp8rwKc
 3htj0tiHLvFB2PcA0sAjrm4xqhFDSxKkGHezHk5m0n61/k+xnaKlK61
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In loopback_check_format(), a playback stream starting with parameters
that differ from capture only stops capture when cruntime->state is
SNDRV_PCM_STATE_RUNNING.  If capture is in SNDRV_PCM_STATE_PAUSED or
SNDRV_PCM_STATE_SUSPENDED, playback starts without stopping capture.
Moreover, loopback_trigger() does not call loopback_check_format() on
SNDRV_PCM_TRIGGER_PAUSE_RELEASE or SNDRV_PCM_TRIGGER_RESUME, allowing
the paused capture stream to resume alongside a running playback stream
with incompatible format, rate, channels, or interleaved access mode.

A second window also exists in loopback_trigger(): loopback_check_format()
releases cable->lock before loopback_trigger() re-acquires it to mark the
stream running, while cable->valid updates in loopback_prepare() and
loopback_hw_free() were not serialized with cable->lock.

When playback runs in non-interleaved mode with fewer channels than
capture (for example, 1-channel non-interleaved playback with a 4 KiB
buffer and 32-channel interleaved capture), copy_play_buf_part_n()
iterates over capture's channel count while indexing play->dma_area by
play->channel_buf_n, reading past the end of the vmalloc buffer and
crashing in timer softirq context:

  BUG: unable to handle page fault for address: ffffc90000c30000
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:memcpy+0xc/0x30
  Call Trace:
   copy_play_buf+0x441/0xa20
   loopback_jiffies_timer_pos_update+0x937/0xd90
   loopback_jiffies_timer_function+0x67/0x190

Fix this by:
- Extracting a loopback_params_mismatch() helper and stopping capture in
  loopback_check_format() when capture is RUNNING, PAUSED, or SUSPENDED
  (also clearing capture's cable->running and cable->pause bits for
  non-running states since snd_pcm_stop() skips trigger(STOP) when
  !snd_pcm_running()).
- Calling loopback_check_format() on SNDRV_PCM_TRIGGER_PAUSE_RELEASE and
  SNDRV_PCM_TRIGGER_RESUME, and re-checking capture parameter match under
  cable->lock before enabling capture in START, PAUSE_RELEASE, and RESUME.
- Updating cable->valid under cable->lock in loopback_prepare() and
  loopback_hw_free().

Fixes: 5de9e45fcfcc ("ALSA: snd-aloop - add pause support")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 sound/drivers/aloop.c | 55 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 9 deletions(-)

diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
index 824d320..89392e9 100644
--- a/sound/drivers/aloop.c
+++ b/sound/drivers/aloop.c
@@ -384,6 +384,21 @@ static bool is_access_interleaved(snd_pcm_access_t access)
 	}
 };
 
+static bool loopback_params_mismatch(struct loopback_pcm *dpcm_play,
+				     struct loopback_pcm *dpcm_capt)
+{
+	struct snd_pcm_runtime *runtime = dpcm_play->substream->runtime;
+	struct snd_pcm_runtime *cruntime = dpcm_capt->substream->runtime;
+
+	if (!runtime || !cruntime)
+		return true;
+	return runtime->format != cruntime->format ||
+	       runtime->rate != cruntime->rate ||
+	       runtime->channels != cruntime->channels ||
+	       is_access_interleaved(runtime->access) !=
+	       is_access_interleaved(cruntime->access);
+}
+
 static int loopback_check_format(struct loopback_cable *cable, int stream)
 {
 	struct loopback_pcm *dpcm_play, *dpcm_capt;
@@ -391,7 +406,7 @@ static int loopback_check_format(struct loopback_cable *cable, int stream)
 	struct loopback_setup *setup;
 	struct snd_card *card;
 	bool stop_capture = false;
-	int check;
+	bool check;
 
 	scoped_guard(spinlock_irqsave, &cable->lock) {
 		dpcm_play = cable->streams[SNDRV_PCM_STREAM_PLAYBACK];
@@ -407,11 +422,7 @@ static int loopback_check_format(struct loopback_cable *cable, int stream)
 			cruntime = dpcm_capt->substream->runtime;
 			if (!runtime || !cruntime)
 				return -EIO;
-			check = runtime->format != cruntime->format ||
-			runtime->rate != cruntime->rate ||
-			runtime->channels != cruntime->channels ||
-			is_access_interleaved(runtime->access) !=
-			is_access_interleaved(cruntime->access);
+			check = loopback_params_mismatch(dpcm_play, dpcm_capt);
 			/*
 			 * Matching params also go on to the update below, so that
 			 * the setup controls follow a playback that joins an open
@@ -419,7 +430,14 @@ static int loopback_check_format(struct loopback_cable *cable, int stream)
 			 */
 			if (check && stream == SNDRV_PCM_STREAM_CAPTURE)
 				return -EIO;
-			else if (check && cruntime->state == SNDRV_PCM_STATE_RUNNING) {
+			else if (check &&
+				 (cruntime->state == SNDRV_PCM_STATE_RUNNING ||
+				  cruntime->state == SNDRV_PCM_STATE_PAUSED ||
+				  cruntime->state == SNDRV_PCM_STATE_SUSPENDED)) {
+				if (cruntime->state != SNDRV_PCM_STATE_RUNNING) {
+					cable->running &= ~(1 << SNDRV_PCM_STREAM_CAPTURE);
+					cable->pause &= ~(1 << SNDRV_PCM_STREAM_CAPTURE);
+				}
 				/* close must not free the peer runtime below */
 				snd_refcount_get(&cable->stop_count);
 				stop_capture = true;
@@ -483,6 +501,12 @@ static int loopback_trigger(struct snd_pcm_substream *substream, int cmd)
 		dpcm->pcm_rate_shift = 0;
 		dpcm->last_drift = 0;
 		scoped_guard(spinlock, &cable->lock) {
+			if (substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+			    cable->valid == CABLE_VALID_BOTH &&
+			    (!cable->streams[SNDRV_PCM_STREAM_PLAYBACK] ||
+			     loopback_params_mismatch(cable->streams[SNDRV_PCM_STREAM_PLAYBACK],
+						      dpcm)))
+				return -EIO;
 			cable->running |= stream;
 			cable->pause &= ~stream;
 			err = cable->ops->start(dpcm);
@@ -510,7 +534,16 @@ static int loopback_trigger(struct snd_pcm_substream *substream, int cmd)
 		break;
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
 	case SNDRV_PCM_TRIGGER_RESUME:
+		err = loopback_check_format(cable, substream->stream);
+		if (err < 0)
+			return err;
 		scoped_guard(spinlock, &cable->lock) {
+			if (substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+			    cable->valid == CABLE_VALID_BOTH &&
+			    (!cable->streams[SNDRV_PCM_STREAM_PLAYBACK] ||
+			     loopback_params_mismatch(cable->streams[SNDRV_PCM_STREAM_PLAYBACK],
+						      dpcm)))
+				return -EIO;
 			dpcm->last_jiffies = jiffies;
 			cable->pause &= ~stream;
 			err = cable->ops->start(dpcm);
@@ -584,7 +617,9 @@ static int loopback_prepare(struct snd_pcm_substream *substream)
             (get_setup(dpcm)->notify &&
 	     substream->stream == SNDRV_PCM_STREAM_PLAYBACK))
 		params_change(substream);
-	cable->valid |= 1 << substream->stream;
+	scoped_guard(spinlock_irq, &cable->lock) {
+		cable->valid |= 1 << substream->stream;
+	}
 
 	return 0;
 }
@@ -1069,7 +1104,9 @@ static int loopback_hw_free(struct snd_pcm_substream *substream)
 	struct loopback_cable *cable = dpcm->cable;
 
 	guard(mutex)(&dpcm->loopback->cable_lock);
-	cable->valid &= ~(1 << substream->stream);
+	scoped_guard(spinlock_irq, &cable->lock) {
+		cable->valid &= ~(1 << substream->stream);
+	}
 	return 0;
 }
 
-- 
2.43.0



