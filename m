Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796875168;
	b=a8POZZ87KyS7tJ4K4W8BxP0CnzvDOk3+ILnX8HZXza+mKMN0xLe/W0uT+b5o+KR/GRLp
	 g6cY86e019BcPYUC2BAXQxVVCcj8FBG8PWeOI7H5xdqfTPzXo28j5eeiCRB+DNWL8AVt7
	 0F8eS21FMS5IyvnIU7RS7lq26vP7ypYwbZBGw10irgD7zumoEC28C2p1mnuRKNI0vwqQ0
	 lYLu5aDUFLkJYdZqrUmpI8VVjHI4raq5rmbeYjQFN65tRsYxZQ1dZCtAjvYwdY8jWY75Y
	 s7JLtwV4QqQNhrl7vQjzGUJORrjW/KvtbdtYM/jZJWTCgIdp6npnMpVrhFqq2HbRudg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=wqs9pGy7dp9y63YbwitvRUOkRQ/FA20CZCgDwvR7BGk=;
	b=JfohpefLgnp9GuFtFB8LBanqJfRpG0sXfflIkczkrY7WHg/UL9DM9hhqexAKMcY9w/ws
	 up51FXXmbq79CjXhJeL5nAkbEt7zFzxGhRVIyNph8dZOJNUQCpcJj3YcAQcrqDjxIFnir
	 v8gxHFF02NMSDY7X3u1NzmRJtYOGhA0kM4cUbS1xPwWF9USLt9EL2RUtyOSYCY6yuIA8n
	 sGkEt7xLisNputee+XHZjxT5H7d+lcVIXGIcKbubKFOB7bV8z+0gVqC0ePRa3Hu+v50bg
	 caV4fcz0ztBfzFrWUVMuVO7JmPUixKWnixEyd4qMbEFAbUCMrfWmb0GEMIhVwwD44SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gZ/C2Gmg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB9F606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ/C2Gmg
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4b5138f0991so271400fac.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 19:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796875167; cv=none;
        d=google.com; s=arc-20260327;
        b=Z06n5/+9PRg/En6mVU0W3vAj/huFvEARgnOrH6xEbHKjXni0bniUxJEyr9yh75S6PB
         AyEgTZy83er/1xDJfcl1svJgu+yY2jQJ5xj1y9nLCJAXZnDwa0YBLoh/yx3uCsl4m58O
         Zg+6X+cEwQncDWgskIcZIZmM2swHLFdSLaM+7tMZKF3ASHkMoHUmGCV/KqbFaiYicF0I
         B9K6wycouve8AvesDd4z//ZJYK5OuFkGjjwuFjuTgIQm7w1Uh7Y2L9iOLNnFtsMfIctb
         TO0i0dmFs21kiInJWa39lv750Ap31c1NGAVVsocm+8FhjfqARvxEwwG+dywCPG1Nx5WW
         wqqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wqs9pGy7dp9y63YbwitvRUOkRQ/FA20CZCgDwvR7BGk=;
        fh=WQ52dp1WmZQmBtsjQhEFxMw/FcuT4t2mNMl1KE8vsgA=;
        b=pobOaVn5IYmO/+4sjJmL+v1EytNXGscHI+ClVS/ndumqN3RQ1UxUndhMQcivDnYG9C
         lHt8Od25weEaO/lNEsYqvKDDeQFwTfd9j2ZCLvkKWOsbcpMM87r5O+oOJfStwRMbALS6
         yWcR1fQqVsSszb+qkEpf4jRNh+PWvj1+y64r5ORRx0fbcWPS+pa0aOrfmxdIRJ9wCy2v
         DVBZkXffCU9TfkxaXRmqHmHE5ZJyJqrJxR1w9NQzx8NsnBm5FNbM5rfVOLEpOm0MGmuL
         kuQKKDuz8rc7KtXdCBy72lRJJvrguZgP8RO1U3BXW5SDam2/PDr9OfL54MIEAxvL8EUc
         sF4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875167; x=1797479967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqs9pGy7dp9y63YbwitvRUOkRQ/FA20CZCgDwvR7BGk=;
        b=gZ/C2GmgOkblZPfL53sy1txo/dMSb1X67Zuy1qOb6B3WLStMWj9JpCrwDRPkd+pANj
         TYC0QChaAmpx+YCYfPRERMoPgsBY+F1P4b+qihbJAgqAo3rCcMcvGvFyjxCwg+c4f/33
         kydcJWLbMQayonlo43yp6Ivv5K6MrN2l6gaWcSlp3V5oJR05P7Td+hW2lZkyOGpwSLmh
         cq0PS/Jpe273l1t8QyZS0b8Z8wrUqrslReSgfFTPPBOrFRCFyHNw7MnIq7gkm2GpN+BZ
         wFOe+UVKla714lTd9pD2c/wogd7i2SA9D6GYmepesV5+4C0769a/+n/GrLIJj6oCUxqk
         MB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875167; x=1797479967;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wqs9pGy7dp9y63YbwitvRUOkRQ/FA20CZCgDwvR7BGk=;
        b=ZCra1TziBxsz3mEP2lipZpiXG9TzBDAoQP1/QHeOqG3GBc6tu37dIGtL5Mns5xqF/H
         mWcSWl+Xho9R2Ceg2nAmpG8kU6ys3NLDSYm+JZrzJjy3lsfF6+eVNvVIzYNa1GbQuM3i
         luwEisr/3j5H4S/tmafgAQsObdUXj/Bg29+v2jLV1v4bqXgBvWng4YINfsAbUAHPngP/
         ZpJ92AmNSL/GrRFaWUkqj0NyPN6rBR0b3yADS9MLVmdUe3tABACNmv+vR5bEt+9ct7mq
         ThVzQEwMLGwktbuU3n9VSCltAYcHHONfjUNg8E1oH3WGnmBhIsVBg2LQpZG5bKvHsmbJ
         WydQ==
