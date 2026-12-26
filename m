Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292234;
	b=Gq/iiOoFEvZfZJaeN9JCjrBAiE08aSkYnoKNpdURij6w8Mh7gRVns5Pm1KueU5lni34x
	 LzWzOOjX9TSkaEDvhR/lPI4EhLRctwFL357cb05bxHlI/XiiGUoBxR2AXUMgcxCBwIwFK
	 QOBoWDzLY+w/HCv6b+awW/HwExuICey3H1seXhxnKLlZB/hzCiIMiPL+BUjcJuEP7pH9g
	 g6cfrKXoqlEOam4yADc7amIM6/i0U+9dGZRGXXZEkxNTbOKXLvgI93oCmY5wSMK/duORE
	 GUZ4Oo4SjQezsaxLmPb44HsDPaScNSCuDFhqxBNGBuHKDmR0yWaDU2SeXP6iaIaEQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gQ0T70N6FyKj27yG2AX1X4W0ONksLspJ8HBtz4Lvqc8=;
	b=cAKgrZJgfSgLuuokFVhzpQpSAJsHN4MUIgEJDDS/8WUSOfIbv7tQ00AsqEOulWNsrWAl
	 35ECUQEXOrSUHEODeG+zo47It4rkO/dwFTTpNMv2yNB8AuJLpLRZd61YRqYuQcmupjedq
	 cNEVVPJFuBuf/BDi7n0CRmUxwRcZpYlBwTFPzuhoBuO4r0r0WYgEgqaMl7YQ2N59EEjIi
	 4u0UATLhD0Wbjvo6qj6VF6hEd/Gi6YdHTewtUBbBUa8l4QAC7IZeyHJGrS98jHxegCdMH
	 drFtQTTu3FbUKRunwCaoYThM92yHOcbRDGKgSTAipMDKd1vpFSqyquQAYfxMyTv+zPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1DMoIuk;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951DB606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1DMoIuk
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f720af013eso25868115ad.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 05:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292233; x=1798897033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQ0T70N6FyKj27yG2AX1X4W0ONksLspJ8HBtz4Lvqc8=;
        b=v1DMoIukGPsFVVZVi0skPZYYYVk+3SPujSHC/iiI7MdNR14kqHHwJk4UKD9FL+9SjZ
         jJSeFVtvkoOAdp64xMl1fJb9asXbl2nMokFTpaaar1uoByCoMvz3lblvIQhfngpsg5SI
         QOiZ8CF30DMG/qB9Z6QhQzgZ8uX9nviauluz4vo3wN/4wfzHc4O0vAy2pxPD+jCCYiPF
         SjuVPX/NsOU5DKPES98YxJ8G1Oo8K0aW19kcS7S26laDBXZLErUjyYqdwRwokiURrk6V
         tfDXq7Yig7MlW0ni+e9rguMkl4zCxkZIhHyCPzvjdC7tTnztFDfHdo15+LoCo/CmtJO5
         o2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292233; x=1798897033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQ0T70N6FyKj27yG2AX1X4W0ONksLspJ8HBtz4Lvqc8=;
        b=mkPzkpevm2+W1cBYZCMmhBbtgSEdsqEwVOt+CrqsMDx4vcKm/TMUfNNglbub/SYWvd
         BgxgLqp+gCgbNIVMwFdoW3o7UdXevfPnaJCn6KlouryTMaxnjh7UV7ckhlapIPQELlfq
         C0LVvSq5D8RTxZuNRlxdlwyAuTWhJwTPDYAQNewGti3c496zypAlvS2FxOSZcwAT4gOR
         lCqHV4dfjITaLtnViGR53PzuVbbUIbYTRCEJs77lkARn4Dh7IEfhByuy7CL2HHzDSfPB
         US/mPf8ARoG5Rn1oP4dHm4QnnR4bNKbh8It4O+IeV+qq3YMvLL9HbrF4f9V7+cELj3pr
         UlkA==
X-Gm-Message-State: AB4q+uEoUdapdHGLUggW7n+l33cBL/lu+jOFGeTuaR6mZGNJ/9MRMtBJ
	jO+XkqgJkjhTg8GEFceaQaVIQTNZsRldnOsyAMeG8xnf06IDpVO3778auiZyELo3nR4=
