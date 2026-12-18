Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568426;
	b=S+RtOsceymil/MDOQU/2dQ58wJOmVvTnhYHMB8T9Irdv0va1FTB2Oub9hWXneQl8gR+N
	 rf5mX8T5xhXBKzqJZ61T8uiarCrUSgGvvCSmFWgozfSYZE8pplrz2I3Nwvntz0WTu11VI
	 7MD5z1qzBOO0hznRuk1cW17myeXyMerg9t7Lv50u2OpcFDNOhrej7kKNXss7KuSHR67RR
	 UtlCMXkJ40zPHA4ubZrqXa880vYOnxaUoNXfk3c9HENsHHRTgF6DYrrAKorYT7wVfYE66
	 aFIBZru/EzorlddNHkdp25SR3W9KdzI+KCToqygy4F0JTlvSiTKoOwASIj+6C4ga7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
	b=U/QeOmFcknDw59x6bA17w1W+M07EgyMN5AeH9elDPT4kZ7p2gIH1ijdtur7qtqoGDDGl
	 n4XYZIFmhK39BFrSVPMKAR3VLV+zfWSi2tf5WphN8cpdVzPzuePWGsEVlwujJ5KIbUYyy
	 Q9A8kIQhy6XyXVEF41S2TFLoBoa1KccHKGL3DPWBXXDFUp3f4/v6HQurnjftWzciSUyLl
	 nJLLqyRrTbqcLs6IiMWIT4mz2NFuxgNFydHXyov2X5zTXqxUq5dZ14j5RuQ6813IPGjlP
	 IFEQZKIARVxRh8ZqIGXR8LdKAUO0xDcM1DY9DYV/7JHqm9FWzdxRGJlbEG4h/2zC8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2E0606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 04:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so11736495e9.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 20:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568424; x=1798173224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=bnu4n7hvjISMHueF2JB0eKsyoI0V0vME7LRDDGmfp6d6f8eu1/OjZqvkLKb4YBfdIv
         xrzkPk9M9HZXlFr3jyI3jjiXTUKF6GVCVDluaqbgT6o/onKVkhJ5hM17949Po9i0Sotq
         07Go9fvgpm+nAtnyyPvRmmFQ3nUfprePnZO4nIiXu8Mv7Pdaxc4K/7ow8W3A5t2nkA+D
         XMclTAQUBO9tc0/vUHttqgYvqu92Hr4DyMk8V9HagXozmUz1xRqBX41U5TuzleDOtYoH
         QI43zotZ6Gs+tgad6Ahv/N9ZxEo3b4lk9/yn04IrAHKyyXgNThCfJVRPfn18mO+7JNvD
         psdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568424; x=1798173224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=Xjjw3tpWuqLdxiPHlyc0Dm6YFxgPK9PpQXZoxTyRInPPuCHnvb080ryFkXIbqrYnTO
         CmJkHxIyJchVIpa+IDHFYut/hHXBhtoHpu1y3dZm76+ndbkC4bZriUFDbEJeKUDhxkFg
         kSjo7aSH0siBrxV7HxSG8E23fF7WGI4cVFWbBI2yKcB5miekzVFOsZs1uZJuU+Se7CKz
         9x96xw2uPfVO4ipphzXgmPgqf1FzYmv3Y2stsaS3j99i20FyhKMFoLcDhXTNdtgHWmV0
         i1imuaRugKPR80eSp2LuJ7V9UqqMLiy3zsnacJRCv2rVdMxkasyK1ve+YWZqU06ZFowY
         0FZw==
X-Forwarded-Encrypted: i=1; AL+hErGe4bJpcwoRbnZAe9rho/CAK5Z7rJBD3ciDG32In3ohUazTYHN7ijdigDIt9aSk84vKX8igJKFe32bL6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsjvDiHjYi6vX6yYoRZxQReScEkv1wjO02ot+GXUMjAMNOdJTB
	peMe3HcSbl4CvLwjZTo1p3jKvsgMUJ+dT4Z9TTenGUG+zQdiy8xsUHzZ
