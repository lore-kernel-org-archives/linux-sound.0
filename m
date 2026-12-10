Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878475;
	b=Lv+y+UIu2kTFYX93sbG+vWzWwgb2KMADKpkUfDplws7jmqcqk051LRTkhwpQTtx5Zq/X
	 L2gOvOfShU4QBa9DbEF5kNZClmFuPeJDn5LIGhtcHcUxa0sfbvrjkqqsm0/qAMhYuSWp7
	 w0+7FXdX6PZVcnzF3nPDSqa54ZjEpA9WhOMV/NgHwvjUEFNRA1NLvwVQrLxThHqpo4p0K
	 Px+a2Aoj6BcrfIQ0nTcI0xS57jPoHBlR+uEuqHoG0qCSGi4OhzLWk8jqCnbzhEMt4HjM/
	 29t8NHyyxRaS4w1GDV38sCegb28f49/I9WIE8XGSFu2+izNRZyDwjcHz8nAR7Lbw7Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=fLo7yFj0/6Rr3cJ+B3TPqERHB5H0AlafpWjaLZRXmiXO/wbee7HIn11BfttQ6WSmtyIC
	 IxsoiivV+Qe98yJLptODvTOzmtDX6otSxVRweRVqYpyR34P+t9NlTUipskeo9wVuya0Sp
	 L4WXhenQjThUXntg5Ul/eUQa9NgFpvjNSCAE68A2qogcINravVXMRnI9xNVe1qPLnvalt
	 VMChgvfDkMzY11+HvNmc7Az2/2y5LoMs0TsI5RSF7zfUpLFxUhAuuDx/rWcH8uhXAgrhg
	 PaxO6V8hF7yYZdU4vD8PZ7GiZoEYTSoSFTGnCdVe6gFePWHomRqkAaUKvnlPbK1yUYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=gfQ2HBSj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E63D606A329;
	Thu, 10 Dec 2026 04:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=gfQ2HBSj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796878475;
	b=scn4u33HOVK2SoQZbKT3fuXuTUZi5cx2HihDzneCJohrgkDmgpiHs8qvUDFFGRLUr2Br
	 qyoleeeKYV0oZixBswsn+UTqArbjN0RWuVRGHjSlfElckmvYeDyecV45XC1r7TO1Cckez
	 uBMNYHMVTDa22uh1Av9qHuk8wCn9Y/Q4HwsKj8+b0woWi4divi/q8LFD7LFmqCBd8u1cr
	 9fJndaiePQNbAbfnwbUYxqTIs06MAsNon6Rtpfuto4P1k11mM+kwnZBqluoDU1P9nBUxS
	 G4HA6X+9zRAehjADWl+nttzGj3VIVQCq+s9CvKdSGoGhS8gbRLKoK5lnESVIW5eV+gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796878475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	b=mkRC7mzjs3cYIgPXy/U5tx6K1T7qpX4ZM7j7HzBd6Y1j3VQicF3KPp9pd50ZY/Xx356y
	 qclwl/yvkYEWGaXpuNtaArLsUWY2Yyx0LKKuzL5x23YFezXgA/tT12IISgV5y48Rl/87u
	 6smpdKdILHuPyRZVi0ElLu9Kxy4WTkSdWzy7SPURAJBytFmxhqfy9uBJmIBPpSH8qSG48
	 EyYDnYSmf3ZWBBaC7iTG04MJjppC4iC6QoeeYXCw1jWnTkKfu5eGcDl/Ea+zJRkpgWDeD
	 uyP7CSmDCqBrik/6V6vZX781RBRFcZXQqsQjMhATVg2cib5JEYqJIYy2DWayUaEZg8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABEF71F0092B;
	Thu, 10 Dec 2026 04:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796878475; bh=jlCbR3x16UPmYX87DNjw7cFX4k6XBkNWyLaBhlq0i7M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gfQ2HBSjGO0B9NYhV1kZvBIMcGQlUNwz78AUsleBcSfiHSi57TEvTSXrfEmuE93WS
	 jp9YSvyRHUGVfHzs4sd+dv+SPsCLLoJuXvLVbKg2ApWbupXU6OTpcMXEL/mcd3IXBy
	 YTXBXDbeToNXKjMZc0dpokK3Ezgy1NVtfpMat7NY=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 318ED51DA9;
	Thu, 10 Dec 2026 04:54:34 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Thu, 10 Dec 2026 12:54:22 +0800
Subject: [PATCH RFC v2 1/4] ALSA: usb-audio: report mixer resolution in
 procfs
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sound-rfc-v2-1-945612822bbf@linux.dev>
References: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
In-Reply-To: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796878472; l=1539;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=CQJuw16YJ6JZd8IXvKcXD1x51GXMcRsMK91fYo58EBo=;
 b=RkCKjG54+sb/fNKr0P6eRARNWDmNsuO7OaUe4AT3TfPm2ZLDdG+8PeHuDXKamch7fOlZVryUB
 HtZFKbRoDkCA1UvMRCAxmrr958A9IOa2uYAUwRFp3ZpMV8U3WsZcPec
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

The usbmixer proc file reports the minimum and maximum values of each
mixer control, but not its resolution. This makes it difficult to work
out which raw USB volume value corresponds to a given ALSA mixer step.

Include the resolution in the range dump to help diagnose devices with
broken mixer volume ranges. Hold the mixer mutex while dumping the
control so that the range is consistent with lazy initialization.

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 sound/usb/mixer.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index bc1bdd5c43f5..cbc91746c619 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -3727,12 +3727,17 @@ static void snd_usb_mixer_dump_cval(struct snd_info_buffer *buffer,
 		[USB_MIXER_U32] = "U32",
 		[USB_MIXER_BESPOKEN] = "BESPOKEN",
 	};
+
+	guard(mutex)(&list->mixer->lock);
+
 	snd_iprintf(buffer, "    Info: id=%i, control=%i, cmask=0x%llx, "
 			    "channels=%i, type=\"%s\"\n", cval->head.id,
 			    cval->control, cval->cmask, cval->channels,
 			    val_types[cval->val_type]);
-	snd_iprintf(buffer, "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i\n",
-			    cval->min, cval->max, cval->dBmin, cval->dBmax);
+	snd_iprintf(buffer,
+		    "    Volume: min=%i, max=%i, dBmin=%i, dBmax=%i, res=%i\n",
+			    cval->min, cval->max, cval->dBmin, cval->dBmax,
+			    cval->res);
 }
 
 static void snd_usb_mixer_proc_read(struct snd_info_entry *entry,

-- 
2.56.1


