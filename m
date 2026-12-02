Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196750;
	b=MSQKXYMlH8/NFii9APapLjPsYmq6XkODfzfgSAHxq33yQOFwQiObcmMVC+wqmbmVtPbB
	 E7mYqAWOlkdPe54IXNt9PV3QYCAERcoMpWQu5rztDe9UO6k1dEDiJy/eQR8qBA/3OUkJP
	 3kspKB0u+fodQAjBoEnNJTDcvX753BYiKWTi7eIuL3AaBahdpmpplXuegQl/6mzJrd+F2
	 dEm3W+rbN6hO86al93Cf8dI45zx0RT8ulPRD1xAhvDVtZqP3D1BgiK5XluvLDsr78zmnl
	 7drNEMDtWZ26iW9syIaZZ6MD8xbxQtYcV6bcORdk4TRIK+uMbh/5o6MweHPl/cXiNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
	b=3XsmTaiIdbh9RjMT4T5zU4wLnDk7yaK9TkI3YdIahOIZxhew9t/rCMlnu8LgrZs5geoT
	 0CUu4HtbCJJS1vcxS5OpOCRinyP37fzYE1ry9s5c317Y2C7KsuSu5u+oomreWJxG13H3j
	 jIZ7Dec9eCGuGXhuJpkV0VIqn4cRmloxDyXpfYJkLh3FfH5q+SrEsZ0qfcI9kSf3v1pBy
	 rKCHRrAsmZl0bh9GNggPvZNvmXjE+gcC85GnzcQSqzyfF/cDRi1DO0vErmy4HMNeSLBiH
	 VUi66JHHN4+LVmQXglyZ68BGHvkTLxgwGrDWy+LD72UKWelB8hgSKc7ZtV2NStPHJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDFC606A332
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDFC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIoCfgzp
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso4900122b3a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196749; x=1796801549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=hIoCfgzp9rbN3VsEKs0wpEaIxa/eHWIzjZRieMZI3TCjQlkchjI9ZtShALQh4bjdV9
         wdTk/fQBvZp5rsHbYOYdguM2JFuyunTnw1u0u8oCnyJbE3DAu3KQZUtu+3D6ArkA6VTS
         bRRUSn5iSxXKsen887KbDD0ihWJUvenlRxmTzhzoK4XvkjivTSQpTpp33ngAnKadVTzP
         7kDPz2SxEgCwMi5stVcYpmQE404xHJKcTvUqz69CMpQz2CL/xr4aUL6iaz60pQTdpSHY
         m3gY6DbvDBglfX2cZXQvb3MeKisWO6x9/9qWmh8NxySPkc94auXXycoBYrp5oyUWzR+s
         lmjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196749; x=1796801549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Do7nIoqFcQgUl6NEdsrwogS+slDX8BnDrO5vF24Pg6U=;
        b=fE3Za04wTV05EkbZXIwzBGXWHAt70YcLMNwVT7oYQ/747GXQSLKSw0mufERsxNShMW
         UMgIiQ0B3idY9DRL2m6dET7Twszidzk1k8w7wm0o9wH8wx338bCjlO2FhpSRKOKHihmH
         KijUovAeUYjpNr0GzyXuP6jx4e36iGb/qbk1vaX7ZK4KGWInLWfroX7Y0Fxac4YQGZVp
         01/HrRH43lc1TnWBKrcjHoz2SVuywEKrZX3oMBld5KCEbtFIqNqX4xQ2xPB5EopQkk9k
         /csxzUpDEIkeYn1tAE0AXATLiYUxE3tDSN9P4UI3SakPIu/sfkZzSABspbviVtjPj4Lf
         IbGg==
X-Forwarded-Encrypted: i=1; AL+hErFwxoZ3Qla9/owxVtwDZ0cQfEXMe9sXg1F6nAth0uJUJFU15A5FT0ifmvBJ95BHVdfXKX1PttCgChR9SQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mrd26WugYPpbFfQpqOa42hADEnMYCsirF1D/loTAeYIzxWXZQ
	PeJn5lcoPf1aJ/RCrHwSBszA66j4THkpGge+4yGDYpLZNxezbsX5lNU6
X-Gm-Gg: AZFdTZcER+tkTEs9kIgUOGkFF5A3mSZ6dS/cCF0w6BHhtH2cmBjNz1ZbDF7eN1OYASN
	uGlgDerX3CchPoGj/czpZElsFiGzksfVPNNetN1ju+erSeFa3a8qgIgGHAvPFUtTOdtfzpYqHSI
	nOLEyZRlMaNLlEKiKSVR8P/SOzIKEpoo8U4QtJgVbdOPLIqrQyC2X2hsbSpxl9mtD7q5uyFXEwS
	DX68ZsyYY+gjg3w4tSccqaotJ9LV8hA0IE+k6UIOjkImH0bQdC8bOYWjvh1hNU8hJKMb+8lNtOq
	0ihmzV+302TKJAklwl34gg9Y1sNHtoDDT2s0DpTHv6p2KMWkKgRqRuQaczomKZOPl8Nkaj3+IIZ
	z/VJLeyuONZ53P39YWosxJbXK0kXzB56OruYVspjDh/7cFNbXxS16zEErXMmkLrNaob9CS+Qixt
	YbPiRYSw6lEUEvzlfCx+Fk2MixN7YHvN3IF6Ak/iHITPibkTlRoQ6dMPEfXCjmApuPLdKaySfJD
	0cffL1ZOpsCLwj9m/vois44ATN2HxqZxyj7MVTruWcOXdqIV6JHPFXylwXZq01GxSyOTbrsecIL
	Tt63WEaRFO7mWuj/Yd+sL7vjfF7pFhZWgCyfTdap/w4zMwJv9fwGTlUdpzoz3rJzXsU35rgzceM
	Jm+LAgLq6ILqwG8gcpx4fmhd/2GinzurSyZZZOBjD
X-Received: by 2002:a05:6a00:2888:b0:89e:89f5:18eb with SMTP id d2e1a72fcca58-8c87baca1a4mr38317118b3a.15.1796196748954;
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:28 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 1/4] ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
Date: Wed,  2 Dec 2026 16:32:12 +0900
Message-ID: <20261202073215.2588603-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

The cvt_ump_midi2_to_midi1() sends a MIDI 2.0 program change with a
valid bank as two bank select CCs and a program change, all built in the
same packet. The CC data byte is the reserved byte of a MIDI 1.0 program
change, so the program change keeps the bank LSB there:

  MIDI 2.0: 0x40c00001 0x05000102 (program 5, bank 1/2)
  MIDI 1.0: 0x20b00001, 0x20b02002, 0x20c00502

A UMP MIDI 1.0 client then gets a program change with a non-zero
reserved byte. Clear it before the program change is sent.

Fixes: 8a42886cae30 ("ALSA: seq: Fix missing bank setup between MIDI1/MIDI2 UMP conversion")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 sound/core/seq/seq_ump_convert.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/core/seq/seq_ump_convert.c b/sound/core/seq/seq_ump_convert.c
index e76fdb54df175..602afb5a0f285 100644
--- a/sound/core/seq/seq_ump_convert.c
+++ b/sound/core/seq/seq_ump_convert.c
@@ -520,6 +520,7 @@ static int cvt_ump_midi2_to_midi1(struct snd_seq_client *dest,
 			if (err < 0)
 				return err;
 			midi1->note.status = midi2->note.status;
+			midi1->cc.data = 0;
 		}
 		midi1->pg.program = midi2->pg.program;
 		break;
-- 
2.43.0

