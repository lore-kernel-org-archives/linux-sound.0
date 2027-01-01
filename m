Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821221;
	b=c4C5IHryuBzLZ0LN/5a+bywjAJK/Am+dRNhsJ6L9N24uxyO0O7s4lnr+1/WNbLpbTAJf
	 Vin4RK6+xw10voNceIc0plB7LoNmN78BV7Ck5C/vu8FB4hHlJ9yj2W/fZUqGskdNc7Xdx
	 e3monzHZaeIpYNYhrEn1F8hvV3LEZ44tzmlGPS9IClL0hXyMfMQVcJeCGkHWmDfC4BFFC
	 le+jzZkzOvn5kYUVWYOcb6T7i2totFhQnarAWVA8iL3mDWQohk9w2KyBQK2zYGpCmN9AP
	 lQil+vcANIzItdNDdtJ024LdO5i7aMYO1yvF02obCMVQL1itszzaE//XWQIHhbiDbog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
	b=XyjBmvm0iK6BMPsHnWjcken4n0R0j1jVJDqp65YG89Z7mXq9PMv9TAJcSbTaPIEEJsVL
	 fBHV/nPuMdhMfdD3Lgdglwaz30vEehK9PdnxT7qNb6yp+nWkSVJDdaGlmZGCO1QnJ/KtA
	 Zb74LheRlEvGCLvEcPvUoLzHXaf5y9QM+hwlu3yM1/mwRQboRq4qlOIIE10yDcxFuEjCF
	 r56J8pekgCxgkcHt8XnhDslbsDRA+gaK01jAPhRBgPUefnxO+Ys7Yk3eyvCqRPNHcG2JU
	 pFkR9JxzsZEfN98r2y+3wN+7HXZHK/oVrptaCuCkzIUunxtqjnmQRT06tPBN73rWmKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/iZjG02";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7FE606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 16:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/iZjG02
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3955415f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 08:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798821219; cv=none;
        d=google.com; s=arc-20260327;
        b=a6rouCA7UzkBSxFdEjRs4kllCcRPoXnZCjmbqhNlWG3q9xAWE+Bq+6b1TSCdkWr7hh
         p4Qix92Of2H3vY/x9FlQlntyO7DPJHOHo5+/oJhXn4pW5h/v2SNbI2eNc7wvC0oqBBky
         jul0dIfZwwtA2C+wVtDN/zyD9hkeB5CliOILb33hAWMlKdOZrgO2saa6nvqLz/pJ2lJ4
         p5QcadsiGHFDRRG1vBvOIs2G1PObDlad59+101yK1MqDrq6ci/0sDURxenoTZhEXhUk1
         RXgaEtt9hud6YqyQmRRMHPnK7uPd/FmEqv8ZfSbxCCbMQjeGrEUIR8c02B9uwZROHtfX
         r0zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        fh=hBeNBofVQQRSykd5duLjfM6KOh5e9KP+Fu1NUWOMAss=;
        b=Ih63jVOQiTnimyndV1ZP0XwBgNNgHe4MU560GBnDWBQlJxz9eShaJp/Hg1kF8VmuGu
         MHTmHR7ce0vvNoacfsEKrTCe7OtW9NZ+bn/3x/AJ2x060VOmpv6Maduw4AN8jw1hMrUc
         8dszPFa4uoTwIaDq1IQ48TtC4+MubzdtRx8rvTIZbL/ZVc2OZ8pjkDrZyeOgi0Vp56Dn
         59a9RbiB/xptImsttCsP3/KPRs+QsxFrU5iVVTJjyrkx4bpoB2XCkS00uJjHjBu7zDyU
         uijdr0Hd1X3Tt1DhHQ9A44qXIxdTcWbZ0k9OTVw0UDvj1cmEKcRDrSielkflgOmqRbZj
         50ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821219; x=1799426019; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        b=k/iZjG02oOugMPNw39ja2A3Z86mNcJsEfAAHbN+LoblCOIBDbQHZM50icwSPyIS9pX
         GUwoVTnk8nvL9proxtl+0v4lsxwuPCDxr+FNkubdAoiD2y0QJGIQQQKodLHb3laEwEyF
         Qg2vrk/q4RRhI50EQ3K1oEo6FV6iqfKd3Npukmf8hpSy/IiX5vfl8yEl/yokC0rZNao5
         jIXzGEtSA6kNKWK2uBW4vfpSm8+rEJdwRSJVghyWMm74y9I8hjV3mxPsQASS11H6HDCT
         qSe4C1+0wLYcStloYkAcWPW14/AkNifjhbVKVfKotDm7yede026Ge71gSECDuml4+v4K
         /V/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821219; x=1799426019;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NTUXSFlM6Ydeh17/7HmfHF7shNR3kbrA4hpEaM7ox6k=;
        b=XMDLZl0k2FftoX3LBqQKualoxJraxE+HRSyIrXuale9nfAiMRcQYwNH7M5rpu5DxPM
         pRiO+de7enXs1T3kVJj+InwK3unjDVG4kStfez8O8lK0mId1lffmBjRoQeW7qt/6eNMJ
         PHegr2cEc/wsOjACP5Mb/KHLs9W5eqose/arUGBIvUSawbp0vUiuTA1pOnUWqu/jJyDm
         zz+xh3YFTTtYbSd/L+4Kg+sXJGNGhJQmXyfdiN0Aby0tuHWlygaqM2HKoqzRpX5QdcwX
         8184YtMlk1uktRNyIYZnD1m/bTT4ic8RUcKuR9vxZbJJMx9ZhEJIzfWwG6JbG9COlQQX
         zlCQ==
