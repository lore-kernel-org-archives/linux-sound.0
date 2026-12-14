Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287839;
	b=aq5QpPK577d9C3Z2KgyhAXo3ngNoaVIxQ1CIvAzbnEvqa7rYa0OmAITZatZ0qPbPJ0ZT
	 WXL3AgDuEp66FbdGgiH9YeCK/5v57zL8xk35+7BXRYR1bBKjBCXS76ztPiVkYSBuMocSd
	 UIHTbBpMh8OyPpwBl/8cQ/zJcCEHMkzjKG+MA7WpWVerm00UpRTJDyMumTB6sHTKxSJjL
	 SID2agGf9eLtvrCIC0e59bYgYE7Fki+Tl2KWG7Ls6dhXoE5uEj50PqLTLAhvgtqYbBrTZ
	 kHXyhGMwKvUtQxPKZ36JhGx2d3b96ZiK40jiQmNsT51mY0Fntd+EGYfz4v9c9Jq4noA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R+I1qeArCDYk2Ubemw4zeE6XMFJ5a6LiNf4EUlMsVW4=;
	b=QI+7cJBXx1pMDaBAzxDm2R42q/pZ04lPQGaFNEe6k0tbakOmAFbAyva/EKgnePpYkmwj
	 1mjXTQNP1xjLOaRirNQllWzpnc/oRGlgLI9EDEmXZVr3n7Lz/zoK2GVoahDX/5hZqsx6E
	 YXRqfJ4UvcYnqMCYU5PYdC9frBx7sEtHZgDxCRHWvXuum9XFObbh2m2cqncZfCY059Nkj
	 HZG1JG1VAyuzOSHoTZD5ExFVxZOU/96h7LD2ujYYd3spNlOjT6N5RRWOHcoDuPhX8qim8
	 SiTT6PAmKqwhyqWiUt+Zl5twKwO1U66d40zFfdZoOseJTZ6PVdyM6YGRB/GhywvWfLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bFI7/Ij+";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBDC606A31F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFI7/Ij+
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8479f46ecd8so11503a34.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 14:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287837; x=1797892637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+I1qeArCDYk2Ubemw4zeE6XMFJ5a6LiNf4EUlMsVW4=;
        b=bFI7/Ij+K7IkGOfBbIQ743HKJO68uFZDjT/oS+M70YVOQ4cbJhzYPOHdW2C8bXVJ7I
         bMblwwHF74jJv6DMduz9dioqnWNsux8HEFj636QmvQiRm132TTMWWkHq7MMyN0aLcIyt
         j6c3TJHaKs1ptMA66AaT843v7jrMAJF4LNq/R1r3twowyfbdR5oaMUlls+9M50ALnlo2
         tG3oFvmWJjX3MJH6O1iLOCkE22GzJ+AgsCHmBamK9VDkZqGoH0gesVuPRLzi6raXVjXb
         XcVoLOg7lSalO7JlzCuEBZk8ANV2PGo/LkLUBwbPfxmbfUzg1V677NNFhjcdbaWQh3dB
         hUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287837; x=1797892637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R+I1qeArCDYk2Ubemw4zeE6XMFJ5a6LiNf4EUlMsVW4=;
        b=F49THa82h4dgFqyAuUbADlgNvoZL3VQ/o4iYEAE/6eeIiXMVBN1EQRZiunDdh1Bv54
         SZxuASWvRB7Ftx+3RK59Pk7a0SzJmOWeU1Oao575LeAjsfMRJNj2+L16qwXjZ4k6E+mD
         rPFc7AuKzpwKGlBBg0lPn3eqlO0mo2GFXR2ByzWfFy9TPLkUFaPOPS8cQo48TmTu04p9
         LmNdCQme+TdSmXhinKzmzca/DxGHPOLkTTVKaD8mHnCkDwhcPMjJPPAMUMJymrWJaFIT
         sPeJwu16QblcUHMd+qRmzMdTmdusEsqwMtroQ/JhUuQQ3fvi3+GKn1H6Upvf47Tntt3I
         TydA==
X-Forwarded-Encrypted: i=1; AL+hErF2SFyqr8Kgfv3N5fMfWpfg9it+ZgUr0v451J1m4pnTYMmF4Z8Vve4tIj2+t3F3UEdjWbwBapapzbXhvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ULtEUMT3KgsBokCtri75l5i02tsEZV3tKL8mEDJT8AroHVkf8
	7oSlI0Brv2MMxud3IOW8bZ9Ti/sxCHQHrApLpeREYu+UCrcqeSTKHL8b04W7EQX2rro=
