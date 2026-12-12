Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094854;
	b=YASLuU0buvzNruBfu13wsv3FVqU1s0rVDAKXK8cDbbLR/hgl8F+4yvAX6k2x2K8iTUG2
	 Ug4+myjVhCsfOGv0XAUuBbC5+Xfw+BAE0JA9jr9CEMGXCWiOXyMtXAIBtxIbZCbf8d28w
	 GgFZI5CXOiOLo9pdpGdUVI1VV/A1yzD0kbUQS8xtAULksjupexY6QLWgwmkzb6MdxIgoA
	 G+Gg1N5aDBDj7K/M7VAy/WLCOIKgd2n48aiK5sFVFO9U1G9bHhh25LkINDj0mN7PA00Cp
	 wlgx3eLMRELlpZ1sJhf4is9uXiDnnOpK3G2KJJ3VlOHUzwVpwCF7EV5N10ZQoBx1YXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
	b=BlyB5ptJ+KLxxoYjITrxBVYQ/c/NRPRmo8pxZb5OXmc85ipV0f0nqa/82sOaPHn4uxGW
	 YnkR2tLrq6aBAJKwuY0DWaRdbDxa1fE1BasvwZVFYKb0xb+RdjFgfHd8HmTKo8jp+PgTQ
	 0TxdPbiQqPB1jlNoyDeDoWOk/58rEyIMzc/llr/+ehynEzD0edYG6ZqdaSCM2Z7Emzlki
	 GC2IRb2moWDwQezmIhudJx95KsxL0L12ZpKB/0RK3D+/t7M41nNo43wx6edwO2qHXOEUv
	 J74raiuvbCROYETUwmynZ4AMn+nr2QD5c9dOjoEZC9Fbvj8aAF0BQyPkZa91++b/x/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6irSUz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3F4606A330
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 17:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6irSUz6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so15422905e9.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:00:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094852; cv=none;
        d=google.com; s=arc-20260327;
        b=kX8flEz17WZmiAQrhyxMeNdO73aAjvqi8jJ2zvRIUbxTozPcXTMy1xAHV4ibpXKTYT
         iDocM6ns0GWcIWBduf/TwrsX/0unP7wHNpsh3HZcNRIhVPRhLnvueLzZYbqtYq5yWPH9
         roT/eDv9YtzdBEwr46W3O0VMUTAwIKNTaCp98E7kOGtej1J5QZ+/JWMvF7fV+DU772kX
         fy5qMKlGSE8phdX9plt+HqYGtmCEWilnAbu58UYLV5DvJeYZy247d0w8W21yQGhESTDQ
         CicIUt8jl+gMEk29dd5l8VFP14IvSMZquds2+DNW9SwxXBKrl3re3FnjEN2Y+bdTvf68
         scuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        fh=cjndcy55724mr6JSd2zbaPfHcaQgq/w4mMN5+ij3ERY=;
        b=KfKw9oEyUwVvibsthHwRzV1I149P7Fxlh4/yPdqro93d18IU2ua9TLOGDkwc4VbJ6q
         QP6AgII6rrK80Ikuaq3UpZyiXYN+stGfVygits+RdHwKzEZAXCKyYEVd2WTWzL+IVmV2
         wX2999Bw6bs7+muQAqyEDtFKV4odNgjBan2lKFf8JWbtPXLpZXCAdp3Zz1G0JKp7sF34
         388FF7437OFFMAEkeNWbV2uELnjHz6w5bh3nEC+Qsni++2LmPxRU5rhVn9+0hJ4EUmFp
         vghaOTA68URNXjHRj3lP7SvtHGVKPt3y74trT4uEUhd2XSNksOzAmWbDSI2fK6+QQdoj
         EKLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094852; x=1797699652; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        b=S6irSUz6TvJWCBXDfxKaRYuS/lHbgM1lOjKpC6D+44uQd0kmo1TvdkHYzqisMX9Dox
         Mb27pOEb1FK230934XqVkx+tVFEh7f57FMzoBCOxm972iyFeOKkl2PSiQwtvwOHEtAx4
         fHUeaf1cJJ6heKbaZDix456ZhV1j26If02lhZr4NMVi4XfEzEGoIOqbMS9coZtW/Zth9
         eFxCd4a2OYQoP8uD08MJ4wtPEEazJzFUHPRJXFFuwh0JUrZA0T/44ZCY5asb/KeauYM0
         UHHrKsfoyJKm+KKexldaA1fsMcpyVwYWRchGUQyfp50woPGPOenk5zZZmBL9XGx3zKzL
         YVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094852; x=1797699652;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIrBWVRR/iXNZCK3odYoLuiPFPxNpv++ysYOt9efWrA=;
        b=wdS34iUDDIGQQJVJaxgoirMEgESjcGChR1Ey3/wFnN1IjP4EuquLO+1XNNJFXKNaJI
         emzMCMOGRMV/BWHjHddXd0DaqduW74ToagYleNiPjrxe64HLXIv4Dn5KJG8FTJ4v9Hqd
         YOXnraAC5A8lUdpizDNGLEcKFPLmpo0UcwF+XdjNtOIEZ6Xxxx+/vMRbgmC5JyLCnYAI
         CAd7BePrBF+ZfbWshr9xqsS/bLWBQCG+fVzPtHCVfAi6WVW40Q1Tjjw1iBZ47tR1ZOkf
         iTV7ncd6f82tLfxGi6W09oldk5U/Aj78e6P5P3CGE0vl3V5TW9r/rzH5tmzZkHBsdDs+
         6sHA==