X-Forwarded-Encrypted: i=1; AL+hErGId4ui2LgHiMj1JFu8Lref9a7fyBbt8xsL7oTwb8jogUkNQWj49cdSWJoAM7WC61eqkcoFwhKN+RIUGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGT12eMILQQGDoGFMjA0hxvAJ8yqaN2J+vlkcat435uysMPohoh
	9I1S84/3yVuW1LP/mlbdo3SF1y8K74M6YsffUqPx03Qu/lutxAhlvrPKgotAkQHVXG9E1VPWGKN
	4xPYBMFF+8iaMrqZOhDNp1YxaWTMPk1Q=
X-Gm-Gg: AZFdTZdQogGrvaD52DgfmNsk09dp8MdKOYQzy5zcF3ldQM/TIXZKh1ryByi+cnDKjFZ
	JKk0QoL9BMCkfAAwhOnnOr9EQdE6R9e6nEaeTreisfrVZ2d8vdwK+4ziQ6KRgiLYX+yXJjdr9HT
	HfEydJfroGYJQTwMxPZa3ClmqKj5Nhve4XuTa7oyXbqgHi06sC6ypBextHDbnaCd7WeRa8rI6rV
	+eE0FzvLcQU6wpz6elXew2EF2cs1j6GGexz6ZYEDBuNjfUghRjUSUU9nFa1OFrMx6s78UDIzo/L
	mpr7D4eaZPy8JXmusWCIcZLkuBl+Mz+6xyA2VTTgaZgTTRvWHJL/Sa21oMENfuon8blQ3WGELdN
	bHQOWnQw1VGHWdasp/U4G6o6DdObVNJcOteeCr9wQkV797l10JEWqVIcyYE9cr7fyC3pWxj7jgG
	9aNeQIPZzheGEdZw==
X-Received: by 2002:a05:6000:2002:b0:4f1:4fab:1c56 with SMTP id
 ffacd0b85a97d-4f14fab2089mr39529695f8f.21.1798821218846; Fri, 01 Jan 2027
 08:33:38 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Fatih Karatay <karatayy61@gmail.com>
Date: Fri, 1 Jan 2027 19:33:27 +0300
X-Gm-Features: Aa3M54p4XKLyOwYgoTlL02uLwQtdNODw30pOyl2SGitHCx6mA2bMt3UgXc0w7-w
Message-ID: <CAAuFm2K8ZCas5+Oy6N07bAHsiodh6pzbLdDJyogUxjCMX6i=Cg@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda/conexant: Fix speaker and headphone on
 Huawei MateBook 16s
To: christophm30@gmail.com
Cc: tiwai@suse.com, perex@perex.cz, xiedada@xiedada.net, qbarabanov@gmail.com, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[In reply to https://lore.kernel.org/linux-sound/20261217194131.6491-1-christophm30@gmail.com/
]

Hi Christoph,

I tested your v2 on my MateBook 16s (CREF-XX, BIOS 1.25, PCI SSID
19e5:3e5f, codec SSID 19e5:3281) and it works.

Setup: Fedora 45, kernel 7.3.11, SOF driver, PipeWire 1.6.12 with the
ALSA UCM profile (Auto-Mute Mode off).  I built the 7.3.11 conexant
driver as an out-of-tree module, with the MateBook 14 fixup
(b57f5571a3e8) and your patch applied.

These all played from the expected output only:

- boot without a headphone, and boot with one plugged in
- plugging and unplugging the headphone
- selecting the speaker while the headphone is plugged in, and going
  back to the headphone
- starting playback again after 30 seconds of silence, with and without
  the headphone
- suspend/resume (s2idle), with and without the headphone

The connection select of pin 0x16, GPIO1 and the EAPD of pin 0x17 in
/proc/asound matched your description in each of these cases.

I did not test snd_hda_intel or a 7.4 kernel.

Tested-by: Fatih Karatay <karatayy61@gmail.com>

I did the listening tests myself.  The test script and this mail were
written with the help of an AI assistant (Claude).

Thanks,
Fatih
