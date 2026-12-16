Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459557;
	b=svco6ZW06u1nxDoHA0SwZrciu5R92FUcCAwCT3b+xRqjS3f2eirqcL1mfrl3yzR31rnn
	 XV8eeNpAOyYfNCmksjBDKHWr4R9IKxX4dpIm7LZEFrGbSGdmrNaFmIfNmFZIX8Mqs1ygG
	 q6hiRR9jtfKPucrvfZzRg4zW7elSh85uEz4nIGhs3Iezd3+fzDboPMT4y2Q/sF7d5ew1x
	 JqG4hJ1XOkA4fmFN1rHJwb3P0FlLxUMv/CEZbfo+IZq/u8MdzVCyLgARm7KRle8FjCnJs
	 Og7oBx/FseYaFUFzAWHtXT05krX/vxxVLiM9Z7nb/zYwTftnU+O0khMHljNae4R95Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
	b=UlFYWjGxaA0Azl3gso7RhKtQxZsKfTMTGKp5XGnmzoRRl3oHkmQjSxoHhPci8xQAlsJk
	 dCLccS1eaQFCZR+LbcSDe6EwgWlG+FLw2syvaI8SFq6g/GcsOH8UDUz9huFZvgyI6v2z+
	 7J1EbS0453cvbFZE8LDSZ0SMniFcpjF66+BY8rhXmiFRtGwd4axhP/gySpXfVoGsaaxrs
	 1ZRx62+veXtkc8D63vY3gIVLvDIEHblpH2DP7z8TSbreDhThElYzO/QCj+L2QhLTkphYd
	 ouWdi8w2QxX/hmbVURzAMbj413M4PMKv+orVXT1cccZ5cu7+YZBsu83NV6iNh7CPAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jd/oeb0G";
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D608606A33A
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 22:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D608606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd/oeb0G
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53ec2cc397aso80652b6e.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459553; x=1798064353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
        b=Jd/oeb0GuR1cEKFvFC9APUVIA9Ms7tzDu1aK+MtMJi6Pieehn2OVUbtq2etNSi8tGQ
         WXdQSG93jNFoVLh0JEaYW3af6KkfqLTVQDlxLZ+BQfBZYBiJVsF16Drrj7QCOU81sRP1
         KPKu4x0kgVnsEkn1KqWlPC4iTopNOlW0ac9Sij4VQooaH0GXM6I75ML1PsKUOve7Erzv
         H5ioPbpkLz7ojJC2Vg8VzkbiMvXeBfH6qCEkHUaqaLhtQ63JcHU9NIcuikX8osHcoGcZ
         6QFiQQwAbODdzWBUNcDbO2mnTu3qHU4Mi9jCmu+0I2f30/JO7NnaEd6J6MCp3B4bCW0s
         dpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459553; x=1798064353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/jzzSUgCzLQ6fRNYSYjESSuiY0mzevI/k+VmdjvUiI=;
        b=is98Wj+pKs70WnEeztCl7NkpAIAI7HDZP3BA27FKBpheWgaKDErf1rW1gRxgSiT00a
         zjZOpNKlG2EbaVsNWf8MaK6ynd/sJKoZb0uHOI5u+TjvDrYAnY7ujdLCQ/RZEWoLF8aT
         dAeEM3wOTLggGGD5PVo4RcHUO8XbFi6RXPJ+UQOtt/kOpkN3Mh9u/GD05loQiGlwC5Nz
         o2TJUSGDJGwgr6M0ENu0wdmopRFTj2ZWY1KIM9krdUH9Fqd4f8zyktcAQ8DaVQjEWZhb
         larnuHhAyCxZJVoPI9nn5r76EeaRoWLQGGyGFoaoggftjFkDzRaVSgluSoB+hOkNYKff
         J4GQ==
X-Forwarded-Encrypted: i=1; AL+hErFMi1NWaNRPm8hF7y0MrBxzzdXivLv/2GHUFy9rK6xvJrkHSBbPX1wSzm4U//3O3HIjNH6VHHrgfVbwPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAay49j7NkVL70cgzXorMQ1XoybBHirr9TSbAV42vMgl6TzywV
	SlBahDydKDIItWfO6DfvkocaxuEWSoTix5BwaYR2ilokUnHW1tK5g6qAGPFtWZ2zdZQ=
