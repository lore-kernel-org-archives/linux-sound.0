Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727490;
	b=QidisaocAHBAv2fPP9QN4npdKl0bMjGdXYkMSBA1n0nHphva3pFZoKsdVaM7OmJcrQbS
	 dI3nyzKUlt0OJQoIVumH3OVMU8KBmjzVEWVUE+xugqDHGpFHCyvUEfKOSvORTquEJiAaQ
	 w7DhbU+YpdW5nC9pgh3y0KLdB+eOCcs6EMP2Y38QY+8WhunAmMeizLJUlzgGECQd58ZBs
	 i0d88LYEgY9GK6BeP8PJKoSWZZoIh3eDVp+sbqVJJM1TNPSLlewShHUcXsRSvYYuwGC8o
	 7nLEfupA1Wg0WXS7i/E3XhSdyup6nvL5rJZjNC6EH6vV6MW3ulURj8b5zpfzfKI8gRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
	b=Gc6B07Kx4fqkgy8cuGRJp+YabdPZKFY3YhREQ1dQYGm/JBM8CyYeiU95d+P4AMPrZ7a7
	 gIbaDQ6qmTinbdb2vANx3FS1tjwfEf47VnL4HHYUoVhynRpqWS8uBhH5/82xRLG/QSewX
	 cJXcbJu4sQ3JM61rLmHkRGTDgv8R4ytNARda37qnXMU9JOL3PmEyDohUpiv7ZymwCU1JP
	 Y9ixbpaGYNjpv+WbibV38qTN5PoBhC/WFVjAMJK08c4vqWkcCCjXCVnkI5iqnNBXIUW9I
	 mH7WlLNr5H4VB9DY12lVt9HXJy3AApPin4J2deWFBlbJCLZT5m7etLz+oZv9ecTlUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCFIqNl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C685C606A336
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 00:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C685C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmCFIqNl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso26936135e9.0
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 16:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727488; x=1798332288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
        b=cmCFIqNlef7KwD++pg+DIkhYDqff8boAHh65Cco8ZfR+ysXMaLwWg+cieowsBDP2se
         pQuQVOJuAOIIFMJ97vbzD5wV9XFKyTkrVdhgOYigpoRxgQ0WnxZdqYCfhNHDLvkZd3WT
         OfUf068ipn5MuTF52AZnZrzx5rUg6cBXQwxK7Xi1ip/FdZFYVeiJ9YSb9W98vqbrmQW7
         sDeQ8q1XLvm7o4EpIDNk8halQaz76j/Hrp2z81W5eajoUVj4S3Jvprey1BlJ/GWgCHjR
         GSXbVF2pcp0tB1HIT8DFFX+Dw5327FBrXqjYI1WYFchBGH1ePQH4+RpiBhVWbjXYnc78
         aUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727488; x=1798332288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdRDlbuZDKRAxMmYqdGkfb22OwB4OsQfTeuTFTxyc1I=;
        b=bhItULAe15dcC6mrUh1NBVB5Hj2+63KsZZ4V8nTRh4+k0yTYeWNnTMyStZlD/Z7N67
         +tiDwAH+Uj9TO0z4oOTyS0wVlBzzNkKH9dKrR57a0i8UuTG2b5XT5v2cFJM0sHDn6O8N
         vdYmr5UGkhaponoof979R0hZIyT7LQTCVyhibTsxJYh4fTB9FwgFM+5X/HbD/MZpp7Vm
         sz0d84H3X7XZlEdMQnxq8CnFUgFPmO0wjvz68Vb8+rhSUMRHdIDVzH3pBhAJU6gPgFgN
         hT2STgWBjcNNbvwHfsV9hZULi213ibIlLBFRRLx7YOHes0v5cJvdY3K21gA4TYFZLKhv
         jstw==
X-Gm-Message-State: AB4q+uGdh/+axLhcIi4g5t4lmQzJp+C6WrIVOqLMJUM6gEnmgcUT4/wM
	LDinYYJg4qovg6B7JG306W2RujYaeRrcP3q3h83hymUKhWdWV3o94h13zJlztiX+mE8=
