Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429944;
	b=JnbZCMPFckIh3OfkOAYXlq5y/ERZE903fSVFT/b7VhCgtDaos3lLWYjt9A8U4rOT24uF
	 HHP/mWQV42j0QhqZFiYOog935JXgzVLtDv0pyYLjsOsv8HRX/wJaMqTcjuf2MxZE19Oyq
	 R1+m0lpEuOe4kwrOf0r+y5ptylyg3x0C8Nk8p8MvBDljQ7F5beaCqrIg6BFDYDASPC2av
	 JKN8Mizct1MtYsGtHcGRCaMOWR6DXv2OuWzbdCHCsEjQ1AIC5OZHoDcMAC2MIzcBeaWSj
	 X4v3u2QjsEYtZ/mE4oi1cwuxGpkUtn8VUwMJ1cYCMzbB+AXUNJgdeT5DEMYpZ1pEAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
	b=UE6q7j2IZmdJeSGN7rbNGAo3BRfmUYHdU0pkYpcD99HNLCdzTCieTNOsj1qCurgS3T4b
	 sEk86GyzogbDnIDtFRvnwKhYR+BnEG05oP4OTLXhR+vV/xeXu49bnDQoKo4VUqtaUt3Je
	 nSTITsgR1wHsM8zA1Q6wZJJQ5d2UIzrE7sjNxKZO5mqsSvqVB7Vfsg0o5JcZF+LrpCF8p
	 UNBlHAfJH5iHboq9r9b7gqaLsUVgT+iRWmhXjVgrZIzyJ/NA2r2gPp+PLMxNNmGuebGYT
	 it+yQcR6ywyK/ZDp0tU+Iq4zMQ5tJ7g+kBR6dtvdaApTk9KI2wa5C4zc9KoRGQ5urIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fn1eDLGr;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C636606A33F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C636606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fn1eDLGr
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-85a5455bd3cso1177398a34.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429943; x=1798034743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=fn1eDLGrzIgxthWKTgwA179Dtm3RYrvRTrUki0EH7KSUItjepk8oT2/eiVgBjNjk6h
         TMLDzyXrDnF1wJ8SuX8BpQT16/K1AxXK0geJ5K7BYKqv1M9DEj3p/Qm6ytmFHaum0HLJ
         pN1DbNOHcOUkBlBmgrRmI/f70DYJzTWXhyZcKfLI40ed0JEfNnsMu3NFAeQE9ljH9Ce7
         kaSVVox0W2POQ8UfaUbRfjX7i/uNQLfvLK0iJVMGGGlpv8Rjqdy+J38hkQVvwchWedu2
         BiGpq+eDRTf+c5gL7C3ue6utxvYb4FQYgdndG5KT+rzqLDB+12DjzFZ8rg0zUsAsu4qr
         8QCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429943; x=1798034743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=HBzDoPPBILFVcmyqwIfA/bp4WRmkNAv9c/q+STs2XTTSmjTros2HdiAb6TnC1g4WKy
         hi3/zg+fPN6fCxDIpOg0H11UFB9Z7/S90ibGRFZOs0SK0D+IVADRjVbQwpNOWGDyc5vG
         qm90iRRYtC7nRg0pCxq10+LBr3EjCHPuBZwSiymU7pEYghXN1s6pGfHQwMPE+b3oDc4I
         pQtmHngDLJST0j1RuSOdo2FKrYWkCSNv8rrspTzw8I7+3/qKGq/MwmySYoIVwfC+JdXw
         ZSl2AYq2WiDDSDlPow9ctVMITRJlL+4s/1SV/g+lVHTqSj7fK2qwbCyZjCpmRucdVTdq
         jvYw==
X-Forwarded-Encrypted: i=1; AL+hErGVKgYviSIxR2tovMW4erSqfpQLDb1UL5gENIRozp9k9n+Gpj5aHO8Gh2jnGLQaAudSYpyZ8gCRAgn1iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFviHpuQvQ8VnNC9jab+xc7p5aGzkaaD96XkdW85F7BcXOWbI/3
	v0DKzJem0JrYJWg+ekjSwyhI7Ql3vgptIPik3xW11VNttS6AT/D1JwAT
X-Gm-Gg: AZFdTZdqbAm8hCIPULLOxhCbQuF0YStqZnVyQGCZYjCjuALu6uIL+qdzNB2kRp5S3wf
	kjuoP0N8v0qDms9omwiKvYNH40L3jQmhlwEEamzKJFcted8ZWRgo3NdritSLoh7IN+CsZdbDewF
	jX9Pi4903mKr0Th7c3rIX0SX9qwxTY9x1HFCHv0GKGHOONkApEPy+/Vgk6h0BNNhPad7zqXrvCX
	dfNq6u5IP8mk+lWUvAsjsYprE5nF3nSAWMyJ/G+b8P0IsqUtoLQ8N9otTMcklLZQPAOsEqptawO
	yD+U0oLEHN93UOY93soOSkFEt06xLMyJS+6c53PoxrJWQ1QN7WPGp3EcKIckgflVvhnxgAQfl/X
	g0Z6OsPwLs18165iHpMzitbXo5i1faKJhDrkitR+JHskC4Q7pA5fTVb+GYsnZCNSzU/RAauFRqB
	cnRHOJojiqySD1pVvIsYg35pu0LYy0JUOOyjAcLOlSeXyUhYlw8CJ7ZZOlupPNHl5ESm47+dCiU
	cpy54kvtVyjqTRxWP8WhX1Z9DSXD0MeI/1hDcBFtDvd7KGDaiKRZnj6crZRMtr6ki4TxyFiki7e
	4QMsv8MOqBVvGrhAsaBS8x/VwDHIdYjZ8j44bBJP9U1xPd+VlW1QOPsy96M8dCKToFl1zkjqmRK
	v3adVmJ9uEl9b
X-Received: by 2002:a05:6830:4c03:b0:866:1c15:a466 with SMTP id 46e09a7af769-8661cccb8e4mr1926590a34.22.1797429942739;
        Wed, 16 Dec 2026 06:05:42 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:42 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 13/22] ALSA: mixer_audient: Add readback-free parameter set
Date: Wed, 16 Dec 2026 08:05:00 -0600
Message-ID: <20261216140510.908450-14-mrwillporter@gmail.com>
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

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

