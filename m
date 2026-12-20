Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801988;
	b=oy1oSG0hjllJX09eLHHofSNTpCca1mEea6gUgDegCREtkoRwYl+npdooD9Ktrc6SXDCo
	 aOpNzqm4+oXBLyFQZzMrNtAZBwRCbTbDA1N+CiWO+5kvaJHs4ZcaY1zAqzvziG3cXua5+
	 7PtGejggivPuoE0d/MY+U0DZa6kBPG4QS08gNt0t27HpqM0fXKMQtnpEzLKybOHPMTVBM
	 0nevv/ruGL0Nxzp2QgLW5JnijQMuMADi/X8wj2v3/mrsQnRyHlrwYMwkeieeaG0lkwfL8
	 C4fmpJuwX/jerbWdfjrQJA+nHW2mJ8mf0NyJhVrxslf1I8eNRt1IXCEYjdWo7/CSrXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer;
	bh=DYnVziESOJVGG51oVqhZSzHcTETYwKJoMPC4+eHmkAA=;
	b=tma+T//Vdr3B1dHHhHXXFTqgg6QPMFapDmdgjiRNgIGIh83ItpRrck36JCnJNYekiVvK
	 wirV24R4ufb1fxwerSjVFPqBulAo9u06zJFYXHXy1GJDlY7AdhFtISE6SoJH51DD7fh4c
	 851tE+FCCwpaUJ3jMxrj9dh+l2++sWIlgd6xNVlXvY7BhgPgJvChsUeMWoHtf3y8/F3zZ
	 xpZtLeWhk4MW2xxMRwJC0/G8xQCpG0SOxIR2sZq4QjQKBOWrsAM8rpVPmFtckP+m4NoVd
	 UiLPs5mjXWnw+E2K8859BVTD31ntk/tDb7jKn5qQj72q7uJJ//9LAmKRo3dY6b22weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EnK/teFf";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DA5606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnK/teFf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so253043f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 13:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801986; x=1798406786; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version:content-type:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DYnVziESOJVGG51oVqhZSzHcTETYwKJoMPC4+eHmkAA=;
        b=EnK/teFfGW4SWArj7EJrvOhegixaDPta8/3kUA4Mk2PMUQKXRLFCUYMJ+FuPdxE4Cy
         Hvl+Z4VrgyCeESL55bdWU+9ld+slnqcCUqugTUxwRVZj7hXpj9/2vjm0xDJ1Zu1cbwGw
         9rk3BIEDorx2QODo0NxDly4TUsiEifNL20m35jlJFh10Vx/dV1FL/tA09aE36G45jI2v
         OiWhA4eTpYR5hrTQy+YKKi8qBSZdnlRl3MVNdM/Czv0/yyR/0BR/3yTBbEL7Ao6kMM9k
         2O6MYx5zvZ7LNEOSJWGM6o6si0/8jTNzxyOLlk0Ro7rWTQF9FI/eZb16civ+Jj+3Jkyf
         op5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801986; x=1798406786;
        h=to:cc:date:message-id:subject:mime-version:content-type:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DYnVziESOJVGG51oVqhZSzHcTETYwKJoMPC4+eHmkAA=;
        b=rFgnHLReNPTg86ls93e5BFHhXdRUGMghQHRktjSBCF5+w3OW+r8ijGEfpHMp71L6Jv
         XVsZs90rnN7fRB13FfdggSujzpQ4bnQP3HxDqk1GF+66mABZ+GdeWS5ix/LvI0d4mmtl
         V/bnZpeomqIsiti5ukFuiBPiinmAKWdfXcztpC91o24teS9GE2L1zEMW76oteJWa1mws
         BbeKcxhG3y11rPCXFK4J/oQukkgd01EqWOuI8o4fMGgoJ7DpDJgBoSr5SNoQvgScsuvp
         LCZHqFKtKr9/Af7G8qjFRJCNBKLbIxqOExukhtRw7JGk4xUtIvqjjDLskZURwu9zbKRp
         qjWw==
