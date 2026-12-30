Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634807;
	b=rxO1VXNLUjeq1wYhh6cwTQvUSgyuuYa5qoVhbD+WN0juuCJgkuNK9hfaIQlqLFBIfF3r
	 HR8DGHjSfivHHt7X3OzugyKfSgl4+OvtcSQ6l7fY1+EFzNp2ENu0SiXsUDD1cfAdwNKJL
	 Koum3bZZtXT/s3zRu+5Z25cSC2Mvj6uiXC3e0bvDl5jZcVHgKQB2/B0GfaI1JRPYUMwuu
	 Y8TRkLmImBrZdYiV6EV9+aw8vQWQiNUQYhDaHo/ypx+wCBLOHz3uGAPGEakT6chBq5FXD
	 3cEeexCZ9TpfAtrD8wvfFUhFyltkFsdCqv4r1vpXwSo2ves/m+a6QfveS2A72XKxSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=8vi48FlYz1sVz/JJE2JP+qCwPSogphI0Tttq9Bjomdg=;
	b=t5vb9WCuEZQF52k4CITjZ6vLCp8GnoP8Bu7v38rTLxL8H9DDLV/pUXskwY2NUyYgLaY7
	 vaNNvtCn4r//GVXM9QZy8sgornQXHUysbXKM+lQ17KW9egr6sqel9EoiStz4duTjeEeeo
	 aOcpiDCR+EVM1Yd44ACpW7FsEFt3fbdJXU9HlM+41EVkchfsVx+HVh1vAsObL6w5KXijN
	 AKfqhOrDNRs42fdazzBndpHikFaZib6Aj7fLRtgJGGQF5QlkSqQWS6MeIQwTrEfNAayXK
	 Luaxuhr9aRRf/SonFac6biTRdtZBmn2C8UxraBOBDYMKrwvmaLz4p0bsOAqCCzYl7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U+cz74Cu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718F5606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 12:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718F5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U+cz74Cu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso51250205e9.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 04:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798634806; x=1799239606; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vi48FlYz1sVz/JJE2JP+qCwPSogphI0Tttq9Bjomdg=;
        b=U+cz74CuWDnQmm7K0wl13BxUb1IlPLZyRJCLbSEOFxvYLUytUgojv2eZq6pE7NTQ8p
         r4UeekwjbNLY5AdumSxoonBLD68aOwutOfMKCVytYrV7zDQKrL92F+IiarhMWOyyx2NI
         Auh3dclk8njhP1Oowr34PnVvaRm/CP2WAikre2zzkMKAsFA1duvMXFDcnkgClTfvkamC
         U9HexOHsyHL/RpqpjzsKf9rw3FFS4X/ArHCnHbHZEQVUNBf8fvWKpKjWaUIdathLtZXW
         chpNADCys9uufGm2JrOxAU1YQiRIm96b8YqVoH+DciueEVnN3dTvUfJ7W4tESUgJTZ/I
         JjKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634806; x=1799239606;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8vi48FlYz1sVz/JJE2JP+qCwPSogphI0Tttq9Bjomdg=;
        b=ecScDCktSLks+jerIdPoZ3UNP9/gHIitqrBiwRTRY8BTRpCccwSS1A1m+FGhWuuXwy
         Diczp3r8gk9OS+4nFRtvSknznuU+dl/84wFQhzGozhD+W3sWqDRMrvV6smxCH9M9tyst
         hJ9DAkXtMGOciA08BgbI4dXhz+FTXsaGHkGH0tYALE+AY/tEpuEvw0cNxs6CquCFySPE
         dCiH08psHzrkrL14d4b/W6aHtm+2hB12lUA+KDE5mmPy4T3Zm3XAo2gFrKXVdnC9a7IN
         ZSs7Mzio4/B2BXCyjQLDwoteVO8iaCw37cpS35SqC1x+pSnSZmUNhv/EGeYcxxnz4ez+
         IZxA==
X-Forwarded-Encrypted: i=1; AL+hErFZ3rHkB6dic40/eRB6DFrxSn2dEqwl/A9xfqRa3fKQp+YhVEU+nHAqA5fYqjpCABjwNyNZ7ScVrUYJ+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3usTQMweQVOeyCXglD6GgW82Zb5JYbHOB/tkG4xC2M5/yFJDi
	UuhXJ4mb8qVbhOCWYNoCsGVDL4Ch3WeH7AKRAPFACS/SWfkMbHjS2ceRcU3T6afA37A=
