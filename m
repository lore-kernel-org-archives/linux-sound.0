Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815855;
	b=muuBBo3nw0tRkyVb+BPreNSfr7j6Dc7m7Bg3aRRkoNahdbCYUNGzZ+6nECUcS2H8ygw+
	 QCVsKCaNXpWgI1fekTxw1x1SeuPH2gf1etafm/kkzpMbInAghZ8JpGOv0/9JdY1FxDM3d
	 kkTcwaxlHyNuF4262hH5qEm29E6ZUedGC3ruA8bAFbTuIFH+vqUOB967+Tb2CTqhyWLx7
	 3Os2zYeELwKgkSiplwm7GPGlgNR3vTMxnO9zAFAjH/iAFA4BAkdZ5kU3bxaczRphZ6Dwq
	 FKzJz1Q13o7QlDbbK+2zRGgG/AoaLrprkrcLFSrAqVunPAgDrgnB0TW50Ga9L4SSwpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oLHliOveHq17o8qY6mHImMskZ6UcJawu2nMMXtPGSbs=;
	b=p7Z61MAG6wONTRKFHGkcIJIboseVqRX5YK8uFe7sBpgQN6T0l+v5JXSYwexlQ1YcXT5r
	 sBi3lPHduutsIUsv6rVcPVXfYIbR1c8l0gYUTyWdELxqY4+oM1pjIWGl3kuSwD6LC7gZC
	 DOrXe3Ebuzkg3gaRdGhHv0Ei8NGO9a/thTOdBSXazHR/oK8el6WNmXiJNnKBU6xAOK+Jv
	 ooiTmp5QFRQ/k1xzp9c5g2fyfq7GY9gdhBjC3ix87jvhP6Xx8Ysnx3aAYJr2BX1d1F5Mg
	 BzP6QXkx4xOiS+MM8BPazx8EspUS3CB/hWajbPZxSKLrnR9kMWw8SXrmKZbc3C6W7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y32ht1ch;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8224B606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8224B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y32ht1ch
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92483006dbdso10142926d6.3
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815854; x=1798420654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLHliOveHq17o8qY6mHImMskZ6UcJawu2nMMXtPGSbs=;
        b=y32ht1ch2X3m2WfRdnnXBoR5Oyy8pKVIgbLWgL5fnA6LIN/gUxMCcPLgu+LqyS9Wgv
         IB9BxOWQDZE/cMl7RvpR3VcaykzhoBT5VjCqkd4C3vd7FS1Su7VZ95Cnlvvx2+G7HxkR
         uadj44hIbBcKALE1I8vBZ+J9yot+lTvIOeAW8UgX0F+J+eqULQaYlO+lr+jEEJx92bb2
         POG7LL5EYRAtM/yCPrgomqMH6wM9A0p3kipLjqBCCCkYqI76YN/GB08+qO4hKs4aXoWo
         abr2ENDqc/aXo9mdWdWTveTOkz5H2/B/y+nX3meWTeoxLnPMqcoJ7R/YUAVOQiQnab1N
         F83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815854; x=1798420654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLHliOveHq17o8qY6mHImMskZ6UcJawu2nMMXtPGSbs=;
        b=Zoee8kzw6ofpKfDxeHEYBIlsZO1SXWA0qOdxMMJ2mNLYq5UaJ6d/D1XpVspobnewPJ
         +5BujRxGjB3NotE9/BI7y3MUGDze96uab/0+zYTLOM4eqgXOyOB/4UVjMsL1+OyC8teV
         Lb3zeUGLwny4Rs+wB37ZsKs+w5qCEvmkneuyu2TeRa8Xs+pE86z/KbEVNn4Idw6vBp35
         0xbXpTuX+5EXOoH3WyiAf82exFi6AWl9wb+1dXnNY7HPydYagZF52/bO0QAt/RlOCBN0
         9zq7b5luK6BkI0q+q8L613OsPDR94Q4CXTWAo4QPtebWo5oX2vYj7nVXq38dKS8zd4LP
         45Rg==