X-Gm-Message-State: AB4q+uGc2NNeoxhbVaqPmGNmpVnRXzH2XqJomDEZ0fuLgl7A/3p+naUw
	HUxRokciYTxZL0isKZNK2ai17wZazkb/ifmT9GRybVmL4IzxdMG/OKcZ
X-Gm-Gg: AZFdTZcix0FZj9wctZPXkU3PsPrJX1BPJegTmwNZUV9TSfGIEWtSnmbdWDPMw9XVR3P
	TjEpgL/gLpLu4aUQ/IunLvjafJk0vioDF6qIem3UHRW5IAWPP6hmzss9fZ9ktiQNpbqe/FJg31r
	odZQjRz3vLaN2eimBiRJhGEOzxL0o5mAqGXYaTGwYkMo1Qk9fXjaDHlsZ669WYN+PwOV2keU0qC
	BIYOpwWriunwUj/eoiP4+renKRQoOQODI0lhC1Dd5hAIrfMfzsA3fsZOQFTk3YvTaWxbtimAxVv
	0kfwClitY6TkmsD4x4J0R9CmDghpKLhFKbmVPhv7jKWypMihG/ZljkciZNfT38ryy3y8rjtNLC9
	wN83U/4k5E+O50DdG2Ef3ec+SdNTihpYtTekeszRWiaiid9F+bN1MFvAPvKiyApXdyAX7EuZmQ7
	L/bwgPpOEt4OU+9OT+h8BAk0srZHj3EM3XP/ACIrlxsonUM6CTYdZos+iHF8rb2kxPLVql9qfQw
	aE2hAy7HBy8EFX4vJbEMypywpLKH0fPNXTW42WmQOeSggqnq0w21S1cDBfo0eBXJjL70GyfpITk
	fZ8ckhYrMhuIr5/K8MqinFe3r4ioWD2hHJA74mk45t1OqDhA8LIWnW7l9SnuIKwa500E
X-Received: by 2002:a05:600c:621b:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bdb28c99b2mr84682955e9.24.1797801985983;
        Sun, 20 Dec 2026 13:26:25 -0800 (PST)
