Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042677;
	b=GwgE2osHwihXSmXuGHAZwghbUHyWOT1qqZMDU1jolUDDKUrQQ3fn8kEgNWejT0ZhCCd5
	 nnvunt5dnTiqabIafrjHwg097fFglGVPSTxY6LoftU50fAPrjwQKtz9erIw7E9t8RBpCf
	 hCjr+LDv95OMIvZJh5DK/XR2P6mqmZhMuO5cowr2K//T6nZBeEbqmATWS0Puus2bj/uHv
	 MIGtg234zq8ozLaeqxPJQEMSbPEMR8LR90x98yixpVDT1nFP1YO1Y6NzHlvHhxH3WEuid
	 SMtUQPUOAbxr9ifY9td9f7v3HoRkPSoeMZJzROorc2cXaUJf1FXI8W8IPj6CVS3pwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
	b=aEF3ksX/Zh3cYuRsaFYQWLOLBHTRG+Pv3bVExoS+5gAbDiEYLdluaSyg9Bj1YBUEEma2
	 aqFQLrBb0Tec58vRq/jWO9hbJRUwbqo1XUfYoOffHCwXRYvQf4mlsz4yTlxsFgdMTkLyh
	 SPjcpOgXZk7w66Wjl/0pqO5Rp4cgOF3SnCnufPeUzCJDsAFClwZxBBNslzPnldKnF+O0G
	 MAR6DjdluJ68GJXe3A7zg+E/M8uI2asHOTrdBm9kcLXAT9yWqAAe+jcXdkfBacCDa7Dqp
	 fSJ9KuhjdqQf/6iQTiLzgJrIG+lO+Lkt1LqI7JF/7F2Ys/9oJrio4HfLq9zy0Cy0U5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7WNCm3+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF33606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF33606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7WNCm3+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7149782f8f.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 04:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042676; x=1796647476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
        b=Z7WNCm3+87axAmzmoUK73Rg56mdk2QsI4vva+kHRJkK/EsmhnSUE2WRYpMbYIYX6p8
         e0rcEa8nbWHGtjXfN7EcnoZtPXs8hfYdLMQHUgCXETAtrBieKPqLSxsNoiMIsa1RWv38
         ts+wvHEFcBW9VgGqDKjxslHosv3wf7/KZG+xuZrBvtk7KdiOqmv3tT6X4/ceqq8HcT8c
         +Hx208dW6cZ5+u3/aXR+fNBF1wfjLEtLzpZD/txnYOyv9ZpfFJ3orXKLrsq6ji6yypmw
         fW1DGcU0J0cA7IeRJhGJ/ayuy55Q3zrkIf935xlV1V6h4lrR4FJ3yQzQM9XHbyQZiioI
         2k0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042676; x=1796647476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OywimRx4B4+0lug5dNoYMKqYffDYXd/AM6MYslcLV9s=;
        b=ZbRkB0ddV8F8Xoe6CXyPmAm6dZVum6sqgUJIxFXHqjHjdH8jtcPbO3I4dJGh8IXheM
         om0zgeE5TUWhGdcqv6QpHhpnugllJFGGyn574V6UCvN5DgIA/ErI1wrepyYS/lP6MK7j
         382N+DYQ7iESpsp6DYmI7spZ1Wxf6D3AYwk5oyK2uVvCW5lsjg+eImuA4B1jyVIImFyN
         0GoxIHdvvHqETmy0tS/yKWkudHIqTz959QIM5Cloec4II1Vw6AezyM6fxdIOqHdNfguS
         7Ng9V8I+zr/6QsnkCfSx/AjnmxbHuOECoYeP0JW3eRyMDIQwsQRw0fDtr7/1bmhY3VcT
         Ru3g==
X-Forwarded-Encrypted: i=1; AL+hErGDv3LxegaAHmVbfmEFXAWWACDJGsDGVwdRqVgZ7Grg83qxFceTfIuxPY2FWVmN9XS8zdmg33HSQ6TwVA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8cApTPUe5Ikg2QzPwTZWpLC2oa3mI3b6Jc7GeIYCLUYBtztqjj
	UrMcQHh5heYQC883hUO2zydaYHfB0GWy/TGU0FXkkCIo28eGfFzTK0eZlTUr0qb+7+lVwU7r
