Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229121;
	b=yDi5+K/LbSiIvygAJqubtP6yCuD2Z8jnvCf95miplYUlDvJO5uXOsCI0ptuQ7IbwQa2X
	 Fb0hUkLP+ultnC9Vcn3t0CtAlWBYpuBZ2gZeZVPPcbslCxTYHf7QA7Ja+lzKd8FPg224F
	 +4TT3g55KACZ0qFoBTFobviELngE+NAgjcOJFHjZEFLMx10yEE+1l1c5fXcVSkBoL/DaU
	 NpNNNAUlBFU3mWLZ/sUmOauOUQAdMnyK7xaO4OawWHzLu3Ihew2NsfJux4sayxpT6S9dn
	 lO/tbcpjufrkcM/HWABaV0i1ynrwCWgHkTFN9jPQ5jiiyOB56ETRmXITmuTEM5i6Twg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
	b=pumd86c8HqSUE1tQZEdJAeRiVxnWAnyygk9WhCWqeP5OY3C9XIbo7tp5h9sPafAvIGrL
	 8tkWiM8M6Vvwxkx4XmzwzfR8CpJkq6EjephhKtd6veb8sdPy1jAGA5YgBYbFmTKsT/+xi
	 di7VGCr8VZB6L6etcmBHYJVUGFrktT4miopBoa6sBDiBxgIHXcgLByg2U524F2uiUasBF
	 sxKrpKhyOQ/Mx8rwkpPOd1i0V1GQ3vfbt6u1QbDzESL4GswlKYyL11GzIVkAxBvnPIk9G
	 5Wlhjb5maX4v4lt8ngib01y+CB5iwALIlD7lsx+f6m5dd4+nAzZ9HeQBtXH9Tla1hAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYfZIUNq;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECEB606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECEB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYfZIUNq
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eba406428so12047641cf.0
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 22:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229120; x=1797833920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
        b=SYfZIUNqrpzJioWsYRFRXCRIZzG5c9xOpYIZ4SEWywtuyEWCfDftR4J0oCT5MWEsk9
         baV6nHGCstp9MgDZk8XQQ6C0QRlDtUY9jUc+/aeTmbaqIU/axWEnysPC+oi5Lt4/tWJw
         ZTFje1e7A3GcHUmfIJRJ4gDqc2f6Syn/vx3fj0eYBsjx1WxlegqIzMW9ELkOo0e8L0lL
         0nV5q6fK84HectnMPBrgMWRil7KC8ZlyYHekqCGz8OUuDnXbYK8Mbspi8n2w68ozCum2
         LHhixrrAO0003rA7IHPUl61uGxEVwelYq1BABMtr1TV92qjQYKBCSKpyl5LytHel5lAb
         LHQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229120; x=1797833920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqfhIFX7bhiZBsqLwimiJ4kF9AO00IFNe1X2BZRmfqk=;
        b=YVgmRDDGvA/RKEBOXylmhTMXBmoG7XljdnhaCRTWIZeGxkYFdwKlcfiLArKUuQiG8t
         soWrjx7saAiZdmy1drTyBjUXRN+9h6qgr/C1gVfFk2OOY13jB9LKH/39brnp7w7NDEWE
         /usChJ3qAFcVvgeCi2ikHkTJkrLB/nuHyTFeRZouSsaJe/xVMb2yf2VsxE8Ko1foXjpr
         paVr88wlLypHPSd2dgUoyNMzWBShX1yaZF4vgrsHCpHovdPYBRgeyVsiSbrlRikW92Q6
         /BCggfIW06sB99msWUJP2471W32YIEoNS+HkaXUytpWhVcX5L8EGFaVwBqTChBwudHvC
         tXfg==
X-Forwarded-Encrypted: i=1; AL+hErH/q1wa+bfjUk/MgjEU3gS3sypKLAYe1ddYIG2nL2NAczqNve12oJAFbfSfwSgZ499JNSQsr78QbemH8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zHLrFJR9Tl7sQ41aFomqB4cY3cFqDlu5tZbLJdlmrvgdPbP2p
	P1mhuyMTd7MmkcE8Hp/YwP8db7dtRdvKAI32DRFjcQ+c8llkLzBrKbRc