X-Gm-Gg: AZFdTZexkao1ww2gyTWVhh+0XLD3LW6uzhGL3JKx1OEIk3+ctAFumsm7oh+KGpMVF8Q
	Gpt0k3j3gqD1EmONKMWsDooqIC5Nr+Tpbh+2YdPyIE5EYUaB7iUun/ZcGsMmUAQqmHcvtMQjzMo
	YUK4Xwjw8yKcNlSukeentxQccK8hu9KIGpuIuA6srp0PbTbBtnt4uJJq/6SY+8R86jt7En57PjM
	6InXLp0XazEuFsThIlPlsCPbD0g4n3yu5NLuop+2w9MZuhUwgPiLxuysVg0zF/xCUapx6cGiii4
	5KYqMpqb6ueQF+AcQ4pEtlSO1dDwD5vlmPcg1mLBiDehSsn4qWFNa0QsqtuOTWQBTOvimVgpDci
	Qu0rkA7WgPG0dhlVkmt2ytxRCbm80qQhgUDCW5Kq2599H78Q1WImmjP9gMud/nOy4J0+wAMSBZo
	+Vj4MCRKgbV0QqRClp9G8ar7tfTRIgOGb5Xjy0B+rL1XN9OIdu7GUgvTbPsCCoPGVuC7JILN/Dm
	JLifHyBZMHUsJr/Z6Tbtc8pQ+o+NhmSsqGzA4uHRCaGDRjpAR8gSx032klxYtKpXVk7jtX+MuRV
	qUJrkLo7wjlrwXSprcG+dhm2+5XMtZTt8EVDmBaS0i0V7Q==
X-Received: by 2002:a05:6830:270b:b0:816:b03e:f9dc with SMTP id 46e09a7af769-86474f93634mr7412969a34.5.1797287837441;
        Mon, 14 Dec 2026 14:37:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961473cfsm127022a34.8.2026.12.14.14.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:37:16 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v4 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Mon, 14 Dec 2026 16:36:51 -0600
Message-ID: <20261214223651.816795-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayBFGiyn27C7oP1V@khmer.arcnet>
References: <ayBFGiyn27C7oP1V@khmer.arcnet>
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

Hi Christian,

> Do they rely on it being taken by the triggering function and does
> this cover all code paths, including snd_usb_autoresume?

Not all of them, as far as I can see from the code:

- A generic feature unit get or put takes mixer->lock before the PM
  reference. If that resumes the device, the restore runs in the same
  thread, under the lock.
- On a system resume, snd_power_ref_and_wait() holds the controls back.
- snd_usb_pcm_open() calls snd_usb_autoresume() without the lock. A put
  at that moment passes snd_usb_autoresume() at once, because
  chip->active is already raised. It can then run in the middle of
  restore_mixer_value(), and the old value can replace the new one on
  the device and in the cache.

So it seems the generic driver has the same gap, and I agree that the
fix does not belong in this series.

> Could we solve the issue by reordering CLASS(snd_usb_lock,...) and
> guard(mutex)(...) in the audient driver instead of adding this new
> mutex?

Yes, I'll do that in v5 and drop the second mutex. mixer->lock comes
first, so the gets and puts of the Audient controls use the same lock as
those of the generic feature units. The resume callbacks take no lock. A
resume triggered without mixer->lock, such as the PCM open, can still
overwrite a put that runs at the same time, as in the generic driver. I
would rather fix that once for all drivers.

I'd also change the restore in two ways, both closer to the generic
driver:

1. v4 sends nothing more after the first failed write. That is too
   strict: one stalled request would leave all later controls without a
   restore. In v5 a failed write ends the restore of that control only,
   as in restore_mixer_value(). A device that stops answering during the
   restore could then cost one USB timeout per control, as it can with
   the generic controls. If that ever matters, I think the stop belongs
   in snd_usb_mixer_resume(), for all controls.
2. A write-only channel that was not written keeps its cached value. v4
   drops it, and without the second mutex that could drop a value that
   was just put. A get then returns the cached value, and the next
   resume can try it again. A readable channel still drops its cached
   value, so that the next get reads the device.

With that done, the mutex, the failure flag and the private data of v4
are gone, and one resume callback per control is left. Patches 1 to 21
stay as they are.

The new patch 22 is below. On the iD14 it passes a system suspend, and
runtime resumes while one process reads all controls and another writes
one of them. It also passes both with an injected write failure. The
race with a PCM open is not tested. Is this OK with you for v5?

For the broader discussion, on your two ideas:

- A guard in snd_usb_autoresume() would deadlock as the code is now,
  because the generic get and put already hold mixer->lock when they
  call it.
- The PM reference before the lock everywhere would let the restore take
  mixer->lock. The new GSX 1000 quirk uses that order, with a lock of
  its own. But I think there is another problem to fix (see below)
  before we could use that order everywhere.

The problem I mentioned, for the future RFC:

