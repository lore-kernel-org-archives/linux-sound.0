Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581483;
	b=XNphqM5YGAWzIR9mFGOwlCoZlFMQGdIltMspexQ1prOBCAXQGDapHDKbEoLFKAzwV7ta
	 QyV6CYxrgV8wP7HxDlvce5awVlCjtXfuSVjyy++lf74zMuwXoAcRyX1xGROZv8IH7NQ6c
	 vRIdlP8TNV8hdl+YfPEB1KLp7LVKKDxVKWUzf6e2h9HfB6Nz6nCtH2J4R+zOg5EccNHYd
	 PwQZaguN6qPx2oNsGoLiQ/AXvZnUOjpfPUJdnZyowXOlpxmFDQVsEihKyGyqHPfl/2LuG
	 bW4aeLeWIa/aD6uJMBIcQ84W6O2stEyQuv9MKNxpuCPCUQY1/Ktlm+u06omChGORMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3xI6w6jnDeYKIORvWs573VuaMJe4Dt687Fhcj7wBW0Q=;
	b=ZX1yhjkkaHViiO8Z7g0HWUqBBB32jq65ac7le+9zgMpGaK/RQq7sdVnPI6nEHjizeUnY
	 R9rw4tFKobyx/xIUf0I+u6WjR0p6SUO5xpdbun6/YMY6NOuJNBeQqSdTn1dnS7+/pOno7
	 4snCIw2zvlnepfMriVPmsx83Iab7ZDYR25XPSgX4ruY3hn65ILE+UMwRaZuZ3x5TfhLPY
	 Pw+JEFuSKYOnyqDzdRoCbKl8yeCfff5WMJbpeKAKPGT0evf5ptb8UMdwYekw9Vx40BUNq
	 45HHjFx2XS8CDemRYmleyXeg5Gd6MaVBiHlwtu18pbPWlruvJQr2vkP4Y/4/i5uLzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnPRqwH6;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E99606A332
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 08:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E99606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnPRqwH6
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3fee89d8eso13579a12.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 00:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797581483; x=1798186283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3xI6w6jnDeYKIORvWs573VuaMJe4Dt687Fhcj7wBW0Q=;
        b=jnPRqwH6aj5PaiuUVEU0WUsu2fv7Lvkb3ynapKUIHXG9XKMLNau7TFDrgRiQP806EG
         B/1CJr9UaetsugdsGLuQ9wLcZzsUJ/byXwW4yOguQwf097A4eR6Et0/hin+LYMqGQbSX
         o/aogVow5+BmcL/6TqM4IU8ToX1QUtQtBLALlIuS9h9yHx06rFpnas100MYhllraAeHn
         sEA+IHR8bX0bSn/9CumtRHbCAqDXLDYZ7FVQTCIs6aUScKgnoxFkEGSQeP7RTu8adIzl
         /bZFdYabKkNuRoadynSitPR2py/2HGkzXboxiG/VWCatVqudVi9IeUiYD8qgVAv4fFRP
         YGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581483; x=1798186283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3xI6w6jnDeYKIORvWs573VuaMJe4Dt687Fhcj7wBW0Q=;
        b=z0o0/QJL7oL4ZrZHiVUxzvhAJD+5/5rxXuHh6IfdBkpDx8Gx/YxrHG+tOuKO4GRALv
         7kgj2aGyEj4zXG2N7mnN6J9XzAeUG1+nkilX99FyKaPbOzl6mz3pNk7lspyWIBXHn9vV
         3FmjuaOcOF9Yb5IfquxXdL/Kzl2U0FYFs/fVf8KUlADo2NsDOgupMhO4GZ9fbpCxT/Zu
         lKy25pu7pKf3IdyLgKsNMfFe/0bJcGYPWSND1l1UESmUlSrheEIUMwGX96LZ9hIvOMDO
         GCCftO/VYkoTeXijf6bRgdAV2r6kakeyNt5v201GKZKLS6HapfudsSUCwK6qvPQBrKi4
         664Q==
X-Gm-Message-State: AB4q+uEo22eKUUcoYthxZLHl1FqTMumTtbZEXDQRhQDaL2Z0aPa+eC0j
	1MjP1ZYWHoWNUuFTzOkwnGs3poETygSyLyG72nux1Zi+uRg+UERCswWX6Qa1TlpgXTQ=
X-Gm-Gg: AZFdTZdl9wrC0bKyiyzPJqQXlGE+wFnP3XeapitnGdaNNKDE60uXeSmRlxnfLcwRHCW
	MpAShP6vKPEMbOLltun3kaO0yUBzj4p7DbeE2o3hJW1TfupjZY1e7Msa1dPU8KRFy9Jc4zkczry
	XeSXLFV14fqyTizjmNubkvwGY88U2utw4KS+jhMk7rdYH5BEtSMxHBgYrf4MfRJ/NZdztv8n2P5
	A0qnRBsclrsYluUG8d7q74uEpUPg6xdh7obf50H89Rgq/tH+PGhI8KQ/uNHIpmhBtvvzwb0pBmw
	oWL+uSTQjzf8q/CGo4yF5hljSxOYlavSrEtWspezCiPl1Dj6Z4B1qkXyVfg3HmCN67fdTkwV3dB
	SP0NTJvo3BbYKH9Cu15G0hcZBjkdy7wbaE1t1xbHnts/Ldmc6dW1cjWxeYY+6e2xeXFJ9OSpHxI
	uvaE24JW3dXuvCnm584EFeCyub097t9RBdwnCYceJBw2Owxz97LZNDstrphzj2tPSiJtAQmp+Ch
	vnTzd34tK7hnVYYlv5MwcvsmIsnMk0VE/8AEcfm5Ts+HSwOzRlZ/H4iiOe64l8trrigFKKNIAyO
	DhqAzalxxV99JHYnTreaxANb9fbVYd1iAPuzUHjipjZdUrJxr7jvoGvfGtpD/Dq1qcV4kvF5Zu9
	0E0lnAMCD8D+FF4wFRVMvollmXDW5juE8EDS8a+n3VtijCHkToWeJZ+IF
