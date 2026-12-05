Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502840;
	b=eWZ4q5qUH2X5GAf692PyIzq1yeqm7QKiqhuEXtOLh/C93jJHvVzbzqOkR6HODdeFQXKr
	 x3eEKhvrOqXKsgNnpJUOOcER/2WdWoOkWaeAqMXeHxgG3LhY6Ae202VvbYhxTA5XmCkAN
	 /yiS7/hDMcSaTszur/yJN9tytoU+PfAzrq7pn6iUbDGguz0BI+vHvo6HSlwFMZy6vbUaN
	 A81KMjodo6roB0hH2EUhK+zXhUtlDELpGRxRX3DlyQVCxGRjfdjs3HIuxsdM3XmRrWNl2
	 5t9P85pNbVxVyIX1D0uYq9fuI+Q2On6uajU/3VS26rGE76sf6vNx28KBUBNv1t2j4IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
	b=q0RIGNHK5thcv4WNUMYQ+trFI5W330nVJVTBQIjW+jM+lZmDiA7v+IHLJ12zFoAYnoh+
	 S58oVdO6Sfcgg3t2VaAyfe6Zdy8NX42pkEdrnaz0PfR5BkamNfqhV2BytKLrbrCYcPKio
	 Jc0dJ6rqTmOLDxTDtxOaOYGgHGqIVIJnWy9oNDdXWp2iA0s68ZsJ4tW5iu78RYwlVCO8C
	 LBwxqk5DwKhWOwe0yNe1rOkfQ/OcIYi9rRKTfiYt9F8md/SeiuvnQPz0z96uXFbzce8oJ
	 hdUXeFHuSdIl+1cG2GaO6Kvcren+yShdYjSQ2LFbCFxFsYPNtsUIjn2hFqV1kJaaySQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vueDjb5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97251606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 20:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97251606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vueDjb5S
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c54f99933e8so72542866b.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 12:33:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502838; cv=none;
        d=google.com; s=arc-20260327;
        b=kAv9oJ2EIajB2/6f3+IKoRe0M5y4T7DZIizuFr+HTmLANYxTZl6d34riKz5gzu4exC
         CPw7FBbD1MwtPX0LrGao2RNhb52fKPSNVaIACs5qWL+Olj0JW3aLFIvVD2zYg2UxNDqz
         jdL1ZmaLCE3iIxhTox8JpG1FP6p6+XbK5QpLAkgld1JJtXD2QJV9Yam11sXmExu+ufso
         hmBxQLrp9w7b0Zb9/SeqHNnZvJvbYG3Qv6tu2nK6y1jJHyB2bq8mf1mcR541OLYlA4gX
         f1b+BEcmicZnsAsTmPZWtLu59Vsz1r6uzsEDVzANgRYSB14HpxsapBXWNK8h7pOjpE+8
         9aGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        fh=xwnusQCJWvSOUqVkPeKkJWanwJYPSfsvCwDh8tngk/s=;
        b=pKCdGZcSekv2nQ4PcQIRTKjEzabQLYEy3xjxG7IeZbpDs8SAC1/90xolo8vDiWLyQ7
         iOvv32J6GWEjW6rstvkxPSxC1WHvZQ7AnI1PzyVwg9Tg89qpZeD9537lSXD0k1xoqbwx
         Rrp1epqUf+XAweZZcgT+2InhS8WMt0Xo6KOFaZ5yyfc6wT+aDpMkJFNDonvdWgafMaZw
         KJ82QW39rd3VRbgjootYOCjd3O/dP72M97QGYNPHtdWt0mJg9y4G+Q2yWRsFGHkbQraY
         8vIJVtZ7yKdSNER8Z0meIqJFGD2oZ/kSw9cqF3yMqOsCxg7JzIkcK6nrfTNpiarZG314
         ANAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502838; x=1797107638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        b=vueDjb5SY550ajqA7Cdwiw/TnFOE/iLd/3TVQVGw23y549W5LqT7i8q503MLIZb9fp
         7WVnFo0ADzwVxQt91a4dR5s9NmRfgH4L9E4UJ0A5W0wayY0pTWBuJEqhiJHVMTcsH+3h
         P+atpQRTTlLimICa4afsBTE0+Piq8sSXAqlD9fNpG6LGT2bUgypY1GrErMzPkoHPLziw
         xR+kyoT3nln+LFxo6iiDoTB5cKQaNI0kG0HTnCKlfVRA+/KF1ZLvyei5pYCZCneHKZZf
         wvThqXV4iNCA8hxAEDw7lc7dYe/NivrD17Fu+DCzNkwSe3B3wnU5b5XmZ92npfO7c0Zv
         KkeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502838; x=1797107638;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P3sZrECUb4nru4pwTe/UVcf5j3HlToVeZQJycEdNu5A=;
        b=fma13G8CUDfdhRtn6HpR6rsEiFlsFWIaTI08U6UQ6bomC97AkmGhy4dODeXuIJY2Kt
         VnK4rY2cFe6W25u1eBahaD4BzH51t8HJ+XBzdFD7tPpad218jqjYNkmECgrxuj3Z0Z5G
         9pHJaF8PJad5wsm6ne0IGWaZdwXc03opaBI3CVsPu5omfHhN8nwZtMv0IzSiKJ/c4Drk
         r6SJT0moLAFXeDwqftLM2jSOIfQjfo+qOd59zcWd0HcJTVQqQ2h7tO4+EVLmyqshjkbm
         RLFrIS8ZC7NBb44pa0rweEEiOs5kZhse8wr0qlW1goeXPbkdRRm+0xdSMwBTaHep0kGs
         3yRA==
