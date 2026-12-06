Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575587;
	b=R1oBLzG9pfXkoJ6OH1q2lmiwyLuLDzTxzhSVdbUxFDBkxocVSzxQYWaQTpncWql6OiHT
	 IIj4n/OqMZg84YH/dtsgaYqxsBqr+dd4lz1rPDASJYw0f7RGcNz37CwNI8vD/eToHEHs6
	 xwkk/y/q+XA5g6wI7VIeA7nYvh6TiJtP+HjecVIVHtrXj2hQnGHdWIJkRIU2BCbrBu8gD
	 MQ2EIX4Sp9lCANbBuBTHtj1w26xTLZ1z3sKkWKjJJhcx3OWQJEsIv7Rq5EhaWS7gmvjm3
	 FBFq9DTEONYlSeUtMvGEkltZ6+zyA8TtJeFm3efvKoHyki+TbsTiaGUMw7rBXz/As4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
	b=YDE58l9M79QSZy107Rr9n1FPRStlt7Z8ft0FWFWvbkeTKVBnB2VZqlXsoq6ApMEYnNJi
	 oATp8bhxxaqb70gXpjzeus2FveDRzTArQtQSEdTdG2341ol4kZSjjMVTj4X3qa+qUVAl8
	 6/lxrDI7r8Dtvn03LlwTVGxZWk4QJAiYXV0HyR6+LpCNhl7zKyxIe9snCltAtf89G/Ypu
	 sMA/S2jKg7p4UiBWEKcogEw8XbefN6axk7rLCXGG0N6UHrTYM+W8SZ5pZv+uLPlJNSzsF
	 8AlVOlsR/Fmcgmf0HjxAgMtiIBsI7KBHbiH+qfNjAi3kNp0u1CiNrMY673IH6rpyrMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2BUM2iE;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D67606A680
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D67606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2BUM2iE
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86408192288so881535a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575586; x=1797180386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
        b=F2BUM2iEg9Djlwy9XMfFVLbbwbBuo0VlKNr1zwD7PY1aqCsNKZGyLK4l7BkOhQXdD3
         krRqS+GzY+kjEoaN/CvuqbQn+gDBCe4w9h1TMPqnvmzMFSZsC3OgB570h8lDFNq+Jn3Y
         v7txznmFcbvN2fu+Dpg7gKHgiNDvscjcO6QjFchL8xUlsWS4Ek8kOnoFKby3dWO/djqW
         afWfKRk90hRCwKQ8h4JioJQu6Tb8rSAbCKaW98f3VwF1+4PfSYfAuGDtFbBSLJYCDG5q
         o0co3jloo7LpSfYlu13ZruKUo/yJYP61qBGoDE6ysDztGWSU+XKTDplK2gpJGiJJtWOG
         LTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575586; x=1797180386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QopENm8WotbPwn6Q3t9s4ymBrlvgHfwBqBApPVE5f9U=;
        b=q1hyHKICFsqz2KdiqaHBST+KRl7ado9SNKr6ZViHJyzNRKG+4GO/bbnrFuzdjWh3Q1
         PAIM6dFEKjAycVIx0ueVwzAGYcBumkkjoO8SA9ayEsyFsBs7lGdkHtTrdkQ516FiXesK
         sNrZaDheCm+LzoDJ6YEmO6j363YC8e/48znolG5CM11TsHfZdv1mHA09mJqvLtqRT3XC
         zzIbVq5+0ALTUt+B0/bn8dWHUgWuYdQzYVd0QSwyipjEMfR5S66WRvv+MYKCFGlVD60q
         wIVgfjMQjZ8z9RuAJDc/bnRkaOeSS1wgMVPy9WJkIFzqiv5vtH67kde0FzXaKI8hsB3C
         uP2w==
X-Forwarded-Encrypted: i=1; AL+hErECzoj+C8waR/EScq+oFoSraODme6TZ5Ofl6S8hwjax8dbK4JNQ3l3bWPTYmud8hkgldJ8lX3Psjagsag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/m74zet44unC/qV+yOzt5/vNtSs8PMfA6513tlYaub2rW43MKN
	hL+G9hMev454X5QBIptsra5fM8iUZFdMHLHgTOEU6Is9+dNwbIeX3BO+
X-Gm-Gg: AZFdTZfaGFgfyzlHvt7eqDJAGV4Sn8L1Wwgls9Z9B/jKUVp64bxicJenZzvTOSs3Byd
	I3sDmGL5vF1PRuXMWPL8MktzjFXViaL+Qs6JixP2rKHx9f2NmGdefgRfxg7p2GzRyxvpdJzi3nU
	0ramF94EGmXlK1C59L2trkjMjmDRycU+Fo+up4SoS7OpApAVwZ9HIx14V991kNxTD513PY2E1FA
	PVM/h8brgCyVqGHCM0zYjgrDs5AFr988BOxn0c2n+m9PZMA8scfoDJp7/OEViEW/4QXCJFvmjYX
	NPWTESlhGHQLkdMGi9gPdgKLvttsNq+vSqFPRjv2glIoUKHUS5OX8MMjdHi9wlqCtIpSTYuqS5I
	TTGPZHQ7hV2XKsbPczMm4+XjWTk6X5+cDU42sI5syuJWXzPuICa1FVNXN4sOriVr2IeqV7MRsP9
	iE6XgHL+KH9OaOUywt9ep05ol5D25mPTeiyO58l1CZKPXB8FnvHJ2wwAEi5VnoXOilWCHwSUsjL
	DeX23XjXPIO7q++YIrfmyQrdVGUjErho8vciNVo70jOK9LHmHHS0R1fRbbfuouXFVkgrINrSSMe
	wX2lO7MAwQPWV5NZ2W7sM/GSD9NA3192k+85s5f+T40Lkw5dHKXaYPSP2M9G7ErX964=
X-Received: by 2002:a05:6830:6ece:b0:863:f306:b130 with SMTP id 46e09a7af769-863f306caadmr6645586a34.15.1796575586031;
        Sun, 06 Dec 2026 08:46:26 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:24 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 02/21] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Sun,  6 Dec 2026 10:45:46 -0600
Message-ID: <20261206164605.3509988-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