Received: from smtpclient.apple ([185.223.7.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm164643175e9.11.2026.12.20.13.26.24
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 13:26:25 -0800 (PST)
From: =?utf-8?B?R8OhYm9yIFTDs3Ro?= <tothtechnika@gmail.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_A524C67E-1316-480E-9CE0-1D5B772C8010"
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: [PATCH v3] ALSA: usb-audio: Add native DSD quirk for TT-DAC 
Message-Id: <8887CFEF-3888-4DC8-B5E7-2823B9252218@gmail.com>
Date: Sun, 20 Dec 2026 22:26:13 +0100
Cc: linux-sound@vger.kernel.org,
 =?utf-8?B?R8OhYm9yIFTDs3Ro?= <tothtechnika@gmail.com>
To: tiwai@suse.de
X-Mailer: Apple Mail (2.3826.700.81)


--Apple-Mail=_A524C67E-1316-480E-9CE0-1D5B772C8010
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi Takashi,

Sorry, v2 was damaged by my mail client (line wrapping and tabs
converted to spaces). The correct patch is attached as generated by
git format-patch.

It adds one line to snd_usb_interface_dsd_format_quirks() in
sound/usb/quirks.c, in the altsetting =3D=3D 3 group:

case USB_ID(0x16d0, 0x15a4): /* TT-DAC (TothTechnika) */

Thanks,
G=C3=A1bor=

--Apple-Mail=_A524C67E-1316-480E-9CE0-1D5B772C8010
Content-Disposition: attachment;
	filename=0001-ALSA-usb-audio-Add-native-DSD-quirk-for-TT-DAC-16d0-.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="0001-ALSA-usb-audio-Add-native-DSD-quirk-for-TT-DAC-16d0-.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=201c8f4ebf82d980afdfeb472ad1d19c1d797d67f6=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20=3D?UTF-8?q?G=3DC3=3DA1bor=3D20T=3DC3=3DB3th?=3D=
=20<tothtechnika@gmail.com>=0ADate:=20Sun,=2020=20Dec=202026=2022:21:05=20=
+0100=0ASubject:=20[PATCH=20v2]=20ALSA:=20usb-audio:=20Add=20native=20=
DSD=20quirk=20for=20TT-DAC=0A=20(16d0:15a4)=0AMIME-Version:=201.0=0A=
Content-Type:=20text/plain;=20charset=3DUTF-8=0A=
Content-Transfer-Encoding:=208bit=0A=0ATT-DAC=20is=20a=20USB=20Audio=20=
Class=202.0=20DAC=20with=20an=20asynchronous=20explicit=0Afeedback=20=
endpoint,=20based=20on=20an=20NXP=20i.MX=20RT1011.=20Its=20USB=20ID=20is=20=
16d0:15a4.=0A=0AThe=20streaming=20interface=20has=20the=20following=20=
alternate=20settings:=0A=0A=20=20alt=201:=2032-bit=20PCM=0A=20=20alt=20=
2:=2024-bit=20PCM=20(4-byte=20slots)=0A=20=20alt=203:=20native=20DSD,=20=
Type=20I,=20bmFormats=20=3D=20RAW_DATA,=2032-bit=20slots,=0A=20=20=20=20=20=
=20=20=20=20DSD_U32_BE=20byte=20order=0A=0AFor=20native=20DSD=20the=20=
clock=20source=20is=20set=20to=20the=20DSD=20bit=20rate=20divided=20by=0A=
32=20(DSD64:=2088200=20Hz,=20DSD128:=20176400=20Hz,=20DSD256:=20352800=20=
Hz,=20DSD512:=0A705600=20Hz).=0A=0AWithout=20a=20quirk=20the=20alt=203=20=
is=20not=20exposed=20as=20a=20DSD=20format,=20so=20players=0Acannot=20=
use=20native=20DSD=20and=20fall=20back=20to=20DoP.=20The=20device=20has=20=
the=20same=0Alayout=20as=20the=20other=20devices=20in=20the=20altsetting=20=
=3D=3D=203=20group,=20so=20add=20it=0Athere.=0A=0ATested=20with=20native=20=
DSD64,=20DSD128,=20DSD256=20and=20DSD512.=0A=0ASigned-off-by:=20G=C3=A1bor=
=20T=C3=B3th=20<tothtechnika@gmail.com>=0A---=0A=20sound/usb/quirks.c=20=
|=201=20+=0A=201=20file=20changed,=201=20insertion(+)=0A=0Adiff=20--git=20=
a/sound/usb/quirks.c=20b/sound/usb/quirks.c=0Aindex=200b325ea..caf8f52=20=
100644=0A---=20a/sound/usb/quirks.c=0A+++=20b/sound/usb/quirks.c=0A@@=20=
-2285,6=20+2285,7=20@@=20u64=20=
snd_usb_interface_dsd_format_quirks(struct=20snd_usb_audio=20*chip,=0A=20=
=09case=20USB_ID(0x16d0,=200x09db):=20/*=20NuPrime=20Audio=20DAC-9=20*/=0A=
=20=09case=20USB_ID(0x16d0,=200x09dd):=20/*=20Encore=20mDSD=20*/=0A=20=09=
case=20USB_ID(0x16d0,=200x0ab1):=20/*=20PureAudio=20APA=20DAC=20*/=0A+=09=
case=20USB_ID(0x16d0,=200x15a4):=20/*=20TT-DAC=20(TothTechnika)=20*/=0A=20=
=09case=20USB_ID(0x16d0,=200xeca1):=20/*=20PureAudio=20Lotus=20DAC5,=20=
DAC5=20SE,=20DAC5=20Pro=20*/=0A=20=09case=20USB_ID(0x1db5,=200x0003):=20=
/*=20Bryston=20BDA3=20*/=0A=20=09case=20USB_ID(0x20a0,=200x4143):=20/*=20=
WaveIO=20USB=20Audio=202.0=20*/=0A--=20=0A2.43.0=0A=0A=

--Apple-Mail=_A524C67E-1316-480E-9CE0-1D5B772C8010--
