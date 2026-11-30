Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057105;
	b=pM2OOtSTaYQzEP+k3K4SZlycEgcvjcLg5JGRWeqtn0ptolgHXBEMQqk/V9Gf5Ojd2YA2
	 yolaT60bNN775IQnjtaeNePdlhMJdr6Lc8EUkn6VvVrmwVH56BPLFabCyj4zZIIgVniyN
	 zUWSeWDqMhFaw1LGvO/cmjUic7jZ/ibNBJabcJJpL6OaA/jp/iNjDljdmmcMZT9HxMwmj
	 bCSfw8QQZtH11x5BlJcNuqXuP9M3IEid9xSlpJeegBjGe/m3rW+R+lUCUXwHytAO6L1DH
	 l8QacItwLruBK5xxFrmkUHOrknRSOw/N4roK6F+LmOOLqTIo2waBm3zrDSSiZJBQq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
	b=ziOEfAy6vklpILzyftbNaryAHcefPYhdr3nJ7ro3uMRyZXNi+ST8WkhNZoUbipZsml1P
	 j4MOLOaV5QatMdQCfIs/7qVVkNVa1B4WLCa5cR+h8zEmF1nbvFvL4R2GahfqXJBsrcpz1
	 iS1T+LmwArYlI8bHLrpRyCXkaAsakh8HiDxPrxw6nURFLKi9j+dI2941YKxDFjV3fUBTA
	 v38S5eJANL0a8DqZW0kjIb9Yx3pHJ7SBUL5wR0PZmyxuh3goXgYzJRemqceDq5ocLRbtj
	 Oygabj51CBZYCFNlL9v4hDwJSOhaItEh2dfoF4vGMgg61aDpHK91oL+i5q3LQ4OkiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs+8Blzm;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDD7606A329
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs+8Blzm
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4cde045b023so2124899fac.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057104; x=1796661904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
        b=xs+8Blzm5WsMWJPl9miJoN7EC8HG5MRAh/cNWksk1aR0qeeG3gB81TlNya76lLvlaX
         w56mdMxyzRlG3+w2MGPRIJhGcmisB1ljkyr06NP9WN/IhU/Q9DDUqQlkYRmXqRXq/2Xn
         Jl1xtwFcaRjt+UGVOBP8sce0UA/v++PmpWoPzadtTJgGafFyJrqEpRDDj3mXjMi3P2cO
         po9ZaZnsRNQ99kf1FSFoyJB2QhqdOBMku9p7XXcmFe+DwKMXfOP/bMbDR3UXDWXmj2bK
         s2UHOTpOd4m9a5PV5y+Tpmd5I4669ATw7vVH65o507HDhPosQ+AhJtbl8kGrfoP/5Ocr
         Pniw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057104; x=1796661904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
        b=wFyoTSEcm4YIaIGsQ5lr6LL5q8ACalP5FtQ9H48tAZkPgC7JGzmTF/fM4fW9PtQTjJ
         qg6gDcxf+jAYQCMY163R5fnC8ROymu7692EusfNnsj1msouqviLYvwBCiDdzJRihkGkZ
         RKmbg6yv2HWp3o12+uR2gZ4k12V8n3UDvcFLNl6Xr0Hytpv4OdHoOnwsTVtzmrQtmEhX
         pQTSzxvuhOxW+wDe8AwEHLJVs49OfOHduuzZiN0AZtwd0mW84Pp8Q26k/sn9xDQ1xBoM
         KcleZkXyIgCbT+N7LyVN202W6LjMNENZ8Lx4mSQH9BCcEEW4L3q3AqS+ZNvVQkWzaGvM
         jLfw==
X-Forwarded-Encrypted: i=1; AL+hErFhLtzP6UMs61pkDt6sa0joma91HMCbuZt2nCO+pi2/NOZvDG0sAcdToDdAxb0ON05hmQK6xxWTMlZbOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fq21QOUERcYUqluzh06psSYr1zwuITG3PDZ/etdCP5Zicm2LI
	Qpt/tvtPYDJeZ+DbrVZrvvquX/5vlHL2IPCCXbdJz3lEHvSBBQ9HG6f+
X-Gm-Gg: AZFdTZf4Ze6wlBHEv9/Uw2iFPCgEijaH7ShgTWWHlzXAipgecyu1RIFk5uHQS9dVJG5
	x0gGdr4ve83DODN3raHAiXZwKzgq16uq+422RC0Tek3g+LKWpyNmKo3YGAFNUniZZBdY13DjC/A
	rKu19A11OKzh4ydtRum+pCburJFhnAc0aCPCfv0WN/DEIZ7805ObMz5T8KYRb6lyCG9qek267pE
	l/FYFxxj34JcyG8YYLgqofIwsFYc5/cCCN3xFIB5VQy7RCS0m/JZI06JkC8Zv794gRhKJHmlVmE
	s1RpZv4y8plyjpwOTug1TrgG52hISzS2JYAOb4UroDIUyPWk2Tw5QuCzOoWCeo6Lde/unW3Bm4l
	7AziZfm9gx/MBh/Ude/ZDn59FNxQ6rZrDYRr21lQfTiCM1kpbyPN10M4e8jkvBUQyzBZ5u/cpMn
	tuoipDqIwNE9PaGOmfYNz9y2+0aErijorJ498uju2K0fRn1kHmLDdfRLkWm5K0RcBoBzOlA2itY
	HV89fPaDf2rro93HrVkupit5RSjuzTXMath/oTg6xUoOaEwBDf9S1+14uL8saGq8QjpSMQc8E5F
	M2+uYCaBxQuFUxf2ZdU+Rd73qPO2TNjR88OLRoIXqPo+WZv3Jph1/1LG92PRSVbyZCU=
X-Received: by 2002:a05:6870:241f:b0:49d:c40c:4994 with SMTP id 586e51a60fabf-4bc8259cc93mr29979375fac.9.1796057103940;
        Mon, 30 Nov 2026 08:45:03 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:03 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 02/21] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Mon, 30 Nov 2026 10:44:09 -0600
Message-ID: <20261130164428.2930348-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

Bugfix: The optional inversion in snd_ctl_evo_boolean_get was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

