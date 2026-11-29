Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944037;
	b=FbLepFy6QwwidV4nT449pVAgqIledM3aw+hVLnI0shQQZUXOn2ShCoxE9n5g+J9Kc4G1
	 7XeggPB5/M+8dB/iW6qT8Bb6PGx+0oKnnKcEJrY0voZwnfJnReKBd3UUkqYgEjGFkLN5B
	 EcpTYG12Vq7EpEHIVfQJzGyLExVYR9BDQ8BIHwpfI01B/okb8YqtF6pTaYGCltbTa2pHY
	 NEb9ZynMACkGPspkcYzfbur2M7FOdv2cVKSf18mGjKJ1eNlXlx7E8xIYK3ZzA5JcaGlsC
	 pqsSxRy8nvdNR0cbXNxUrOrKqZfVVnGcgQjFafLH2qQGgrGbwn2Im78draTvYo2DtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=39iGWRRQqR8yKv0AwomLNItSoTikitqdAru2JhevBow=;
	b=0cZeIBhOSwD9QbNtYhgTuMXZ/m97sRrywJ6gRaG93+B7A6tjPjaKKHcThUThFX8/7lyf
	 NnyaM9oGQLVL40zE5B5kqOMCYGkROCHiY81RdL9GHdc1O3TILil/NglCSGaY5L0McQudh
	 laoki6kabIBmqzc1gzAHIhG6+JLYdP3oB3A8WHedqARmSOFsJ7lAtwKOULCNHxy1guZIX
	 r19YpRw8WdnTqnJZNReOjvRmU8xGK5WvR3/spFGjQfY0EUZgSv2pJUkkl670I217PofMi
	 GOjS7tzmba6cCosJ7cr9q6LTJR4XwtMNceK4DbOCvarltc/y+0aMyiMdBTl8hUi55ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMfnx6r5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54928606A68C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 09:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54928606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMfnx6r5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3974517f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 01:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944036; x=1796548836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=39iGWRRQqR8yKv0AwomLNItSoTikitqdAru2JhevBow=;
        b=qMfnx6r5UeufdRFyEASwuUPRG44+sZtUud8dqKlsiCyBMfP34U0pzJdkJu6CQprCNJ
         1djqfqgGvf+76XtFoP+Opr09iFqBaH8My6lOGThySH+RL0duGSGqVntqeoigJ2XrLwzb
         8CRYLfcffYpgkfHNth1gWRnHtirQw+dzKZE/onvLltOl5PQeA7W+z1xYiYUZryiiVWoi
         0TfUZBPd/bqcATcJJ47TeKYDOGo9Kq2rOxrm6y/upIAY8CvmcONJ1ge7cZy50uMz9WOE
         mWjHltxpSkMJ+C4CU+W1Lz9OtOMUOLvjImx15vw7wDYwwCUYst0Dr8RI0X16YXv+CF6v
         +/FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944036; x=1796548836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=39iGWRRQqR8yKv0AwomLNItSoTikitqdAru2JhevBow=;
        b=vO2cBbvXqxXU6oon6OUWO13rMbBPZf4F1CRWeGksYMJT2goD+8d3Xrl/Lgi3/IW47X
         uUgDRqjFhL8wPu/sHbr+p3rlXfFs1gSlI/32niuY9NJ8qRCMUYFp2DtUeVE+V5F6omO6
         A8CYR1fLwjaL1amqt/eXJXlHaPwNjgu8bRy3ah4zztmd4XwEmPnXA7NFbT8WS4AIbo9z
         0SIaW3Fi6+lcLcweUDEE8lCZUw+besOzaVYS9+S0t3X03G4IZAggchvMKh8S9pH3aiJj
         kb4HMJ8bZ6z/CJ7+1Gs8zyZtK07i24ClN4ufdgmBY3g1Nkq6vTNfhioHz/OPHlh16Hf2
         ot9g==
X-Forwarded-Encrypted: i=1; AL+hErEUm9NkM7M939W0LdQ7FIqtCKF1Gtm6kcexwvuiJqUyEv4odc5CwkZjBf/Da/HWqdOnu9Qj/NJJbJ1M+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9sZzLBLDHoLpJiNDdanvbU3+kEwVyPewtGyS02UaGeuG2N5S6M
	c+QSeWXPgeD8O3LdDZoGjbDCiqiW+9cRih3Wim7c0lj9Q6FKMC9j3Yfa