X-Gm-Gg: AZFdTZcDcmwzl27TvuzpgylyMlGLs81OdPi6RyJuc7AgQ1RrVLDKqYKgVknmJuTHFxw
	VyuJZOKO0SvUwX5omkehwPfIdLf2mQpd+n6dV9nq3w6C4HjEB2qGKexHkU904khFRAb9NaBEzst
	NuajIbxF/FOpWtr8kZYXYRaMdJKfJd1+zqSCb1G+bCJGJmQ/wQ8U/L2UMEFR9adAqRnwwUADNXy
	NpfJPc5lmuXXpWev8XfKuGky5vUkbAXNsjmXxHcnMJb2Ieq7gCdS1t4wkrzUyJ87Wj/7T4YIPfh
	UAd/fuHeZQ3rwRlDjaKUQaYDExq8m13mREvkOZcTazMUiDZMz6PhyC4fIyTO1V/R1bUtAp8I/1/
	qxrWVtzG7DfeoRoIC0ptth7pAbuX7ffhkhMRwss0PIlwC6TV9fJWIULWaYGpM4qt1v4sONyJwDq
	yjMCVNzcNiCsrCF6mLFblssRBjy3cLPPtofjKvtkryO1DrZTWg1aXo/0iMEf+Gl+H3zTAgHkktG
	HZPXEpe5vb8KsbM+Hed9e6jQCyU6OQtzGCLvO4UmKAarhAX9AIeWrs7dShbjwW0Dtw4YueMeSKn
	0A22ARDKk5CY0z9hTw12DW+XY3HqXVP3nQXpSbFnRsKjmjyf4sGJKLnLAyJfaV/df/I=
X-Received: by 2002:a05:6808:15a5:b0:523:dee6:7ae0 with SMTP id 5614622812f47-582426c3a0emr3425912b6e.58.1797459552855;
        Wed, 16 Dec 2026 14:19:12 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5255485b6e.12.2026.12.16.14.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:19:11 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Wed, 16 Dec 2026 16:18:53 -0600
Message-ID: <20261216221853.943461-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-273235@kernel.org>
References: <sashiko-outbox-273235@kernel.org>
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

Hi,

sashiko-bot found that the resume callback can send a value that was
never in the cache. I think the finding is right, and the patch below
fixes it on top of v5.

Takashi, would you prefer this folded into patch 22 as a v6, or
applied on top of v5?

Christian, can the EVO4 runtime-suspend on a normal desktop, or does
another interface keep it awake? On the iD14 MkI, usbhid keeps it
awake, so this path needs a test setup there. If you have time on the
weekend, a run with this patch on top of v5 would help too.

The finding:

- A get or put sets the cached bit before it stores the value.
- A runtime resume that a PCM open triggers does not hold
  mixer->lock, so a get can fill an empty cache entry while the
  callback runs. The callback can then read the initial zero and send
  it.
- For a mixer crosspoint, zero is 0 dB. A read alone can therefore
  set a crosspoint to unity gain.

This is worse than the race named in the commit message, where an
old value replaces a new one. The generic code has the same order
(snd_usb_get_cur_mix_value() and snd_usb_set_cur_mix_value()), but
init_mixer_values() normally fills its cache at probe. The Audient
driver does not read the crosspoints at probe, so the window is
easier to reach here.

The patch below stores the value first and sets the bit after a
barrier, and reads the bit with acquire ordering before the value.
It goes on top of v5. It does not fix the race with a put that
changes the value; that stays for the separate RFC thread, for all
drivers.

With the patch on the iD14 MkI, system resume sent the same 69 writes
as v5, in the same order. Ten runtime resumes completed without a
failed read or put, and the final control values matched the initial
ones. None of these tests forced the reported interleaving.

Thanks,
Will