X-Gm-Message-State: APuU4Z/2t+6JZOGSvEYT0GAUl+E1j02dYJBfMmSZiG2rIcXFiVinejiI
	pTsZwihm8gmg8W3GDlgR4FUcdxXHufuTNu0aN0MpfiuZ9crRz0cfcQjiydWHkA58TvUDQySIRG5
	A8fPygXqGqwl98p6p1wXz5bw/SrezT6171w==
X-Gm-Gg: AZFdTZfajcfxrplHQLfScNbQYbNVmZr5SZ95xEqvvJv0OiiyGXdVkozGDt63ZpQNCK6
	LfobdYrqwMcTnzodBqEvxbdnMcn04Uj1CU80WJoYWKelEjtVVqnw/A5NzV+rgUJDaDWE8wd+h9R
	vYuLKkLmMLeTA42nsaTsXUjPcLhzTHThEwXZ6G6SmexsSvrQN2dH8Y2aK+Enil4n6KqXn0iQTT6
	NfmGHv6tOVB+TfX0trc/XC0ox9Tf9SSnBPWd5okMaK0zN8j9LAXaE2zx69aJIPh7kfRDdnroRj1
	hKaWpBhPF8yDeCKCbxDCj9F8kHX1lN2dREgoVABCBVK59IXagMYfGq3ebfNWkjz6ZdW2I94kaEc
	Frk8AlDW/20oL3taWQMquOlxBxfHyjGN3PQMbvJ3hISazrLONu1txlQUq763SWSyvnD8BHBJ3Kt
	cgvN06hcCJC1auDCSZ9pfw0mfAigHGUszGaJMQYwefNXECKsq30gQdB16xojeCrYe+dqSLp+o1m
	po9Cm3v3UE=
X-Received: by 2002:a05:6871:78d:b0:494:9395:751a with SMTP id
 586e51a60fabf-4f7ac85f4b2mr1044660fac.10.1796875166790; Wed, 09 Dec 2026
 19:59:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 19:59:26 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ezra Khuzadi <ezrakhuzadi@gmail.com>
Date: Wed, 9 Dec 2026 19:59:26 -0800
X-Gm-Features: Aa3M54qUdoUDSC_Y0Q-ELhVUKDH4Otr_I4PSO77Y2F9zVPOAqj8izrcIqKNKy8Y
Message-ID: <CAAi7oK6R38i1UTfLgfQcYVvJP0nxBPbqN24CxBMgghwHE9oNHw@mail.gmail.com>
Subject: [PATCH v3] ALSA: hda/realtek: Add quirk for HP Spectre x360 15-eb0xxx
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"

From: Ezra Khuzadi <ekhuzadi@uci.edu>

Add subsystem ID 0x86e5 for HP Spectre x360 15-eb0xxx so that
ALC285_FIXUP_HP_SPECTRE_X360_EB1 (GPIO amp-enable, mic-mute LED and
pinconfigs) is applied.

Tested on HP Spectre x360 15-eb0043dx (Realtek ALC285, SSID 103c:86e5).

Cc: stable@vger.kernel.org
Signed-off-by: Ezra Khuzadi <ekhuzadi@uci.edu>
---
Changes in v3:
- Regenerate the inline diff against Linux v7.4-rc6.
- Copy the sound maintainers.

v2: https://lore.kernel.org/r/CAAi7oK5ufiZdnojEoSXNL4JyMgz0LsbCbqxXFirrywzEqSoHoA@mail.gmail.com

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c
b/sound/hda/codecs/realtek/alc269.c
index d4646f0..2334f5f 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7797,6 +7797,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x86c7, "HP Envy AiO 32", ALC274_FIXUP_HP_ENVY_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x86c8, "HP Laptop 14s-dr1xxx",
ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x86e2, "HP Pavilion 15-cs3xxx",
ALC269_FIXUP_HP_MUTE_LED_MIC3),
+	SND_PCI_QUIRK(0x103c, 0x86e5, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x86e7, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x863e, "HP Spectre x360 15-df1xxx",
ALC285_FIXUP_HP_SPECTRE_X360_DF1),
 	SND_PCI_QUIRK(0x103c, 0x86e8, "HP Spectre x360 15-eb0xxx",
ALC285_FIXUP_HP_SPECTRE_X360_EB1),

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
