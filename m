Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429953;
	b=L9V/8WqY0VprXwYWwV3hs3HHJDmshGDSDjh39xHORzRyyAZQXPMs56//arm4S67TGLlB
	 Y0TabT7JblPMu5zYSonlghlscsTiolfJiF7GX9fxl5GFR3RxJSB4skH3NCWiysGOadOh4
	 Q1w09kgMQmRgbOq3JaBATYpYamPupHI5PXEYdHmjgnAbMwLJWiL15o1vHn0bbH4CgYbFE
	 El3QCcCO3aAKkoYCIhvYzXVXUCD0NCveCvbtuYBBdqWg+bwy2dWecL9LFr0XE1jjRfZ5U
	 k9gmW0h8pdy8XLhl6gWZlyajrvmak5SuA39j0UntBRO0M+O5zfcBOWnv0CMyE4LH25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
	b=OhlZLsVQXrgbAkadxK5cs7wpwnV4mKwjzPZ4PrisrgQeHsEkrPTIoEoNBqARQlw66XIE
	 UI+qPBzuN2Po55HldCm7r6gNUbA99kL0eiRVwft38gtVisNnkGQE7PrJspI8xcG6UoR0z
	 Cu5B5tYZrbZ+Ef2g7lywyYcHWuJxD36qgbgeyPGqQMBGNsvWP5fgpVawRhIA5jn+bsVcW
	 /b1VSV6cmdlXhz/+cBeE9Ke3+A00ijKIsqt9zmGDDNiJWJGxCobVZ85cJ1G26srPy7pAM
	 lnMyIDDdguzXfvNRQcoRynnwziEc7tk+cg27fDyWXq+IFJ9ypL4uwdj5y5KY/rsPDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWIG+BoV;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98169606A68C
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98169606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWIG+BoV
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86611ce2fabso1030450a34.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429951; x=1798034751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
        b=DWIG+BoV0DSz9+mUVmcvlwgG8oZBDwwCU+z9XWw21Kc8vHzAOgHdVbnUTqgZf5bNb5
         aoZZF9Nv/UnT1icKNaFeSqsfK1c1vyKfBw46ynjyPHiB7C9T11yPPHNa9CSDw3IU7heR
         ks97evSFJwiuJHTiC9MdoKjkYFtVSlSpXwWj7lLtTwQ9WrdW6kGxLUvF3vnC2fsNODBJ
         KanYnvhGSvvnhKqvY67m7Vp/hFcyRQ7VzOLF/Ja7UkYQ5x9GfJ0wrKYmuwRfsroT8xNR
         akTGIgMBwgOOf7negwAmwRSHfMBSHzkuXk82krZKUbxWr1YK0G6amdo/wKa1h/W52X50
         NJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429951; x=1798034751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
        b=S9PjS6eYbZQt4H9wES64XGz4cl5NJBoPSxlRk0D0IXGWxNDlCYUqCaEX+MKzC6K6FF
         ToZDGxhXWkjsqLUfOK5QJm6jA9iKyEOkVu1On2PEm2gClz7JFlKI/yQxebBVM5r8nbF7
         lXe7SSwvPXqNHK3EifXK8VZ9HABnqx3VYxHv06ofvOaeyh36PLmAyuTUdcZ3U6CQogJ3
         Kufv/whmrtDsJ1hdG6uBv3EQ63h0uZ2vqYabUPu03gmUuKX2dMxCXVZlZOzH53Zb+AHa
         HToUCQnOc382TewDsYucF+AihblwpDX4RN9E3MVW5vpShvD8KMszCEh6rAExNh2ww2DP
         rrng==
X-Forwarded-Encrypted: i=1; AL+hErELTPDGBnRDnVq7N6k3Fv7yfVtFG2Kg5KVew4TkSic0SGQxHMgC5SePvONBHYbgnfQj+3SqiCOOb9FT7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMV1lXqwHPf8+96Idpa97E4/4gh4Cf1MkwuOabJ3dlucqK8LdI
	ctv2xN8UXg4SD1bWvrDEaZYXLP6uEq2S0zmCGZDXB3+ZwIeFExT9ZZIgSg2jdUYqEt8=
X-Gm-Gg: AZFdTZf9M96ESXycICVjpE/Pje6QV4EBPl2+Sl445Cx2EMWjRI1rCSPY46j/yX9yNTx
	3SP/5KgishHXtbv1Qk2Du7td8zk7uwfItNXhxC9zi/QLgiTzo1cG+A7kwdYrKaRMKgVI8CsrYkM
	VflQAOjYZoWbUAD2OlnwbZniCOWka48xQ0oAq4inwiFeM8mpE5W4+EDszfcdMUH/IlM7b3Ps3j7
	8ClIqb96LTXkEgF2LcPoRa3C1GlR5N4n/gFWzpGpHufBOc/B08G0wsBKLVhNa6ZlzOxO/OR61Wq
	xkiXfwYzi4yz1KNTKOUc3AK4WeijdE5UCiXJG7QOs6s5ccG7mjPc/sfza7LciV5cgOFolSMFF38
	1iGrVm1GxERbbbKIFqwI1CUuaeTlQjH29iuW46SP2OwnI7NZK5AvJgt1QgkD0LXdBKIEyujEw/Q
	CnHo4B1TRlnUjDlJfqAVhIGT5++mwD9zLvikvwWLxITiO7rXE8LppjmIOzDTzNZl03BTvS3eNu/
	EHCw/4H8s04IPPttl/vhzzoKcF5+9W2zaLS6cpml/nsxgRzGqED1Q8phEJBWS3OTon4/JIFERdH
	8Xs32a69vbyC/TrVW/C9+xztJR7yOnM7sFRNl8HZCKbRbJ9CECHF+CnvQ2oPLfCVD3U=
X-Received: by 2002:a05:6830:91d:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-8661cf8aeecmr1838803a34.28.1797429951518;
        Wed, 16 Dec 2026 06:05:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:50 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Wed, 16 Dec 2026 08:05:09 -0600
Message-ID: <20261216140510.908450-23-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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
-- 
2.47.3