X-Gm-Gg: AZFdTZeDwuOcVfqboyXaGDm08icaVgfR13LDvF36lvQpSS998P1KJz/7hrSf6ifWPpu
	HbTNbJVVdi2+O7jCm0xiprcbDAEpx3CacdIq00SaOzMbdRpqw1Xn7DhA3ZbEk/7nIExuRBZSoEd
	zpPxFU96HKbuPOxsOKCxFIE+rbN/n2UzANv9Liwlf5glMiSfS6VRgm4c5bOf9aBwJOSnF01tf1L
	iSUFnRDht1QMNyE0nhSWY+KTbQ2TaBQ8uH/vlFc66ys8F9e/S5waWGNq5iUJqXmxoygtXcaZyIt
	4oDZNT91gMV51tuoFpN6MiCOKIDTTH2URzHNjc+xvEJ+MOpOc1WXAoid5pP0PT2EHSKj383/jWu
	xf2djbROud2Bd1+PhzT1RAmGyKWQ/xs05kkH5sbZZ76OhxNPNld20J8XcQMK6CkmYUlWqXj0/Us
	NObciaBinX/RE1D6QWbBE7Ug7Y0HGkVS03epzSh0Ncp8ED0otf7x8+NkcTrtPPzHKvWcjY0n2MH
	suQvRCcQPOepFQP1wDWoB99XbYVJKubTia8g35XF4ZPqJP1oldd3vsdZH+ByuIA2ZhWS7/sCJi2
	T3BjcqJij45YhC+xyJSsfmY5kFmpiNEKAZc96lIP0LZNzUuqYUcwax4UDG7i6FMoOXHolcBfLg5
	gOrns2I939xS5qqwLtYkzD4FpaiZuQhOqk89+r+1lYe8oTuiKOEO9fABySTH5UKIXvacC5kpwBf
	P/v8lbb6A+YPKOIaezgPGXciN8VsTbUMAI1HW7SdydkBN4oFJv0M8+e41PmY0HEGwiXEWhvr4xC
	IcwG1/fDlod4wnnVQ==
X-Received: by 2002:a05:600c:a47:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdb247f059mr54482875e9.0.1797727488108;
        Sat, 19 Dec 2026 16:44:48 -0800 (PST)
Received: from [192.168.1.51] (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm7350934f8f.47.2026.12.19.16.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:44:47 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: pcm: Check buffer_accessing for pause and drain init
Date: Sun, 20 Dec 2026 01:44:46 +0100
Message-ID: <20261220004446.47725-1-divittorioluis@gmail.com>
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

Commit acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") added a runtime->buffer_accessing < 0 check to
snd_pcm_pre_start() to prevent trigger-start while a non-atomic PCM
operation (hw_params, hw_free, or prepare) holds the buffer-access lock.

However, snd_pcm_pre_pause() and snd_pcm_pre_drain_init() still invoke
driver triggers without checking runtime->buffer_accessing.  In
particular, for a PREPARED playback stream with a non-empty buffer,
snd_pcm_do_drain_init() calls snd_pcm_do_start() directly, bypassing
snd_pcm_pre_start().

Concurrent SNDRV_PCM_IOCTL_HW_PARAMS (or HW_FREE/PREPARE) can therefore
free and reallocate USB-audio endpoint URBs while DRAIN or a
pause-release transition starts them, producing a use-after-free in the
USB trigger path.

Add the same runtime->buffer_accessing < 0 check to snd_pcm_pre_pause()
and snd_pcm_pre_drain_init().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Notes (not part of the commit message):
- Process: AI-assisted finding and patch; reviewed and verified by the
  submitter.  Per Documentation/process/security-bugs.rst this is handled
  publicly with no embargo; a plain-text reproducer is available privately
  to maintainers on request and is not posted publicly.
- Kernel tested: 7.3.9 with CONFIG_KASAN=y, CONFIG_SND_PCM=y, and
  CONFIG_SND_USB_AUDIO=y, booted in QEMU/KVM with QEMU's standard
  qemu-xhci / usb-audio device; no physical USB audio hardware was
  available.
- Baseline (unpatched): KASAN failure in the snd_pcm_drain() path and
  panic in 2/2 runs of the hwparams/drain race (500-iteration harness).
- Patched: 3/3 runs x 500 iterations completed cleanly without KASAN
  reports; overlapping DRAIN attempts returned -EBADFD in 58-70 cases per
  run.  The snd_pcm_pre_pause() guard was verified by code inspection and
  warning-free build, not separately runtime-exercised.
- Patch applies cleanly to mainline
  14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0 (7.4-rc7).
- Scope note: snd_pcm_pre_resume() also calls ops->trigger(RESUME) without
  checking buffer_accessing < 0 on SNDRV_PCM_INFO_RESUME drivers; kept out
  of this minimal patch to stay within the tested DRAIN/PAUSE scope, and
  happy to include it in v2 if preferred.

 sound/core/pcm_native.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b7..d9854bf 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -1729,6 +1729,8 @@ static int snd_pcm_pre_pause(struct snd_pcm_substream *substream,
 			return -EBADFD;
 	} else if (runtime->state != SNDRV_PCM_STATE_PAUSED)
 		return -EBADFD;
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
@@ -2169,6 +2171,8 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
 	}
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
-- 
2.56.1