X-Forwarded-Encrypted: i=1; AL+hErHLGsZLcxb42aV7des+5zojR2PuHe4iY/tzjlWF4go/rHvabOosCdUwN5Ob5DQ/oDcbimGymSiTZWEn8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9nR7bdNWaHmrZsqk56tAcAgskZMxQ6aOToFDH8udx+SsxaXG4I
	BAD7tpaQmlqIVZEx297IL5mpX5aZUsB+mVOHkBKpApmN4f9Euma9p7H9r2wgfPwjqLufaAeLeZ/
	5KCu1x/4IQrfV3IpVgzRcS2i8zfYGcxSLaNpjy0JHfA==
X-Gm-Gg: AZFdTZcYvZtRIMLdNSSQX8zBf4CdA/uzQDJxLfMI1AwhxRZjgyFcefOsvsAAKfqG73c
	1c0XSAAGbXbhyKimyRr24J28kWiAORPyk4h+z94aFjEb5QvGFuBV1X7umBSh6/lsS4SazSC6ia0
	LDAvj6DiTzBl4xVWZVRiNeY4SUtsUIT3xeBrFs1BhWRHFy6PUfTsWnRz9TWVr1+XwR65SxcwKEt
	BJaj+v6SAX/76qTyIQYNkmKO74NxuGW5lqOABUC9gsaHtqdyPYJdcvbZk3XnAseOaQQny6uMET0
	ogKOCOLbU9RvR+NhKui+qFpHzz/8+sfSZf4AQ4RTHTKRqe1KsJRzpv7PLRQ32G64TgSaYOZFmeU
	1AMzEsuyhmgYQu54dFcqje7+RqMbQNVEOpgtIPMe/VQoIWkByy55hfy9Zbw==
X-Received: by 2002:a05:600c:4e14:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bc368cbd74mr27157775e9.31.1797094852042; Sat, 12 Dec 2026
 09:00:52 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 19:00:41 +0200
X-Gm-Features: Aa3M54qIAyc_rW9OmKO8PaIMa023-2WJnz9JIqOa1Z2qREDgl30vuW_iijr7wqY
Message-ID: <CAB96pQX2Fg6ApchYBz4q1ePDaafCCjsWdDKZyZL7ApgqDczC0Q@mail.gmail.com>
Subject: [BUG] Repeated PCIe AER recovery failures on NVIDIA HDA (10de:22eb)
To: linux-pci@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I recorded a burst of PCIe AER errors on the NVIDIA display-audio
function of an ASUS TUF Gaming F16 FX608JPR. AER reported that recovery
failed. I'm reporting the PCIe errors; I haven't confirmed an audio
outage or a GPU failure.

System:
- Kernel: 7.3.7-3-cachyos-eac
- Endpoint: 0000:01:00.1, NVIDIA GB206 HDA [10de:22eb], snd_hda_intel
- Upstream PCIe root port: 0000:00:01.0

On 2026-12-08, from 12:03:43 to 12:09:24 (UTC+02:00), the kernel
logged 1,323 "AER: can't recover (no error_detected callback)" lines
for this endpoint. They were all part of one burst in one boot, not
separate incidents. Here is an excerpt from the start of the burst
(wrapped for mail):

pcieport 0000:00:01.0: AER: Multiple Uncorrectable (Non-Fatal) Error
    messages received, first one from 0000:01:00.1
snd_hda_intel 0000:01:00.1: PCIe Bus Error: severity=Uncorrectable
    (Non-Fatal)
snd_hda_intel 0000:01:00.1:   device [10de:22eb]
    error status/mask=00100000/00400000
snd_hda_intel 0000:01:00.1: AER: can't recover
    (no error_detected callback)
pcieport 0000:00:01.0: AER: device recovery failed

The uncorrectable status bit indicates Unsupported Request. I don't
know what triggered the burst. I did not capture a power-state change
at the time, and I haven't reproduced it on a stock Arch kernel.

If it happens again, what PCIe or HDA logs or tracepoints would be most
useful to capture before rebooting? I can follow up with those and
lspci -nnvv output for both devices.

Thanks,
V9EQ