X-Gm-Gg: AZFdTZfq9IA6o4JAY6/vmel+0qn2m6KUnRadHXEwlkJRYLUD35j7YFWhzhMkQDuthIy
	GDiidBAekUWJWKk/8ezDn1QbLqosGqaqN/e3Y7lFVOUuBged8kHOnBkzgiUIo+8biDjUaufZK6Z
	ju9yDntf2xIOKnhu9WtKeLEEXlg6E5dxPENYB0rzJJcFLL5F+QBVVe6jLHZNUODRZdHipBy4zRM
	0k6bm9wHS90GZoclXZTg/sPjT4FrVZyf+fHv2gnSG3SeQlF4/rOxKtqqjZir9baPNxrwKl9jD2L
	DK2LelePbXR9mEcWCVjQutUWUtmh8pKDckkSebKKHz9FYeBl52oPtEdhyUdHeEEji2PeTRcZNoB
	fgmsTWu0QegCvZf3fFS6GpfNQ9QKOuVWHRpsdU8lTBxfheAnzkgJUstrdPnYO7jw1MWoR6Niji5
	XZwoDkQ1Too1/uxJPrzIO16lH42EOOFxpaF+50QK8bXdUDLEiThYUtj/Ia6fMN5cJ9vV8Ho6ME5
	G/sgFtbbCk3P6wEKWpOv/TOP5txHuN9dq+aPCy+ShU3ZNNwQZLuPr49mAS9Ay3avP1+03rIo1SN
	GM+EpWay9sdSNbHIZ7TlN9b1LLYu5RcAvo9PWbOUmELitGWu5Vm0mL8fu+PU1ecmmNbWcu+wtkw
	am18x44ucfoBl5q4xXg==
X-Received: by 2002:a17:903:370b:b0:2f6:2348:9700 with SMTP id d9443c01a7336-2f7722671d5mr125794795ad.64.1798292232810;
        Sat, 26 Dec 2026 05:37:12 -0800 (PST)
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm114523485ad.20.2026.12.26.05.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:37:12 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] ALSA: usb-audio: Treat UAC2 bmFormats of 0xffffffff as PCM for Yamaha
Date: Sat, 26 Dec 2026 22:36:04 +0900
Message-ID: <20261226133603.428122-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The capture interface of the vendor-specific UAC2 configuration of the
Yamaha and Steinberg devices below reports bmFormats = 0xffffffff in its
AS_GENERAL descriptor, while the playback interface reports PCM only.
Both describe 32-bit subslots in their format type descriptors. This is
seen in the lsusb -v output of each device (the ZG02 at hand, the others
from public probes on linux-hardware.org):

  Yamaha ZG02      0499:1516  configuration 1
  Yamaha ZG01      0499:1513  configuration 1
  Steinberg UR22C  0499:172f  configuration 2
  Steinberg UR44C  0499:1730  configuration 2
  Steinberg UR24C  0499:174d  configuration 2
  Yamaha DM3       0499:1750  configuration 2

The other devices have a class-compliant configuration 1, which reports
PCM only. Of the devices above, the driver binds only the ZG02 and
configuration 2 of the UR22C today.

As a result, the driver advertises U8, S32_LE, FLOAT_LE, MU_LAW, A_LAW and
SPECIAL for capture and flags the altsetting as DSD raw capable.
Playback is implicit-feedback synced to the capture endpoint, and the
driver limits it to the format that endpoint runs with. As playback
supports S32_LE only, opening capture with any other format makes
playback fail to open with -EINVAL. On the ZG02, capture opened as
FLOAT_LE, as PipeWire does, also gives wrong samples, while S32_LE
gives correct ones. Commit b606b54b2752 ("ALSA: usb-audio: fix the
format bits of the Steinberg UR22C") works around this for the UR22C
only.

Bits 5 to 30 of bmFormats are reserved in UAC2, so 0xffffffff is never
a valid value. Treat it as PCM, as is already done for an invalid
format type in UAC1, and drop the UR22C-specific check. Limit this to
Yamaha (0x0499), the only vendor whose devices are known to report it.

Fixes: e7c66b3e249e ("ALSA: usb-audio: Add quirk for Yamaha ZG02")
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
Tested with a ZG02 and PipeWire 1.6.2 on tiwai/sound.git for-next.
Without the patch, playback does not start and the captured samples are
garbage. With it, both work, also without the WirePlumber rule
(audio.format = S32LE) that I have used as a workaround so far.

I also added a check for this problem to the test script from my previous
ZG02 series. It fails without the patch and passes with it:
https://github.com/Ponsuke07/zg02-capture-test

Claude Code (Claude Opus 5.5 and 5.6) was used for the analysis, the
descriptor survey, the fix, the changelog and the tests.

 sound/usb/format.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..a29c93516 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -57,10 +57,14 @@ static u64 parse_audio_format_i_type(struct snd_usb_audio *chip,
 		sample_width = fmt->bBitResolution;
 		sample_bytes = fmt->bSubslotSize;
 
-		/* Steinberg UR22C workaround: config 2 capture sets 0xffffffff */
-		if (chip->usb_id == USB_ID(0x0499, 0x172f) &&
-		    format == 0xffffffff)
+		/* Yamaha workaround: vendor-specific UAC2 capture sets all bits */
+		if (USB_ID_VENDOR(chip->usb_id) == 0x0499 &&
+		    format == 0xffffffff) {
+			usb_audio_info(chip,
+				       "%u:%d: invalid format bits 0x%llx, processed as PCM\n",
+				       fp->iface, fp->altsetting, format);
 			format = 1;
+		}
 
 		if (format & UAC2_FORMAT_TYPE_I_RAW_DATA) {
 			pcm_formats |= SNDRV_PCM_FMTBIT_SPECIAL;

base-commit: e98de5351ed1f153c653cd434b09554201607764
-- 
2.43.0