X-Received: by 2002:a05:6a00:8a87:b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f22c1375d4mr1406049b3a.1.1797581482739;
        Fri, 18 Dec 2026 00:11:22 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm392953b3a.25.2026.12.18.00.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:11:22 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH v3] ALSA: pcm: Don't start a linked stream alone at drain
Date: Fri, 18 Dec 2026 17:11:08 +0900
Message-ID: <20261218081108.146209-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261218062937.142935-1-z2ad0nam@gmail.com>
References: <20261218062937.142935-1-z2ad0nam@gmail.com>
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

snd_pcm_do_drain_init() starts a playback stream that is still
PREPARED and has data queued. It calls snd_pcm_do_start() for that
stream only, also when the stream is linked.

Drivers that support the synchronized start, such as HD-audio, walk
the whole group in their trigger callback and start every linked
stream of the card. The core moves only the drained stream to
DRAINING, so a linked capture stream stays PREPARED while its hardware
runs, and once it is unlinked the stop at the end of the drain no
longer reaches it. The core then allows on that stream what is only
safe on a stopped one: a hw_params call with a bigger buffer can
free the DMA buffer while the stream is running.

Start the prepared streams in snd_pcm_drain() instead, with one group
action before the drain init that works like the start ioctl. Its
pre_action checks all linked streams under their locks, and only when
each of them is a prepared playback stream with data queued are they
all started and moved to DRAINING. Otherwise none is started, and
snd_pcm_do_drain_init() moves the prepared ones to SETUP. Linked
playback-only groups, such as the ones the alsa-lib multi plugin sets
up, are drained as before. A group with a capture stream, an empty
playback stream or a running stream is no longer started by drain, and
the queued data of its prepared streams is dropped.

I reproduced the problem in QEMU with the emulated intel-hda device and
no IOMMU: the device kept writing into the freed pages. I can share the
reproducer privately. With this patch the drain does not start the
controller and nothing is overwritten.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
v3: decide once for the whole group, before any stream is started, and
    require all linked streams to be prepared, so a stream already
    started by the group trigger is not checked again and a running
    one is not started twice (Sashiko review)
v2: still start linked playback-only groups from drain (Sashiko review)
    https://lore.kernel.org/linux-sound/20261218062937.142935-1-z2ad0nam@gmail.com/
v1: https://lore.kernel.org/linux-sound/20261218034534.135592-1-z2ad0nam@gmail.com/

 sound/core/pcm_native.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b76960..57d9bd6aed7 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2158,6 +2158,26 @@ static int snd_pcm_update_linked_hw_ptr(struct snd_pcm_substream *substream)
  * drain ioctl
  */
 
+/*
+ * drain start callbacks: start the prepared playback streams with data,
+ * either all linked streams together or none of them
+ */
+static int snd_pcm_pre_drain_start(struct snd_pcm_substream *substream,
+				   snd_pcm_state_t state)
+{
+	if (substream->stream != SNDRV_PCM_STREAM_PLAYBACK ||
+	    snd_pcm_playback_empty(substream))
+		return -EPIPE;
+	return snd_pcm_pre_start(substream, state);
+}
+
+static const struct action_ops snd_pcm_action_drain_start = {
+	.pre_action = snd_pcm_pre_drain_start,
+	.do_action = snd_pcm_do_start,
+	.undo_action = snd_pcm_undo_start,
+	.post_action = snd_pcm_post_start
+};
+
 /* drain init callbacks: state argument ignored */
 static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 				  snd_pcm_state_t state)
@@ -2180,13 +2200,8 @@ static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		switch (runtime->state) {
 		case SNDRV_PCM_STATE_PREPARED:
-			/* start playback stream if possible */
-			if (! snd_pcm_playback_empty(substream)) {
-				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
-				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
-			} else {
-				__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_SETUP);
-			}
+			/* not started by snd_pcm_drain(), nothing to play */
+			__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_SETUP);
 			break;
 		case SNDRV_PCM_STATE_RUNNING:
 			__snd_pcm_set_state(runtime, SNDRV_PCM_STATE_DRAINING);
@@ -2270,6 +2285,10 @@ static int snd_pcm_drain(struct snd_pcm_substream *substream,
 		return result;
 
 	snd_pcm_stream_lock_irq(substream);
+	/* start the prepared playback streams with data, all at once */
+	if (runtime->state == SNDRV_PCM_STATE_PREPARED)
+		snd_pcm_action(&snd_pcm_action_drain_start, substream,
+			       SNDRV_PCM_STATE_DRAINING);
 	/* pre-start/stop - all running streams are changed to DRAINING state */
 	result = snd_pcm_action(&snd_pcm_action_drain_init, substream,
 				ACTION_ARG_IGNORE);
-- 
2.47.3