-- >8 --
Subject: [PATCH] ALSA: mixer_audient: Store a cached value before its cached
 bit

A get or put sets the cached bit of a channel before it stores the
value. A runtime resume that a caller without mixer->lock triggers,
such as a PCM open, can run the resume callback while a get or put
fills an empty cache entry. The callback can then see the bit, read
the initial zero and send it to the device. For a mixer crosspoint,
zero is 0 dB, and the Audient driver does not fill the crosspoint
cache at probe, so a get alone can set a crosspoint to unity gain.

Store the value first and set the bit after a barrier. Read the bit
with acquire ordering before the value, in the callback and on a
cache hit.

This does not fix the race of the restore with a put that changes
the value: the old value can still replace the new one, as in the
generic driver.

Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-273235@kernel.org
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 47 ++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4cfa67f10a40d..7dbc10b4180f2 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -639,6 +639,30 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 	return ret;
 }
 
+/*
+ * A resume callback can read the cache while a get or put fills it (see
+ * snd_audient_resume()). Store the value before the cached bit, so that a
+ * reader that sees the bit also sees the value.
+ */
+static void snd_audient_cache_store(struct usb_mixer_elem_info *const elem,
+				    const unsigned int cidx, const u32 value)
+{
+	WRITE_ONCE(elem->cache_val[cidx], value);
+	/* pairs with test_bit_acquire() in snd_audient_cache_load() */
+	smp_mb__before_atomic();
+	set_bit(cidx, elem->cached);
+}
+
+static bool snd_audient_cache_load(struct usb_mixer_elem_info *const elem,
+				   const unsigned int cidx, u32 *const value)
+{
+	if (!test_bit_acquire(cidx, elem->cached))
+		return false;
+
+	*value = READ_ONCE(elem->cache_val[cidx]);
+
+	return true;
+}
 
 static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 			const struct snd_audient_ctrl_type *const ctype,
@@ -653,11 +677,9 @@ static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 		return -EINVAL;
 
 	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE) {
-		if (test_bit(cidx, elem->cached)) {
-			*value = elem->cache_val[cidx];
-
+		if (snd_audient_cache_load(elem, cidx, value))
 			return ctype->len;
-		} else if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
 			/*
 			 * GET_BROKEN controls are write-only: an invalid
 			 * cache entry does not trigger a GET.
@@ -678,8 +700,7 @@ static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 
 	*value = val;
 
-	set_bit(cidx, elem->cached);
-	elem->cache_val[cidx] = val;
+	snd_audient_cache_store(elem, cidx, val);
 
 	return ret;
 }
@@ -714,8 +735,7 @@ static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const elem,
 		if (ret < 0)
 			return ret;
 
-		set_bit(cidx, elem->cached);
-		elem->cache_val[cidx] = value;
+		snd_audient_cache_store(elem, cidx, value);
 	}
 
 	return val != value;
@@ -1016,6 +1036,9 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
  * device. As in the generic driver, a put can therefore run at the same time
  * if a caller without the lock, such as a PCM open, triggers the resume. The
  * old value can then replace the new one on the device and in the cache.
+ * A get or put can also fill an empty cache entry during the restore:
+ * snd_audient_cache_load() then gives the value that it stored, not the
+ * initial zero.
  */
 static int snd_audient_resume(struct usb_mixer_elem_list *list)
 {
@@ -1038,12 +1061,14 @@ static int snd_audient_resume(struct usb_mixer_elem_list *list)
 	for (i = 0; i < hwchan; i++) {
 		const unsigned int cidx = base + i;
 
-		if (cidx >= MAX_CHANNELS || !test_bit(cidx, elem->cached))
+		u32 val;
+
+		if (cidx >= MAX_CHANNELS ||
+		    !snd_audient_cache_load(elem, cidx, &val))
 			continue;
 
 		if (!failed &&
-		    snd_audient_raw_set_one(elem, ctype, cidx,
-					    elem->cache_val[cidx], true) < 0)
+		    snd_audient_raw_set_one(elem, ctype, cidx, val, true) < 0)
 			failed = true;
 
 		if (failed &&