X-Gm-Gg: AZFdTZf5kD5pO2V5SP9taZVkuJGhLmf7dU+V07s5jucnPO6SeTq5DNswpoHL09oxqLe
	D6GYm82ITM/9MLBoGBzVJeDb6txQ7l3skBuvJ0ENxo8bfa9O7GjrClO/TYRxDCAyYe+/YXZohqt
	JYM2fS7SBLU/gcLW/2LJcI+thaBy9/OYQhVl5TNrzX+dWWRj4dKjj9LnPob4PBHFHHFF8QQ1/SU
	D2CWKCfup0KA+/UxPgu45w7KsWoEx1KC924x45bPLSrDY2TJrOkePf31a/EM6lRxUj04au0RNkw
	6Gw39gHfPDXHmkFumXM5CFWYt+d6cDdkXDDDLK3KXcLQAW1Jotrb2kKTmMb/okFSTBLEzaClvXv
	y2rSav8AQhHo1D8tct4paL0jNnHmTP0HyIWtc/1FI/Kz/tos/CpYTQTMSAIP9VspyHthedW8bua
	CDgG9aY9QvJRIXtuux79EaIClC18andaUv3a2Mkj8gcKfta7w/yUPMZThlRJA0FQspJpuzgRYDL
	WSMDbujFc2A/1E2f6AHGRxj8RkYLrtMV20UkRQ4SK8F7BoRICK8TU0KD9JjkjZE7LrAQxAtwnDG
	IO47y18jsXWrevOi3LNi/CkgEKmSLfqSooGBYWmQtKuNxe8mC2h42vUkJi6HmQ8J7iqb3tgVJqI
	cfb5JvrnUtIuaV5seULgx1SHnt+6HAnR9IVgntrN0z5N0LBWKcNc=
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr59391081cf.39.1797229120485;
        Sun, 13 Dec 2026 22:18:40 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd2a314sm34277961cf.4.2026.12.13.22.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:18:40 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: hda: Set up the BDL again after loading the DSP on resume
Date: Mon, 14 Dec 2026 02:18:29 -0400
Message-ID: <20261214061829.1024971-1-jdsangster24@gmail.com>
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

When a PCM stream is open over a system suspend, loading the DSP firmware
on resume borrows the first playback stream from it.
snd_hda_codec_load_dsp_prepare() saves struct azx_dev and
snd_hda_codec_load_dsp_cleanup() restores it, but the BDL itself isn't
saved: snd_hdac_dsp_prepare() writes the entries of the DSP buffer to the
same memory, and that buffer is freed in the cleanup.

The next prepare of the PCM calls snd_hdac_stream_set_params(), which
only sets up the BDL if the buffer size, the period size or the format
has changed.  They are the same as before the suspend, so the stream is
started with the BDL of the freed DSP buffer.

On a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) with
kernel 7.0, playback was dead after a resume from S3 with a running
stream: the PCM was in the RUNNING state, but the hardware pointer stayed
at 0 and there were no interrupts until the PCM was closed and opened
again.  The IOMMU reported:

  snd_hda_intel 0000:07:00.0: AMD-Vi: Event logged
    [IO_PAGE_FAULT domain=0x001c address=0xfec80000 flags=0x0000]

snd_hdac_dsp_cleanup() does clear these parameters, but restoring the
saved struct brings the old values back.  Clear them again after the
restore, so that the next prepare sets up the BDL for the PCM.

Tested on the same AE-5 Plus with the fix applied to Ubuntu's 7.0 kernel:
a stream that was playing when the system went to S3 kept playing after
the resume, a new stream played too, and there were no IOMMU faults.

Fixes: eb49faa6a470 ("ALSA: hda - Fix abuse of snd_hda_lock_devices() for DSP loader")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/common/controller.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/controller.c b/sound/hda/common/controller.c
index 18dae022b324..9f6edc71d5f1 100644
--- a/sound/hda/common/controller.c
+++ b/sound/hda/common/controller.c
@@ -1007,8 +1007,17 @@ void snd_hda_codec_load_dsp_cleanup(struct hda_codec *codec,
 
 	snd_hdac_dsp_cleanup(hstr, dmab);
 	guard(spinlock_irq)(&bus->reg_lock);
-	if (hstr->opened)
+	if (hstr->opened) {
 		*azx_dev = chip->saved_azx_dev;
+		/*
+		 * The BDL still describes the DSP buffer, which is freed now.
+		 * Forget the parameters so that the next prepare sets it up
+		 * again for the PCM.
+		 */
+		hstr->bufsize = 0;
+		hstr->period_bytes = 0;
+		hstr->format_val = 0;
+	}
 	hstr->locked = false;
 }
 EXPORT_SYMBOL_GPL(snd_hda_codec_load_dsp_cleanup);

base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.56.1