An unsent version of this patch took the PM reference first, as v4 does.
With it, some gets on the iD14 failed with -EPROTO in 3 of 10 runtime
resumes. I suspect that a second caller of snd_usb_autoresume() returns
before the device is awake, and sends its request too early. With
mixer->lock first I saw no failure in 10 resumes. That is a small
sample, but it fits: a get that takes the lock waits while another get
resumes the device under the same lock. A PCM open takes no lock, so a
get at that moment could still fail. Maybe one change in
snd_usb_autoresume() can fix both problems. Shall we put this in the
same RFC as the cache race with the status interrupt?

Thanks,
Will

-- >8 --
Subject: [PATCH] ALSA: mixer_audient: Restore cached controls on resume

The driver does not restore its controls on resume. A reset-resume
can keep the card while the device loses its state, and the cache
then disagrees with the device. For a cached control, a get returns the
old value. A put of that value on a readable control sends nothing. The
write-only controls keep their power-on values. Replacing the generic
iD14 MkI FU 12 control also dropped the restore that the generic
control did on resume.

Add a resume callback that sends each cached value of a control again,
as restore_mixer_value() does for the generic controls. The usual udev
rules do not run alsactl restore when a resume keeps the card.

As in the generic driver, a failed write ends the restore of that
control only and does not fail the resume. A readable channel that was
not written drops its cached value, and the next get reads the device.
A write-only channel keeps its cached value: a get returns that value, a
put is always sent, and the next resume can try the value again.

The callback cannot take mixer->lock: a get or put holds that lock
while it resumes the device, and the resume calls the callback in the
same thread. Take mixer->lock before the PM reference in the Audient
get and put, as the generic feature unit controls do. The lock then
covers a resume that an Audient get or put triggers. It does not cover
a runtime resume triggered without the lock, such as by a PCM open: a
put can then run during the restore, and the old value can replace the
new one on the device and in the cache. The generic controls have the
same race, so it needs a fix for all of them.

The callback sends nothing after a disconnect: another interface of the
device can still be bound and resume.

On the EVO4 only the mixer is cached. On the iD14 MkI the callbacks
write up to 13 write-only channels and each cached mixer crosspoint,
up to 56.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 69 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 65 insertions(+), 4 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index de076f3833b17..4cfa67f10a40d 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -818,11 +818,15 @@ static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	/*
+	 * Serializes the transfers and the cache between gets and puts.
+	 * Taken before the PM reference, as in the generic feature unit
+	 * controls, so that it also covers a resume that this call triggers.
+	 */
+	guard(mutex)(&mixer->lock);
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < nchan; i++) {
 		u32 buf = 0;
@@ -914,11 +918,15 @@ static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
 		}
 	}
 
+	/*
+	 * Serializes the transfers and the cache between gets and puts.
+	 * Taken before the PM reference, as in the generic feature unit
+	 * controls, so that it also covers a resume that this call triggers.
+	 */
+	guard(mutex)(&mixer->lock);
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		u32 val;
@@ -994,6 +1002,58 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 }
 
 
+/*
+ * After a reset-resume the device may have lost its state. Send each
+ * cached value of the control again, as restore_mixer_value() does for the
+ * generic controls. Runs on every resume, runtime resume included.
+ *
+ * A failed write ends the restore of this control only and does not fail
+ * the resume. Drop the cached value of each readable channel not written, so
+ * that the next get reads the device. Keep the cached value of a write-only
+ * channel: a put is always sent, and the next resume can try it again.
+ *
+ * This cannot take mixer->lock: a get or put holds it while it resumes the
+ * device. As in the generic driver, a put can therefore run at the same time
+ * if a caller without the lock, such as a PCM open, triggers the resume. The
+ * old value can then replace the new one on the device and in the cache.
+ */
+static int snd_audient_resume(struct usb_mixer_elem_list *list)
+{
+	struct usb_mixer_elem_info *const elem = mixer_elem_list_to_info(list);
+	struct snd_kcontrol *const kctl = list->kctl;
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+	bool failed = false;
+	unsigned int i;
+
+	if (!(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE))
+		return 0;
+
+	/* no transfers after a partial disconnect */
+	if (list->mixer->disconnected)
+		return 0;
+
+	for (i = 0; i < hwchan; i++) {
+		const unsigned int cidx = base + i;
+
+		if (cidx >= MAX_CHANNELS || !test_bit(cidx, elem->cached))
+			continue;
+
+		if (!failed &&
+		    snd_audient_raw_set_one(elem, ctype, cidx,
+					    elem->cache_val[cidx], true) < 0)
+			failed = true;
+
+		if (failed &&
+		    !(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN))
+			clear_bit(cidx, elem->cached);
+	}
+
+	return 0;
+}
+
 static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 			    const struct snd_audient_ctrl *ctrl)
 {
@@ -1027,6 +1087,7 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 	elem->head.mixer = mixer;
 	elem->channels = ctrl->channels;
 	elem->head.id = ctype->unit;
+	elem->head.resume = snd_audient_resume;
 	elem->control = ctype->sel;
 	elem->get_cur_broken = (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
 			&& (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