X-Gm-Gg: AZFdTZdnYGOgc8rFUuQUaJK3hgMsB8kwKfb1r7XbY+fYmu6ry/J5FCm4c0d/ZUUp8gQ
	37xYswyhn4ES5idJFJQMls6MgerNNolCL4SRNPoLzRAjFfsnGon+I5P9z4w/auS8Tj+AdHDsW04
	Fv/3dXfPvEXP1hmhxMssEH6kHQA1zWm1E+ZF/NfzMTJ72l/r8xOuJAEvcggwXA+rGQQzrkBzkkK
	QsNC8Wqg78r3Jgwz0HQtSgJhDEX3fpOgHSC1QqX7dZuj9Zj8Bw0h/kDx4pCFTWK7/4Iayo2VXgr
	SAPo3D5HyEQlTIrCDf5+n/wxlYiinYjjKLWo8bljCjDsOAXfW+X8xUIy0Q9pXpaZvuXtic41fMX
	d1EpzgE9J60zZ7SEJQa4V3nylLzn6RTSfHc0ZZQ2rHcCkIhpRns8IrPyO0/SySejJbKosKt9fue
	IbqwmP8bKM/+BRV+4JQ9cbRwyABOjoyI8lNbBDM5Syhc1Tdv+Ozol/uRdo0uKVFWErlUM+NPuPN
	xOOtgg9jLnpuSnMZK3ywGxwxc2B24VquyYMG+wgu5vTtaL6kwYxfprg295NqhKJh9dUS4V0zB5Z
	cJtPp1hCvvwFJyiRgvVflZu/jk3V7tkmUFEQYj7Z6aRH0aByVbIA/2Dy9XXdZXob7BIiflXCI04
	=
X-Received: by 2002:a05:6000:41d2:b0:4a7:5eea:fd1a with SMTP id ffacd0b85a97d-4abab4f5a9fmr59034510f8f.1.1795944035576;
        Sun, 29 Nov 2026 01:20:35 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:34 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN
Date: Sun, 29 Nov 2026 12:20:28 +0300
Message-ID: <20261129092028.239529-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011802.1025539-1-vlwwwwww@gmail.com>
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

q6asm_dai_ack() sends one ASM_DATA_CMD_WRITE_V2 APR packet per available
period in a tight loop.  On SoCs with a small SMD FIFO (such as MSM8916),
an initial playback write burst or a buffer with many periods can fill the
FIFO, making rpmsg_trysend() return -EAGAIN.  q6asm_dai_ack() currently
aborts and propagates -EAGAIN to ALSA, causing userspace writes to fail
and playback to stall.

Move playback period queuing into a helper q6asm_dai_queue_playback()
called with the PCM stream lock held.  Handle appl_ptr wrap around
runtime->boundary, guard against appl_ptr moving behind queue_ptr (e.g.
on SNDRV_PCM_IOCTL_RESET or appl_ptr rollback) by requiring
avail <= runtime->buffer_size, and stop cleanly on -EAGAIN without
returning an error.

Defer playback queuing in q6asm_dai_ack() until snd_pcm_running(substream)
and queue initial periods in q6asm_dai_trigger() after q6asm_run_nowait()
succeeds so a pre-start burst cannot exhaust the SMD FIFO and fail
SNDRV_PCM_TRIGGER_START with -EAGAIN.  Retry any remaining periods in
event_handler() on ASM_CLIENT_EVENT_CMD_RUN_DONE and under a single
pcm_stream_lock_irqsave critical section with
snd_pcm_period_elapsed_under_stream_lock() on
ASM_CLIENT_EVENT_DATA_WRITE_DONE.

Fixes: e386c2cf3df2 ("ASoC: qcom: q6asm-dai: schedule all available frames to avoid dsp under-runs")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Only queue in q6asm_dai_ack() when snd_pcm_running(substream), queue
  initial playback periods in q6asm_dai_trigger() after q6asm_run_nowait()
  succeeds, and retry on ASM_CLIENT_EVENT_CMD_RUN_DONE so a full SMD FIFO
  cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN (reported by Sashiko AI).
- Use snd_pcm_period_elapsed_under_stream_lock() inside the same
  pcm_stream_lock_irqsave guard in event_handler().
- Fix the Fixes: trailer subject.

