Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821368;
	b=Lnjajg/BNsBuWmCHRnMtGph8ptuM2tPXwjcCmzVJRzyGkJPWylRFq8rCqU3kdESYszqf
	 WHpqrlbbS4QYySuShtXPZDDMzAgjgT8OUGOXRD/JDrufa4puGLF7qLrhPORLsfX/7Uq5w
	 VDAdfabgZ3Zam9ix3UkoviPpz6LytlLeNDcoHBb/gQuAzbNACiXpwB0XQ0tSdRhteycqF
	 yvjpBJSaU28L21lF6BjL5kE40tzDV6rf8VMkpMceFbnqh6NN+5YKrA2jClYmm6MheGpCG
	 PyDS7bTEMsBMyvHACUkUl/HNaXSXx+oOBqkOwDGg6YGYsfgikVJ90pnFmEN5W01N2kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
	b=5D0qLPsANoRTeboF9MROXlXh9cFOXhnlo3PjV/feq6FIwSzBPqKMa3H/W9D2Kn8ONkpo
	 p2wrzCd9QJqGXRctg3WTBrTdAHB/jtk6YzVqKu/AFrVCiJqCYF2eG6CWV6X3Pljr7uNaO
	 B2CvH4jqLXaZe/5tNCz09z9quqCrHU1alspf9BKnp/i4ASme90J3ldAd5MO8s4we671rE
	 BuVVdcORVDHz4JUpVjnW3AKwlX5PyLqCUlWjEo/DlizV/Vaijz9WZ2AInoDhxSl/Z3om0
	 6ATO8JzRu1Dw4kM/wvJWj72vc66qQDFqhKnjxsWPj7/aD4OVFm5Jx1CPpkHUrXrz08w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPc1ne5H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9356E606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 16:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9356E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPc1ne5H
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15e363f36so4793439f8f.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 08:36:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798821367; cv=none;
        d=google.com; s=arc-20260327;
        b=i3ry9Wf4kN5x94vEVB9+afn2OLVcKkYbIbN4aS75qpCAcMkvk32tmW270jXeC6qoTH
         E5pzlTtdW92hHJb6hVfaGlpjDX5JQYK0DwLlTZ8fLyGMSNKo3gxXtgldL+G/8ABYBc5t
         7ebUKBaTC3LMr7W7ylpfQOaN8+BuOipfyepB/wgQesIeYdfEoHPD2vniMPtKi+hZa7s3
         PsnrtMj4d2321ehKignOuBFqEtqBl0xjlfU56hw7fjKxVoKatc+gDrA3yIPbl7zRZBIS
         AkEg3QXHhx12sclwmxukQCfLwK3SJLedR0icY9pzLxbb+G4ZWZ4/NsBr7JY4JzAsYKLt
         ko7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        fh=UolTkxfr+if0brjfyQODA6VkoBWiiU4f3L64vreH1Uo=;
        b=RXzDsl6xIEVe1TcKJN4zLae0CQlxjua8aZBGZOoib/0WqmyS4CJuEuK6g2kITxhHrL
         kckEcPZruNPymTZ4LrAVPjZGvRLa71Va0rjkmEYYLElx3vJSlGMwU6PXDo4owl2UecJr
         gXWPHL/p58fgCj6PVvuHfK2Io8L6YdIG6xtEVe7Uo34t0dljhvkZj4cHO6pahuYsO/3z
         W2ouyc2/OIZ1Li3GaADM9myGQv19T6Vd84W023SXuJu4fkU9ahkjG/TVXBrGp0/Bi6VT
         NY3Znv5KxXE+BBMSNAnj5gu+bcgO3vprMtc/AZHw87vecNRNgEztZlDEn/W6yedKLPwY
         46qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821367; x=1799426167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        b=fPc1ne5H8UyyxHx9CI0wjsm4Bv8sBydXXZhGIp/h/ne+0hhiIJtNck3P1CgZNGODDD
         6BzbfpAvTDQn6QdmTsjCN55D1GDX/Eb4t5wm0DQe3vTxCcaOySZBDkLX+O2IdGb7U2Pc
         UZAbMXr8lrJbUayoCWa1M9Vb005nCRnWeMQo6/M2aGx78jWW0231KTO6FlbXtyuTJIAw
         79/aPEJgCd9paC4MqlePi/z4B0YHBjL2/cAyYy8fIhgFPtGVHTHQfTglNmiN63KLBgSa
         7AsQvW0uR0B/q2wekp3DZ7Bc4b3pQHsYOmKetnh2PDzEr7mDvg+3DMOUAnDK72paeLN9
         xpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821367; x=1799426167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        b=BBTZ/H2k9YS/zNdjyqwq8+8xOxfUvDG8MvKnvtk3R/xRCXT+ZTvMsYZdSkTswfhTMi
         S1SN7YYu7kCr/yUV5Vup5UtulIZPHqyII0nVbTnykW3PyC++ujDstsnhYiL15C/vmWtp
         DXfyMJZ7Z55H3KFg7TxV0rVl/KLmOR2j/cCBmE/R+LBzyh8WnhQhPfjK76uNF5iOqZv9
         oX2GaEo5vtQcpAKs9QJ+Bwbv7oL7BkNSPea1NKk164kauSwnru1obEenZkqYOnHSWtX4
         65pY1M5JAWxfkSPm+ZS5BzBbIEV0qs1flDaZUYBMgBrNEkOFQi9MVuKoZkKf67hrDj8k
         yyOg==
