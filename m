Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896004;
	b=j0yPKMGt+2dKlyqWwfrGEh9Ss4Y50guLywRahZgDrELUxw5SdXjmT36tqdZ9cDB6poQL
	 FhbQvLyUsWmA6ugQnS7azVOSwQIJrupUxZHsi1md2Mgu7sgYoSF8huS377ENRhFA9ZAi/
	 imK8K/k7o/boIc5kjinlkqgI3VDxRpFeF+IL+sMnKUw0OPm3+jek8dEi9qNBGV6DHYvH7
	 LGys/2XAH5ou6BbZ0xYYdmuyVbOz9h90C7LcIvL0Sg2u0JMWZ+vjzbjw/IHDA1mUcAksn
	 f5lXonNJzMnJ6CP5vXcuQAIy+rFmCz/qt+9QEWZDcyPoIqjo9D5jFYX0o8OlVbIRH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896004;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zk2UXsT1LyZQs+7Ddf2IMpx7bUoyLVMKwrUK0rkQKSU=;
	b=y9Lxs0FQkAoBvLvTrhGhTiVyjhlPlO8dJe5gfR2Fs9lt/4VU2t6Gb6igNI53X8kxv28K
	 nqBl8hJen+1TW0l6ENKpJP036oDM97XVofBT4P8xOIjtBKD4aCfDr5igGaOjQ8dthcPQg
	 EwzDzntGStIctOoseXcriOCRNCauIl50sElCGNpnuV42RDvTuXy+QZI2SJtS1pRnL/C1V
	 yIYSgJXfwY4F4rIYHZxxlPyFUxae67N+fBWkeSmnFfGhe+vVxrvtPrTd0LiqLVDeIQGy6
	 L+D28JmKNhr3LUTJAcOv+3xeH8+c3gvQZMhbEquk6qMYfZRvLIBe7/bY/bBhCoE1p5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CZaVW+Q5;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD723606A31C
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 20:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD723606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CZaVW+Q5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1795896001; x=1796155201;
	bh=zk2UXsT1LyZQs+7Ddf2IMpx7bUoyLVMKwrUK0rkQKSU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=CZaVW+Q5Ma4Ep3qjgjjszRKc0KrcUVX0Iyu/aOHr7easbo8xFdjc3g+Kx2dvzDaS+
	 PdlZB393VtBu8Nq0gTCQpriwxtVTdWd/v/EiLb85wkKBqEjCjiRkjXHsLQxg1G/YGx
	 ziU4xk+4AU1JxITHLthEvzAEvJClDiwHlfOMrkPmJcvxsUZJzUZIE49K8wB2xvRU8R
	 WbCTWEh2Depd4gkJ9SvnXz3i2xFdL9Ej6QIHG5oVECMwUTlgA5fGxZ/B0JtzfDSw+X
	 8912PtI38xJ2cascJ7j2j/Znwlkr94318vgreRgsdDPqsEiGH289XEfeWn+VhOaAEk
	 WttCemAaJgbdQ==
Date: Sat, 28 Nov 2026 19:59:56 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: hristogochev@protonmail.com
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, bo liu <bo.liu@senarytech.com>
Subject: ALSA: hda/conexant: No sound on Lenovo ThinkPad E14 Gen 8 (SN6140, 17aa:513e)
Message-ID: <EnSgsr21Lc-uNXkWuzNkdUsEdHJFDhBcIwbAR_hTx4gGtd0d1JkXSrfwTzOk1rQo5G9u5ArDLEsM8m7LbP1ZZne4s-qGUYM5jyKzLt3djbc=@protonmail.com>
Feedback-ID: 104639756:user:proton
X-Pm-Message-ID: 4dae6426dd7627c3752d13bb2dccc7a1883bd2bc
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

The Lenovo ThinkPad E14 Gen 8 (Intel, machine type 21Y6) has no audio outpu=
t on Linux. The codec is detected, playback runs and the level meters move,=
 but nothing is heard from the speakers or headphones. Headphone jack detec=
tion and the internal microphone work. Audio works on Windows with the Leno=
vo/Senary driver.

Codec: =C2=A0 =C2=A0 =C2=A0 =C2=A0SN6140
Vendor ID: =C2=A0 =C2=A00x14f11f87
Subsystem ID: 0x17aa513e
Driver: =C2=A0 =C2=A0 =C2=A0 snd_hda_intel

Affected kernels (no output): 7.0, 7.2.11, 7.3.6.
Switching to SOF makes no difference.

Currently the codec only gets the generic Lenovo vendor fixup in
conexant.c (CXT_FIXUP_LENOVO_XPAD_ACPI).

Output starts working after three vendor register writes on node 0x1b, verb=
 0x3, which are part of the codec init sequence of the Windows driver (CHDR=
T64ISST.sys):

=C2=A0 hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x042e =C2=A0 (reg 0x04 =3D 0x2e=
)
=C2=A0 hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x130a =C2=A0 (reg 0x13 =3D 0x0a=
)
=C2=A0 hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x12a0 =C2=A0 (reg 0x12 =3D 0xa0=
)

Sound starts after the third write. When applied at boot through the
HDA patch loader, the fix also persists across suspend/resume and
headphone switching. It works on Linux Mint 22.3 (HWE), Linux Mint 27 beta =
and Fedora 45.

The Windows driver additionally sets up per-pin output masks, headset jack =
tuning on node 0x1c, GPIO and EQ/DRC registers; these are not needed to get=
 output working and are not included.

Workaround and patch-loader file:

https://github.com/hristogochev/thinkpad-e14-gen8-sn6140-linux-audio-fix

Thanks,
Hristo Gochev
