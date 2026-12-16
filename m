Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429933;
	b=feXnNUBGP1Ds5WUgTxqrMJzT+n/9XtyTYIqypS+rMV9VlMRT27sgZeVyXg3o8wUI/lla
	 D2CtEgMevTCHHHIJA61UmPvToKLColEZdIhgaGYUVVfRI3o/9s1OfGos8Zr4LmqZWvXHD
	 kv/xQhmQWvD+h54IGiVpaJcnAGxj59hrtCT7Wlf84Uhi++oVzPoxBDw7g28aiZdVGkqT2
	 VJBioY5qYTesvoLf3QHxs+Ji9Nx84fvW63oadJ5EmIQShwJsA8bE8Xa4/pM0io2J02pKr
	 TPOWT0dy3OCndRG0yXomLdYFbWdvw2cAx5w/K1brrc9LTHf8sV4qJJk4Osc8yTsWiMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
	b=C+n0ZlbuxTmVrDbhxNeefjZ9+WliPq3w29LiT/+ubCjpReIZcgBHM9UkodeVADJEB7ed
	 EiLuVzCA0UxOF6VgIy/jJf7T3rI98gaykVSCu/pigrlZES22piGL/0W/gatES5VNKVNjO
	 kPnjE+1KLYNBOHJYIu/zwItS3ASDgXJw24Bb2SY4GbZwFef3ibg6Ds4FlyEXObbERJX6n
	 j21kCmgTQ/YBTuysxv7Ir4Qlrb81UxTSYGBGjIwajRFOeocvPOfxuLUdwU5G4MPP3FGXg
	 O5yOWyPT5P/fw5yRQQ2JFks+0YGDXr+Awb0mZi2ArH4/uQ8KmL+SNl6KBQ0pKFSaDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9X68JBk;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013DF606A33E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013DF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9X68JBk
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4f5baa543baso1262119fac.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429932; x=1798034732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=m9X68JBki3bSgueOnlZjV+kSmZF1g9RNjzbyYyuWi6xCozdlpKcqi4daqrjzCyrjSp
         /5b6kWm2P6XLZkCwz2MDsvn/OkrJ/TtiS1qOo5tkrls4bfRkwAGrZiVZrUm7uqESHQ/I
         KyFAbIG4yxykbYYIMQPSVpkFYg5KLrE8QpD4kJWjITTQMXmLCs6QwX8dpgkdDtyPV7Lj
         Z02EE9aR5uNZ+TkNH30t6sHVZk4ihGKUfAZrnyciVwehCYIXzd/5WnYrvpw/yw4o11Zh
         /VaaIzRKsnpHetRk9mDOr2ce7T4lqM6HxSWpiNKTO9P3ua+jBXCwLmUgxWd+jKwJ+P1p
         F3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429932; x=1798034732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFQesax+lY2tpxjuq2Bxe+ZlxbB/mkpMBegRA1o7js=;
        b=vWyWPFzhD+bOEhAfb7rewlCw7nDHPD1plgWCevOYVS9iYsJj0fq84LhPjS/XRJiJ9U
         ywNNVBi/q7etUjSAl6oD9b6jURL4b8V/lCBqM+WXHyp9e95yKFKU28JHbj4xJ2onHJxv
         reC1xxj1/e3ZrKSO0/hwg5Zlepx3bZmjkESND7ZVRHHu8DC0bFrHb9zCjqXT//93n/BQ
         cECQdF2DK04tnS8WIGYVrul99eytNziIWy0cO89S1Fzml2Wu2aEooaLlnJ0SJDHZrfa9
         2bY05F909Z21xQCR/LIbjCqGfXNrM7zgufNKvdzty6pG3IMdXzou6PSvKDDRwcQkkjKc
         h14w==
X-Forwarded-Encrypted: i=1; AL+hErFfm+maWrKa2wR9227Jt+nH349jjN0EaDzV7AN/XQS9BXpocJNItha3PegMUOMrpWXiwLjen/wnzYWDpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJ0eiW/Ypgg2qlctYb1+LvnOk6iJW0xW4b3/yyvpe3+mUDFSz
	ATtO0Rh9j6qYQXTAbJRxWZb/2+w4Pjo8SCawZLVYINPEk00Uq1p8MWX/
X-Gm-Gg: AZFdTZdvmXkl/1BYdaslSLAHn7+qXmw9b+DJhALksSYmt/rzDNezLQlajV5egqzSDwf
	mvTYtYOMIwQJk37rdwBAZI+Jfoc7t70hTHpQBdHiTvUtIzc8l6HGkm8APJUAKqSc+FMdZV97FKB
	0Iz8JGt28Fulxb91gQ+z1m6Zp66bdmiYXjF1ai9xAbkW+71pfvgvdpvsfg7n4hUAJ+OeNTlJgd4
	QOsIQ5jQzI46u6aJ976syyx5xVr1Jqw8FYLFexEA0ey1orXx5fHREla3oM4VAD7cpfkg67GKzu2
	/535xM6GdsXrDeBLHHeJbXzSLB+bp5xSJlBnC+yLcubYqXR2T2ff8pyAhLRm/KyHKd+Cou7inwB
	sBFJs+zsewb+eRELgqvh13kcZREBPMDZRWZMMATvAxsQ5KOYskNqjzapJkO3vnKFWS64skobpLe
	hFdzS/dFW8LiI46Gp6SzNnCY7ZmAT+xpkUxJIYCRfCGweoVIaPkLymgk+9wR2ABSH2n2sAnBGe3
	8zIR4VQC+d9S3cr4EoHh+B8FgLYd61sSs6v9ySsvHO5+Ry8/QZuRKfeQUDZ9OlJk3p87OniXF9p
	p4IU4sSPtL6iOzuS1C1g5D83TjlGlhlchdJa3CSaQYM/8QDBwIbVRj+Z9ll8IP+mikcFjrQvEee
	SntUaAJxiTFYp
X-Received: by 2002:a05:6820:61d:b0:71a:fcbf:248a with SMTP id 006d021491bc7-71f68152a6cmr2259321eaf.32.1797429931820;
        Wed, 16 Dec 2026 06:05:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:30 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 04/22] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Wed, 16 Dec 2026 08:04:51 -0600
Message-ID: <20261216140510.908450-5-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