X-Gm-Message-State: AB4q+uHxz49cKeowoCp5milug7kzlH9gWIbwT3HQUL8PTd401msXwmVd
	KONudzfxtrPOHGl2EAW/xSlNqYEeSXZ9lGBmNYfhBxeVAmwVPv/aK5fp
X-Gm-Gg: AZFdTZds15Ih26nmXC4pKSs1S0PN2gjG/BskP6e/E9iYfeDbDzv2FssHGXM97mhZs8v
	uhluVnz1/miLEslCh9X/aSIgupQyAnypEkjAkY/s+MThuU7xXpi2xa6GVzez0psbd/Ngl2EFdeq
	FxwekOjex7eTagTCxjie2oVqQ0cnyGsbbTu0u7oTBdJ8B8YU+lbHlw7F5Z1zHN3PnpsaZb8W77G
	xmrWVbOEmu1jxoRnhZ3b7KVzZ2ZnzqBYZwt6CSnals5fsGPIZjAPkup8m1Bo27eWo5OVq4Op2jz
	8/n75psFP1nlom+YaQFFgKTXH8NUWG8vdZWO+K0YpeMF2E7F5ZzvKU1OMR6CTWFoenJxdoPTLA6
	9/8jQpUtpgAowfEpSAWkR4m/ai4iuysvoO++v+EG1DDsXiTK7istGbG3agMaHk2GKD6CR4kqoPl
	7aPiNXH1Q5dHg7CgZX95h/3GiNxAiAyUmgUDBKUmDOfgow+oBM8QLJqsBUQNOXHqXygdU6Wxr99
	TeFqfvsz8y8wniYnSGxUUYT72KXi6NUZGdu3Yn6M96gX+3NLyQHufBAnbKnLsoxCpT7wSndDeJX
	FaLtIRCDtByA1d6vHeupY1WAOQ4NiOxSOHJK9EB2Bw0LkbnWl7w7ZnpDOgw2IUfUfAfjzkhT3CU
	y5QSCBsAsITA1gusam+FiF8i0Hp5U+Q==
X-Received: by 2002:a05:622a:5d1:b0:55f:92e1:1927 with SMTP id d75a77b69052e-5606c4c31ddmr92430841cf.77.1797815854394;
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 1/3] ALSA: hda: Move beep enabled and playing out of the bitfield
Date: Mon, 21 Dec 2026 01:17:15 +0000
Message-ID: <20261221011723.18120-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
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

struct hda_beep keeps enabled and playing in one bitfield word.
enabled is written by the beep switch put callback and playing by
beep_work without a common lock, so one read-modify-write can undo
the other. This leaves enabled set after the beep was turned off, or
loses playing, and unbalances the codec power reference.

Make them separate bool members.

Found by static analysis.

Fixes: e914b25e370a ("ALSA: hda - Fix power-saving during playing beep sound")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
This is separate from commit 2cd913d5fc78 ("ALSA: hda: beep: Cancel beep
work at disconnect when beep is disabled") in for-next.

Compile-tested only.

 sound/hda/common/hda_beep.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/hda/common/hda_beep.h b/sound/hda/common/hda_beep.h
index 923ea8624..5cb8d2ef2 100644
--- a/sound/hda/common/hda_beep.h
+++ b/sound/hda/common/hda_beep.h
@@ -21,10 +21,15 @@ struct hda_beep {
 	char phys[32];
 	int tone;
 	hda_nid_t nid;
+	/*
+	 * enabled is changed by the beep switch control and playing by
+	 * beep_work without a common lock; keep them out of the bitfield
+	 * so that their updates don't clobber each other.
+	 */
+	bool enabled;
+	bool playing;
 	unsigned int registered:1;
-	unsigned int enabled:1;
 	unsigned int linear_tone:1;	/* linear tone for IDT/STAC codec */
-	unsigned int playing:1;
 	unsigned int keep_power_at_enable:1;	/* set by driver */
 	struct work_struct beep_work; /* scheduled task for beep event */
 	void (*power_hook)(struct hda_beep *beep, bool on);
-- 
2.34.1