X-Gm-Gg: AZFdTZfQ8LgXBaXeR8WxuJ63Q5JiRucbTjaFPqQHoW7pCPBP71+oZkzN+mXU5PY2Ekm
	K6nx2a5acRWvH/32hswXbLrJwcHXnc8l6SiEvK4D15ki6P7gZv7htd36Eh8YHXvd1+mnC8dC9n6
	sm6L9FzCYReavrywSdX+Gj0Zd0GjNZPUbqK0HUueGcNHpVQXObLQiBM40VecdyPPBdUobxlLDFy
	AP6wzCJTjw4I38Xrq4XorVfwvbfU/WAXKld+cnyRAvm+a406XEBYhPFDA397ZJi82K5+psJCdQn
	yMegYpHSsKx+cl9r9FSuFt+W+cvvr8hMCr773DGZue+tBzEL5Q3P6IpbOXeIfMJ+2yfsO/7lbqd
	BRh2nNFw3rgWiHFzEP4tAZD1yyrCZdqcGjfEf0rSF+5VQMyYsKPjDI7DYu08RhrkxJNMjQPpXn7
	LKXDDlc3hOdgjna4tVfPAphvh/nqxUphohFFgmNgZl7mnX5Qx7L/8dT3AH9pAicl+n1yzfnU1Ls
	nysJu+uGyZDEHOhau8kYi0fHJf04wR77MH52OZzfxIBnqaUL1NZDiNkK2Y79tjpblpImo8+1Phn
	ycgGmQnWDoQrCavSMymunNB55U/dn1jn
X-Received: by 2002:a05:6000:1acc:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4c8135eb4bdmr2705586f8f.6.1796042675701;
        Mon, 30 Nov 2026 04:44:35 -0800 (PST)
Received: from NULL.Home ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm62120237f8f.6.2026.11.30.04.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:44:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: virtio: report device xruns from the pointer callbacks
Date: Mon, 30 Nov 2026 12:44:33 +0000
Message-ID: <20261130124434.474178-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The pointer callbacks stopped checking xfer_xrun when the ack callback
was introduced, so an xrun event from the device was never reported.
Return SNDRV_PCM_POS_XRUN when it is set.

Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>
---
Written with LLM assistance; reviewed by me. Not tested with a device that
sends xrun events.

 sound/virtio/virtio_pcm_ops.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/sound/virtio/virtio_pcm_ops.c b/sound/virtio/virtio_pcm_ops.c
index 1091100a4c98..a4b944a8a484 100644
--- a/sound/virtio/virtio_pcm_ops.c
+++ b/sound/virtio/virtio_pcm_ops.c
@@ -435,17 +435,26 @@ static int virtsnd_pcm_sync_stop(struct snd_pcm_substream *substream)
  *                         substream for playback.
  * @substream: Kernel ALSA substream.
  *
- * Context: Any context.
- * Return: Hardware position in frames inside [0 ... buffer_size) range.
+ * Context: Any context. Takes and releases the VirtIO substream spinlock.
+ * Return: Hardware position in frames inside [0 ... buffer_size) range, or
+ *         SNDRV_PCM_POS_XRUN if the device reported an xrun.
  */
 static snd_pcm_uframes_t
 virtsnd_pcm_pb_pointer(struct snd_pcm_substream *substream)
 {
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
+	size_t hw_ptr;
+
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		if (vss->xfer_xrun)
+			return SNDRV_PCM_POS_XRUN;
+
+		hw_ptr = vss->hw_ptr;
+	}
 
 	return snd_pcm_indirect_playback_pointer(substream,
 		&vss->pcm_indirect,
-		vss->hw_ptr);
+		hw_ptr);
 }
 
 /**
@@ -453,17 +462,26 @@ virtsnd_pcm_pb_pointer(struct snd_pcm_substream *substream)
  *                         substream for capture.
  * @substream: Kernel ALSA substream.
  *
- * Context: Any context.
- * Return: Hardware position in frames inside [0 ... buffer_size) range.
+ * Context: Any context. Takes and releases the VirtIO substream spinlock.
+ * Return: Hardware position in frames inside [0 ... buffer_size) range, or
+ *         SNDRV_PCM_POS_XRUN if the device reported an xrun.
  */
 static snd_pcm_uframes_t
 virtsnd_pcm_cp_pointer(struct snd_pcm_substream *substream)
 {
 	struct virtio_pcm_substream *vss = snd_pcm_substream_chip(substream);
+	size_t hw_ptr;
+
+	scoped_guard(spinlock_irqsave, &vss->lock) {
+		if (vss->xfer_xrun)
+			return SNDRV_PCM_POS_XRUN;
+
+		hw_ptr = vss->hw_ptr;
+	}
 
 	return snd_pcm_indirect_capture_pointer(substream,
 		&vss->pcm_indirect,
-		vss->hw_ptr);
+		hw_ptr);
 }
 
 static void virtsnd_pcm_trans_copy(struct snd_pcm_substream *substream,
-- 
2.56.1