X-Gm-Gg: AZFdTZdHsHXu95ByapiTIgas6hPBmlmZfY1t6kfQbk7v3vt+wzpcI1+9RKWhy/v6+Hn
	C2d8hzaDJ4eRRiciZcKCaak9DIEyVvSc2EAx1fXdAedxAVQBeqfSLyDka8pkfBYPI4svpgnN+2a
	22GeND4A8qnoa/2lOIa/hkvh1Mrh/+a3Yb+m1yAkWVStRD9fXvIzAeH+gUwgzDDikuIbBIJy3N5
	ptE+3njWaBB3a5Ku45M0F1Cb/acCyC2ITyGCcNYzNl7ZsrfZVGTTo80uO6u79ga7/nyzIM33hAv
	V+4Zbu+horWjTJFqSbBB2n6EKpFFXsI2cam6xKUM6ujN0rvCglFhkmmmecvOcdoydqEsolSosYC
	PpcZF/9SC496SUEtKRzjf8RUjrQdgb3znbgPm42AXCWG3DDLFGYlLT45HzrYghT8sJgg1YbdQu5
	QHEOXvMLXg2SETe6sR9PQO5O83xHkWxqda0n0ELUKSGQnz80knA9wUIbvf9NycnXgLpN2+b6Afa
	Rx8er9GQZVfxPj6M510LeUC7hsIe5XKwhGKFW6t6pr4q+BZr4icjfLipaNZOytd1p4wzQThu8MP
	GXyAM/HXjuccO2ioyzZ6dN2HS2TYFxLuU0mL7zYTP9QvV+B1zdbGDLMZ/s22kJPemVq28WtHsu3
	wFQ0mWWiTYDfroIzQqjJxRGgnKql/98qp/rNRGR8p3M2GeG1vSjTb4lYRfxzcwqRorXw1VrH5t+
	+McTXVMlADps3+p/F7BPtcxWp5ce9G712s0V5bW05lOM8UizJJwaAF+NYCE5jWN+0ROIq6kN+xc
	k09g7OqJpON6+fhSTFfUkzeyDfO8KU=
X-Received: by 2002:a05:600c:4e15:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bd9e0efb50mr63432875e9.5.1797568424512;
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm250701045e9.1.2026.12.17.20.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: emux: Fix dangling SoundFont zone on GUS load failure
Date: Fri, 18 Dec 2026 05:33:43 +0100
Message-ID: <20261218043343.53670-1-divittorioluis@gmail.com>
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

load_guspatch() links the new zone into sf->zones in sf_zone_new(), then
calls the sample_new callback.  If sample_new() fails, the error path calls
sf_sample_delete() and kfree(zone) without unlinking the zone, so sf->zones
retains a dangling pointer.  A later SNDRV_EMUX_IOCTL_RESET_SAMPLES or
soundfont clear traverses the list and frees the zone again.

Unlink the zone from sf->zones before freeing it on the error path.

The failure was reproduced with a QEMU kernel harness using an EMUX test
device whose sample_new callback returns -EIO; slub_debug reports an
object already free in snd_sf_clear() after RESET_SAMPLES.

This deterministic load-error path is distinct from commit 34e3e04b8a17
("ALSA: emux: Fix UAF of soundfont zones at note-on") and CVE-2026-99990
("ALSA: emux: Stop voices before freeing zones in all cases"); it still
reproduces on 7.3.9.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree EMUX test
  device; no physical EMUX hardware was available.
- Before the patch, SNDRV_EMUX_IOCTL_RESET_SAMPLES triggers slub_debug's
  "Object already free" in snd_sf_clear().  After the patch LOAD_PATCH
  returns -EIO, RESET_SAMPLES returns 0, and no warning is produced.
- Trimmed raw log excerpt (logs/soundfont-before-fix.log):
  [    0.645474] BUG kmalloc-part-06-192 (Tainted: G           OE      ): Object already free
  [    0.645476] Allocated in sf_zone_new+0x4b/0x110 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.645512] Freed in load_guspatch+0x7f1/0x870 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.678888]  snd_sf_clear+0x4f/0xc0 [snd_emux_synth]
 sound/synth/emux/soundfont.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/synth/emux/soundfont.c b/sound/synth/emux/soundfont.c
index 42d1f33..7ce4167 100644
--- a/sound/synth/emux/soundfont.c
+++ b/sound/synth/emux/soundfont.c
@@ -321,6 +321,19 @@ sf_zone_new(struct snd_sf_list *sflist, struct snd_soundfont *sf)
 	return zp;
 }
 
+static void
+sf_zone_delete(struct snd_soundfont *sf, struct snd_sf_zone *zp)
+{
+	struct snd_sf_zone **pp;
+
+	for (pp = &sf->zones; *pp; pp = &(*pp)->next) {
+		if (*pp == zp) {
+			*pp = zp->next;
+			break;
+		}
+	}
+	kfree(zp);
+}
 
 /*
  * increment sample counter
@@ -1028,7 +1041,7 @@ load_guspatch(struct snd_card *card,
 			 data, count);
 		if (rc < 0) {
 			sf_sample_delete(sflist, sf, smp);
-			kfree(zone);
+			sf_zone_delete(sf, zone);
 			return rc;
 		}
 		/* memory offset is updated after */
-- 
2.56.1

