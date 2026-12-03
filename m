Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314488;
	b=zjG6gRv3yp4fwlPHF9DxbImlykWQJfIhbFLQJ9aiwubzSW7LP+3xNb2VFzhkWQdpdbIP
	 2jELfCBEXeQV2j2YjUleZQGM35cG7e123TSM0N/jiThIGoLHDoGXCqRDmsAXhd3Qa6N5b
	 5sHUU0troEH1N8fpnNTAgXDKo4NnpTfxuDxvMj53tP1a+YjFPdKfqMZkxgnQZl8fQZGMF
	 50hMg7BLVe4IywTargwGkkgNqLJ1VmJ+ykhTYswx8hTCGTr/oam6oCa3T1jdFJxMpjiG+
	 txxTDjxaPt2Vpy7CF6eWBeyllDSFk8AfIoo3AiFFC0eN+ydClP+3NI756rXYEIiqUAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Fod3VLzphLv3skdiY7r5cbhSqFa2EkFZeGWY98qnZfI=;
	b=QyMK2hfuDZ/523HZvs5Tr4T2peVK3WkMa3/37u8ZrFX7aR8oNc/kdycOEfpFUaus1184
	 5dKJ/G/E+dBVH+no0soJYDHIQyNrCU8+2k9RNE+Qzf36hoORcZ3sMGIfy2DrXPat2iGxa
	 4E0GkRXRoyb6Qmguz3HtcD1PfD1XYHRH/k687DithWQQG45HOjc22TokEgqmwwpe4iNJq
	 DZ4+ppLytxLi3Cy6bWfVBcgpLx4scTMRdH5mpdIb+VKvvnEJK7Rbjv4mYmGVoBJ+nahys
	 1909kai0GHoWIgcu0Q04d8sEjf3vw+87Ujx4wlUbD0pM/lBygwBBoO/+wvJjGCXMvhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=badSRXuj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D4F606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=badSRXuj
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso3258966b.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 08:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314487; cv=none;
        d=google.com; s=arc-20260327;
        b=K6PkJTwYWL1RHHFQGBYwnV2HiQvQ3N0lqNNL0v1lI1jpYEx5odkw48CgTsvkFOWxOl
         foHYTXrnrAUNXHf7YSoVQRJg52oDdWBsyQePhe42BO4TTtNlrYbKky1V5YzOnlLbfUQx
         wrm0aE9fyTCUfe3F4tJolUGKIRM+OaSEbmVOEbn/jLjACMliJt1iUiXRMa+J1Jsn7I15
         1jojg392n/Ta902mtgSzDr9G1iOo1yatJdxzA1K753ovpORO+5ayHbjtMGfJxq///4cV
         sU9fy3WBp0WgtA3L6+HiAj33lBuCWq4Ol1DFEXmVKZM3F+QTOSstBFfO+k6yXzgNj245
         nFMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Fod3VLzphLv3skdiY7r5cbhSqFa2EkFZeGWY98qnZfI=;
        fh=XjfHtpMM8rwnsXnB59tdp80Hp4CqxZG9cIzGUZPALd0=;
        b=aXfv3bzvDigEmU9Wuv3HjecM++JdV7zi6LOB4oLkVYE9J6W1voN3ovmHy+pDCf0HUk
         D9Nz1ve1vE4cnPKRcn0y55P+CuXNXsxBQSFJNwb9ZV4VkyKwffFg+8ZFlof3lXwl5xjK
         RIinhkyFfh8Kktk00mLe3ZAKbwAZnimBoyQsWBKJbTdeAZBQRJnAltZVYD7AeqG02a2B
         rvP4JZ9bpgvWOooURO8JkOTrEYK285vG3z09SNSdHL8mTY+AibCzeEmaifKWyKPwSAPm
         XNKOZy+kAQuM6VTMv7+dfKIBXOkHwjy+IB/MeW/VQ3WEPkRGrXlI9DgpaE/qYIHLzJp2
         hCAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314487; x=1796919287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fod3VLzphLv3skdiY7r5cbhSqFa2EkFZeGWY98qnZfI=;
        b=badSRXujv9ix17wRX6CbVDGdujRx1Re6mIseJrPNRjqHlJWdgTe/hn1GHmKrknVEAf
         kk/oCYRUpcI7JU7CJNG4EyE7kZEsSswKq2aXYVnvBOgTqzywAdi9LevzaWMJgEkld+lo
         cdYwRQ4KO60R9W2ma8rHWliulpCEhM5WBkRx7pqPCmhkPhd61E3o8k+MkRLOUDxZuP8V
         M2KG0T1GCVJH66iItkGrE1d3MDjDV1hXtLbKnaiQiNw/SKLvCpcE5EoMBqguwepTM2aY
         296mHaqJ6rto4YVLp08Aj7VirNS0Fn2dj3IxKv+b+CTSDH10scEEJizVg8Ps15LxV8An
         0+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314487; x=1796919287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fod3VLzphLv3skdiY7r5cbhSqFa2EkFZeGWY98qnZfI=;
        b=FqT0J0Gk5O894u49ac3HzXy/+LrBxLrtAtLjp8aD8Ndd80ubh714goFAi5iwakcfDn
         ibF20ZxTYa4T9LsTzJkNEk+eSdtgS+dLl5DtcB2CQxOpqNPuOHhF0MfRDvpxNdj7Ed3b
         28jWRGz6D58iOcBHkwVUd4FdjMTlgfrlORdUlRGfJVDCqN3i5fabVVqqIF7cWTQ/X4iQ
         aLNq3UAAJtNQSO+vwNJWGnA7nc1yvm8cjLTdEd2w2fMg7/xgfvpJq1M2K6Tvj7pQhygP
         gexIi7v4tlZsTv7IgxBJqRZRftQM80tPdynKR3KdIMEbP6+Xg6TYwZH+kZVYWW2MpBwZ
         KFAQ==