X-Forwarded-Encrypted: i=1; AL+hErH0gHGrmT7TlgF5+TuuJrjUE2jf6rB4quFuqVqgwYfKB+BUSipfXYKJGDIYBBeHSzgU8cuCJt/8aFbyhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFinVSfJeKOzDErKgN19tj1P8nCk0j9EeMUrHVFO0fMZ9WOXx0J
	NSMSPdN5sdiynlyd9mA5dJKrgCJOsGsLig0yI5k2nSmS/Isj8b2rAZqJDtYmtQbO+IXUl+QRtRT
	Z1sQzr8s6nCkpr85dBB+CaL2S/ClZYsE5om9K
X-Gm-Gg: AZFdTZchVZSXlMMbixl/YXMuxF0GQqidA9uGluoVXTO1nbyZQUBePKwnc+EW+mceZCr
	yceH9KzmJ8UvEfJxR92LZQ6nNtIhEsHWKBO+nU63KhLGiL+qyLVUuV9Y4EIimPWeJYI/mJV99sg
	Qk20dMC3SyOvLtiGGDG0+psFhF/PfmOqd1XZjWAXQfptDU6eA+1bKj2I47WD0ArwJ2w8jGR+61x
	PvqyPQO6jf1SZFFf5nMAms6b4oiwKlNqSFD0b6aCAjC2oeexxomQth81FpTbOTIYI6rj6uIc9Hx
	hy+7A014CXoZbADPzfUh8eWw8QQN6h66OaxEyquTYT+yT82P2WgEBHtyoAbTUYMSfw8Zpm0HXc9
	9hZEwuYlfQJHR9miIok+qSn3q2RyGUMtRJP+/6n5ja7eTzVWopWf8C0PMLeJXxZWFfS8C4Q==
X-Received: by 2002:a05:6402:1ed0:b0:6b5:5ee4:c9d8 with SMTP id
 4fb4d7f45d1cf-6bcc16453f7mr3554194a12.32.1796502837720; Sat, 05 Dec 2026
 12:33:57 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jhon Albert Martinez Aguilar <martinezaguilarjhonalbert@gmail.com>
Date: Sat, 5 Dec 2026 16:33:46 -0400
X-Gm-Features: Aa3M54oNIb0zj73B36MHocVg8MU2m-4eJj7j3fJxniPAQUydNvkV4RCrvi3Rc14
Message-ID: <CAFgNGjHbZPY2iJ4a-i5=V7Qk6A-M04W9Av9yCnMXp2DL6=4mWg@mail.gmail.com>
Subject: [BUG] AMD ACP internal DMIC not registered on HP 255 G10 (board 8B2F)
To: alsa-devel@alsa-project.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The internal digital microphone does not work on an HP 255 G10
(Ryzen 5 7520U). No capture card is created for the DMIC.

Hardware:
- Vendor: Hewlett-Packard, board name: 8B2F
- PCI SSID: 103c:8b2f
- Audio Coprocessor: 03:00.5 (rev 6f), driver snd_pci_acp6x
- Codec for the headphone jack: Realtek ALC236
- Kernel: 7.3.7-2-cachyos-eac (Arch-based, CachyOS)

What I see:
- snd_pci_acp6x, snd_acp6x_pdm_dma and snd_soc_dmic are loaded.
- The platform devices acp_yc_mach.0, acp_yc_pdm_dma.0 and dmic-codec.0
  exist under /sys/bus/platform/devices.
- acp_yc_mach.0 has no "driver" symlink, so no driver binds to it.
- arecord -l only lists the HDA card (ALC236 Analog), no DMIC.
- No related errors in dmesg.
- The BIOS has "Microphone: Enabled".
- The microphone also did not work on other Linux distributions.

My guess is that this board is missing from yc_acp_quirk_table in
sound/soc/amd/yc/acp6x-mach.c. I can test a patch if needed.

Output of the commands:
03:00.5 Multimedia controller [0480]: Advanced Micro Devices, Inc.
[AMD] Audio Coprocessor [1022:15e2] (rev 6f)
        Subsystem: Hewlett-Packard Company Device [103c:8b2f]
        Kernel driver in use: snd_pci_acp6x
        Kernel modules: snd_pci_acp3x, snd_rn_pci_acp3x,
snd_pci_acp5x, snd_pci_acp6x, snd_acp_pci, snd_pci_ps, snd_pci_acp7x,
snd_sof_amd_renoir, snd_sof_amd_rembrandt, snd_sof_amd_vangogh,
snd_sof_amd_acp63, snd_sof_amd_acp70, snd_sof_amd_acp7x
Hewlett-Packard
HP 255 15.6 inch G10 Notebook PC
Hewlett-Packard
8B2F
drwxr-xr-x    - root  5 dic 16:19 =EE=97=BF power
lrwxrwxrwx    - root  5 dic 16:19 =EE=97=BF subsystem -> ../../../../../bus=
/platform
.rw-r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF driver_override
.r--r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF modalias
.rw-r--r-- 4,1k root  5 dic 16:19 =F3=B0=A1=AF uevent

Full dmesg attached.

Thanks,
JHON ALBERT