X-Forwarded-Encrypted: i=1; AL+hErF0JrQBBwV0PYjHAs6fMyOBke/iIya4MyHDi2NiIxohkjgV924L1U/n5LScp9xenRRJpLs8INV9FT3O3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaot6p6hOUjur6YP81WALBBs3MKwObJM0I2f3ttT97i6uaDIOY
	L2Bj65Rk1wL5j3Eds9OTaxTMMA/exTH/KZwkpKsrpeybgtC5BTWdv9Cazt3YZg9uqMPPHkDMpUi
	GXDJB0upOZpoEhdbseU0gXnx68qAgtQE=
X-Gm-Gg: AZFdTZdd7B+sa5RNirxeGDzyEuRH+LyIeQ+kJu8JtGzEisX3WfwmeFxI6RW1GutPahh
	UDfAgSj06hORe6gxCfAQRcig1Xg/txDCRrfCY3RF7eFlVPFnIkKnQ9suf2i5bdQnn3cX1s7RsOC
	ZmBaey5zDOtgWzLvbfeMaMobZhWX34mVzFOCMIEZZBio8vIokObXKyz2FHBTOZK7RIJ6iCv13kI
	mORKJFMTo/lel5S8xEzWGzs5wPOAFx7JRSHFVzv7rfIDgwyGt14zfjdOhOs4SUbQHe7rcNwJg1F
	TKAILUHMVMgQUZmdgA4MXMsGYw2oZsTWDBzSalj9g00Kt2Lrj+OMEBbHB706L46OHzynfeuPrOR
	wrV+4KnF++nDSEydnu7sqnm9xPDmnQZ1VZACg/x36gCTAo/ngRV152JNj+AvrkkXor41ArvVFi2
	XK09LX44LltUvr7A==
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id
 ffacd0b85a97d-4f00dbfc839mr52293402f8f.23.1798821367069; Fri, 01 Jan 2027
 08:36:07 -0800 (PST)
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
Date: Fri, 1 Jan 2027 19:35:55 +0300
X-Gm-Features: Aa3M54pSFHxa5jkB1iVRhqWKt8Lu1pH5VSQ2nsKFxIUY9oF9uX_trtnBv2oZX4g
Message-ID: <CAAuFm2L-DeH51craUGuXjfgTkWHcGLJU2jw6aazsoXX8bufjEQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/1] ALSA: hda/conexant: Fix speaker and headphone
 routing on Huawei MateBook 16s
To: xiedada@xiedada.net, christophm30@gmail.com
Cc: tiwai@suse.com, perex@perex.cz, qbarabanov@gmail.com, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[In reply to https://lore.kernel.org/linux-sound/CAHB2gtTd7JCHWG3MCLe3KzoXz=
GapYXpXP57MBYKAxcjaWN0eQg@mail.gmail.com/
]

Hi Xie, hi Christoph,

Christoph M=C3=BCllner wrote:
> With a headphone plugged in, the user can still select the speaker,
> e.g. in the GNOME sound settings.
> UCM then mutes the headphone DAC 0x10 and unmutes the speaker DAC 0x11.
> If the routing follows the jack only, pin 0x16 stays connected to DAC 0x1=
0 and
> the speaker EAPD stays off, so I'd expect no sound at all.
> [...]
> Could you check what happens on your machine?

I can confirm this on a CREF-XX (BIOS 1.25, PCI SSID 19e5:3e5f, codec
SSID 19e5:3281).  With v5, selecting the speaker in the KDE sound
settings while a headphone is plugged in gives no sound from either
output.  The state at that point:

  Headphone Jack             on
  Headphone Playback Switch  off
  Speaker Playback Switch    on
  0x16 connection select     0x10
  0x17 EAPD                  0x0
  GPIO1                      low

Selecting the headphone again brings the sound back.  With Christoph's
v2 the speaker plays in the same case.

Everything else I tried with v5 works here: boot with and without a
headphone, plugging and unplugging it, playback after 30 seconds of
silence, and suspend/resume (s2idle) with and without a headphone.

Setup: Fedora 45, kernel 7.3.11, SOF driver, PipeWire 1.6.12.  I built
the 7.3.11 conexant driver as an out-of-tree module, with the MateBook 14
fixup (b57f5571a3e8) and v5 applied.

One more data point regarding the static connection list that Takashi
mentioned for v4: I have been using a local fixup that binds both pins
to DAC 0x10 with snd_hda_override_conn_list().  That works on this
machine, but it still has to switch GPIO1 and the speaker EAPD from a
jack callback, and it leaves a single output, so the speaker can't be
selected with a headphone plugged in either.

I did the listening tests myself.  The local fixup, the test script and
this mail were written with the help of an AI assistant (Claude).

Thanks,
Fatih