X-Gm-Message-State: APuU4Z+54W+qyx/lBLJuVH3sLWgaSBPtO5aVuyKVwToNX7ezQOMc7ss9
	LQ1mN0NvGNIW6HAv2cS4T0MfWF3prZOtq7islsIc2BJyP+ewS0uygoQKfhhOjgxCnLuZpHfiYH3
	1ZXki/GSAyzl7eLl9u7dfhcb/ic4/+vTHLxo01cw=
X-Gm-Gg: AZFdTZcsBAtBhSEBYrYoD+C6uZ+X7/tSQ+HbAwKIvF9aspsbq15tA3MQE68Kuxpm5mm
	h8GzdTAZrKxgkrXZCMLeUqlTKwxtHXSmDXW8Jljq6IBgay5CVPNwrD6eoDArIyg8BbL+s6+qgzF
	65Ie6j+lvQ2Ueg2KbXO/XIhr/S9O+d6YHFa4lwAJrf/bloeADnEWUto5rrw6dzHY8tgmdrGkTEa
	auXs5taubYeF0lvy923KCI9q0HIBQJsp+IlBFxVVtsjcJAgXvvz/DoBnuSiAFIuz/u2mXC/SRkJ
	4Tf+B4P6Ctvljnb539wBzN4HyULcI7EYoDgPfabkuIAY3vL0AUFowGIfz+udg0i+0H/cNpxSTqn
	6Ygi3V17nB0AjpLV8/EZ1xVvjW+zPLNdZLE+gW8MXRaR7iH+QgzNi5ngG9YaUhgJq2uk5pQwIDE
	Q0kF2I6NynErngwazUSeMGFUekp8z9tNWh/Id3p9HMZUHKWn8wck0dX1Ywg6M=
X-Received: by 2002:a17:907:130f:b0:c4d:4e5f:b138 with SMTP id
 a640c23a62f3a-c513a817ce5mr2521018766b.20.1796314486644; Thu, 03 Dec 2026
 08:14:46 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6buD6aCM6KiA?= <godshark1417@gmail.com>
Date: Fri, 4 Dec 2026 00:14:34 +0800
X-Gm-Features: Aa3M54oesWW0YbB_jcybpjv2ZjGOLFYl7OEe1oD_zUvVXxjCX_DnwsiyW7PRydI
Message-ID: <CAG4g6bH2NUnsESzLGR8tXan5rqusbZAF-L9y-wQvsJU7vroFYA@mail.gmail.com>
Subject: tas2781_hda: speakers silent after boot and after codec runtime
 resume on Legion Pro 7 16IRX9H (17aa:38cd)
To: linux-sound@vger.kernel.org
Cc: shenghao-ding@ti.com, kevin-lu@ti.com, baojun.xu@ti.com, sen@ti.com, 
	tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"

Hi,

This looks like the same issue Damien Laine reported on 2026-07-12 for
the Legion Pro 7 16ARX8H ("tas2781_hda: speakers stay silent after codec
runtime resume ... recovery requires i2c driver re-probe"), now on a
second Legion model (Intel variant), and here it also happens at cold boot.

Hardware:
  Lenovo Legion Pro 7 16IRX9H (83DE), BIOS N2CN32WW
  Codec: Realtek ALC287, codec SSID 17aa:38cd, PCI SSID 17aa:3842
  Amps: 2x TAS2781 on i2c (ACPI TIAS2781:00, addr 0x3f + 0x38), fw
TAS2XXX38CD.bin
Software:
  Ubuntu 22.04, kernel 6.8.0-149-generic (HWE), PulseAudio 15.99

Symptoms:
  1. After cold boot: speakers silent. All mixer controls normal
     (Speaker switch on, not muted), amp is bound
     ("bound i2c-TIAS2781:00 (ops tas2781_hda_comp_ops)"), no errors.
  2. After a system suspend/resume (lid close): speakers work.
  3. With snd_hda_intel power_save=1 (Ubuntu default), speakers go silent
     again shortly after audio stops, once the codec runtime-suspends.

Findings:
  - During silent playback both amps read PWR_CTL (book 0, page 0, reg 0x02)
    = 0x00, i.e. active/unmuted, yet no output.
  - Toggling "Speaker Force Firmware Load" does not help.
  - Letting only the TAS2781 i2c device runtime-suspend/resume (codec kept
    active) does NOT break audio.
  - Letting the codec + controller runtime-suspend (power_save=1,
    power/control=auto) and resume DOES break audio, reproducibly.
  - Unbind/bind of the i2c device recovers audio immediately:
      echo i2c-TIAS2781:00 > /sys/bus/i2c/drivers/tas2781-hda/unbind
      echo i2c-TIAS2781:00 > /sys/bus/i2c/drivers/tas2781-hda/bind
  - Speakers work in Windows on the same machine (hardware OK).

Workaround in use (stable for us):
  options snd_hda_intel power_save=0 power_save_controller=N
  + a oneshot systemd unit that unbinds/binds tas2781-hda once after boot.

This matches the hypothesis in that report: system resume re-initialises the
amps, while the codec runtime-resume (and apparently the initial boot
ordering) leaves them configured but not receiving audio.

Ubuntu bug with full logs:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2185290

Happy to test patches on 17aa:38cd and provide alsa-info / dmesg.

Thanks,
Johnny