Changes in v2:
- Bound avail <= runtime->buffer_size and serialize event_handler() via
  pcm_stream_lock_irqsave + snd_pcm_running(substream).

 sound/soc/qcom/qdsp6/q6asm-dai.c | 75 ++++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 14 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb..b88f431de 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -179,6 +179,40 @@ static const struct snd_compr_codec_caps q6asm_compr_caps = {
 	.descriptor[0].formats = 0,
 };
 
+/*
+ * Queue the periods the application has written so far. Each period is one
+ * APR packet sent with rpmsg_trysend(), and a burst can fill the small SMD
+ * FIFO (-EAGAIN). That is not an error: stop and retry when the DSP signals
+ * CMD_RUN_DONE or DATA_WRITE_DONE. Caller must hold the PCM stream lock.
+ */
+static int q6asm_dai_queue_playback(struct q6asm_dai_rtd *prtd)
+{
+	struct snd_pcm_runtime *runtime = prtd->substream->runtime;
+	int ret;
+
+	while (prtd->state == Q6ASM_STREAM_RUNNING) {
+		snd_pcm_sframes_t avail = runtime->control->appl_ptr - prtd->queue_ptr;
+
+		if (avail < 0)
+			avail += runtime->boundary;
+		if (avail < runtime->period_size || avail > runtime->buffer_size)
+			break;
+
+		ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
+					prtd->pcm_count, 0, 0, 0);
+		if (ret == -EAGAIN)
+			break;
+		if (ret < 0)
+			return ret;
+
+		prtd->queue_ptr += runtime->period_size;
+		if (prtd->queue_ptr >= runtime->boundary)
+			prtd->queue_ptr -= runtime->boundary;
+	}
+
+	return 0;
+}
+
 static void event_handler(uint32_t opcode, uint32_t token,
 			  void *payload, void *priv)
 {
@@ -187,11 +221,29 @@ static void event_handler(uint32_t opcode, uint32_t token,
 
 	switch (opcode) {
 	case ASM_CLIENT_EVENT_CMD_RUN_DONE:
+		if (substream &&
+		    substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+			scoped_guard(pcm_stream_lock_irqsave, substream) {
+				if (substream->runtime &&
+				    snd_pcm_running(substream) &&
+				    q6asm_dai_queue_playback(prtd) < 0)
+					pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
+			}
+		}
 		break;
 	case ASM_CLIENT_EVENT_CMD_EOS_DONE:
 		break;
 	case ASM_CLIENT_EVENT_DATA_WRITE_DONE:
-		snd_pcm_period_elapsed(substream);
+		if (substream) {
+			scoped_guard(pcm_stream_lock_irqsave, substream) {
+				snd_pcm_period_elapsed_under_stream_lock(substream);
+				/* Push any periods left behind by a full SMD FIFO */
+				if (substream->runtime &&
+				    snd_pcm_running(substream) &&
+				    q6asm_dai_queue_playback(prtd) < 0)
+					pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
+			}
+		}
 		break;
 	case ASM_CLIENT_EVENT_DATA_READ_DONE:
 		snd_pcm_period_elapsed(substream);
@@ -321,20 +373,13 @@ static int q6asm_dai_ack(struct snd_soc_component *component, struct snd_pcm_sub
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct q6asm_dai_rtd *prtd = runtime->private_data;
-	int i, ret = 0, avail_periods;
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK && prtd->state == Q6ASM_STREAM_RUNNING) {
-		avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;
-		for (i = 0; i < avail_periods; i++) {
-			ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
-					   prtd->pcm_count, 0, 0, 0);
+	int ret = 0;
 
-			if (ret < 0) {
-				dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
-				return ret;
-			}
-			prtd->queue_ptr += runtime->period_size;
-		}
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
+	    snd_pcm_running(substream)) {
+		ret = q6asm_dai_queue_playback(prtd);
+		if (ret < 0)
+			dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
 	}
 
 	return ret;
@@ -353,6 +398,8 @@ static int q6asm_dai_trigger(struct snd_soc_component *component,
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
 		ret = q6asm_run_nowait(prtd->audio_client, prtd->stream_id,
 				       0, 0, 0);
+		if (!ret && substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
+			ret = q6asm_dai_queue_playback(prtd);
 		break;
 	case SNDRV_PCM_TRIGGER_STOP:
 		ret = q6asm_cmd_nowait(prtd->audio_client, prtd->stream_id,
-- 
2.43.0