X-Gm-Gg: AZFdTZefQwgMerxK9+vZXdGeb8EMbnY/CBHlKTuHvnlMEWnxyzI327T+DMeQoilvyk+
	Uz3oye7YMBcSDEnpgVItC4DhP2kEQIfNQbJWfZCRxpu/wU3zPrFXfF674M5c95em9eN1XvrvIPs
	UArfj0OkPohT1V8NXTHMGuM8uKXwXFlVo4l4I39rI0qXwZuliL8EwsqCIzelCW0pMXx+HLVMocS
	7j6Y59iHBMG7tExOIiW+h8JSEfmI/Gr4NXAOG3e3A004hUnnFZFUtuXj0zhBRexExhXHL+9rSKe
	37ks8lcJRbc/LZ9EOrRdXbLS2OFmRcMrRwFecWVSBbSkXdCJGoojNAUDYDw610b0Xmev0wuh04k
	bl/ZPrvMnnatxU38BNN53P7v4jqYc2NzTm8ROmYmvG8McOHSycc/juLvC8Hb4hq6xx0ZotDxyvl
	rZsvPPXeYaoku1+ysunTn3cvAGYoooLY1xl5Xv51DLQvNvVNi//5th31HSZDKkAwSMzFRZiuZ5f
	vXiLMjyVniMWU5dLYlpAPXEFbut+kGVXJ4MfNkSASuuA2z1PAJt23eAVdLZSY/c77EZSdT4S4vw
	/oVfXjLETZBerPKoJK0VpMm7U4TkObqmnS7XYob1
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id 5b1f17b1804b1-4bdcf8df3e5mr434385465e9.30.1798634805165;
        Wed, 30 Dec 2026 04:46:45 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71354206f8f.9.2026.12.30.04.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:46:44 -0800 (PST)
Date: Wed, 30 Dec 2026 15:46:41 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	=?iso-8859-1?Q?C=E1ssio?= Gabriel <cassiogabrielcontato@gmail.com>,
	linux-sound@vger.kernel.org, Krzysztof Helt <krzysztof.h1@wp.pl>
Subject: [PATCH] ALSA: msnd: don't call disable_irq() under a spinlock
Message-ID: <azT9MfNz0UJvhJjT@stanley.mountain>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The disable_irq() function calls might_sleep() and synchronize_irq(), so
it can't be called while holding a spinlock.  With
CONFIG_DEBUG_ATOMIC_SLEEP this prints a "sleeping function called from
invalid context" warning every time the device is closed.

Also the interrupt handler can take the same lock: snd_msnd_interrupt()
-> snd_msnd_eval_dsp_msg() -> snd_msnd_DAPQ() -> snd_msnd_send_dsp_cmd()
takes dev->lock.  So if the interrupt handler is running on another CPU
then the synchronize_irq() inside disable_irq() waits for it while it
spins on the lock we hold, and that's a deadlock.

Only the port writes need the lock.  Call disable_irq() after dropping
it.

Fixes: f6c638350275 ("ALSA: Turtle Beach Multisound Classic/Pinnacle driver")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Smatch and AI.  Untested.

 sound/isa/msnd/msnd.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/sound/isa/msnd/msnd.c b/sound/isa/msnd/msnd.c
index 77367e102fda2..5c89ac2fd0918 100644
--- a/sound/isa/msnd/msnd.c
+++ b/sound/isa/msnd/msnd.c
@@ -152,20 +152,26 @@ static int __snd_msnd_enable_irq(struct snd_msnd *dev)
 
 static int __snd_msnd_disable_irq(struct snd_msnd *dev)
 {
+	int ret;
+
 	dev_dbg(dev->card->dev, LOGNAME ": Disabling IRQ\n");
 
-	guard(spinlock_irqsave)(&dev->lock);
-	if (snd_msnd_wait_TXDE(dev) == 0) {
-		outb(inb(dev->io + HP_ICR) & ~HPICR_RREQ, dev->io + HP_ICR);
-		if (dev->type == msndClassic)
-			outb(HPIRQ_NONE, dev->io + HP_IRQM);
-		disable_irq(dev->irq);
-		return 0;
+	scoped_guard(spinlock_irqsave, &dev->lock) {
+		ret = snd_msnd_wait_TXDE(dev);
+		if (ret == 0) {
+			outb(inb(dev->io + HP_ICR) & ~HPICR_RREQ, dev->io + HP_ICR);
+			if (dev->type == msndClassic)
+				outb(HPIRQ_NONE, dev->io + HP_IRQM);
+		}
 	}
 
-	dev_dbg(dev->card->dev, LOGNAME ": Disable IRQ failed\n");
+	if (ret) {
+		dev_dbg(dev->card->dev, LOGNAME ": Disable IRQ failed\n");
+		return -EIO;
+	}
 
-	return -EIO;
+	disable_irq(dev->irq);
+	return 0;
 }
 
 int snd_msnd_enable_irq(struct snd_msnd *dev)
-- 
2.55.0

