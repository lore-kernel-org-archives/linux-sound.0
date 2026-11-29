Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918230;
	b=W7saM2LtRg9WBrrUkSEaECtUO1Zuxfub6qcpDji2//M4gUiuc7fWv4E8/5VdBje2PBH0
	 cf/j5Z2kxd0R10Zqfr1KT53XrDuyGH9Vt/9pWmzm9u8tR3l7YjYGSNt/jhPHiAiVW3AMy
	 McEXt93NBkRkeg+M0cWBC5Oit7diAbIHC68MYLi6hfGiNGuWk+LqiXGOw37K5bLGlVIOu
	 Cgp0gN6cEmNeT6mAPewzTONiVkXOjQ9EFtRUUynoBN+AjM9iRL15v39T8pP3AsPM2b5zk
	 HS0gWR6apaeFvaGjCjyapKOoWMaHlw+AsIIsNc+qGBU2VhTylebLkb/eT7a08QLPw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Gg8sE0N1y75nckXKA1H8TwFxGEv/P7ejgSKFRYF9Tiw=;
	b=iKD1hH4NlpY0etIuUairufH6LOttAwWuarjIlpdN7L38RqUlEeONDVv43DgJLJdgV55N
	 TujosXp7dY7zMDBOQEA8Sp3yWYk2RnmhqrpTIF+LQWi8uz7atigUNtH27mLmE543jAeTq
	 uD6lrImVIIiLnWvPXBQxKH1/ufOZV9t1qJtkHgez7C7935rID+TqQ2lmLdYBgQj6kY12Y
	 IbELFv1DHAlNO3fZYQ0YKDpXkvW2ofqwhCxNjjCaNBEhBG7SY0Pgs8wpnTOvTE8nr5I2/
	 xtJG4n9pqkRCyBJgun3iN1a/Sm1kYb3vsZtnrhlyON3h7mZNP5vpWbviVt3Eoo4Iw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nuhwd0XH;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D5E606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 02:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D5E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nuhwd0XH
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so779194185a.0
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 18:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795918229; x=1796523029; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gg8sE0N1y75nckXKA1H8TwFxGEv/P7ejgSKFRYF9Tiw=;
        b=nuhwd0XHKUA1YKOFTnB5w2M067XkqMdhueh3lO0OqjK/puMIae0XwCrqn8SGiyNByc
         oAQYMEDCZfZpW9+tFNPS4TSisYRl7NGlThDxaygYBRdtQFQU0sAPosap3M/2aMjVefI/
         dZViI4y8V4VJcHDDcIAlFXMyJ2kBA3Y6P0d2xUA4V0f1p1IFAWRcepVWuCi2fIZTYBiW
         BKO20laeFA9TvPAO29QO6D7cBwEy319xtxh/JP2IlXg4IHWsUbAhVx6vKoLaICzp/Gkb
         fwSKMmg//ncxa1cE4yukvnA09oY3HX/WLfY/z3ZHEXh/uLw4f9qPqP58YCHpNZ2Y9mvK
         hWxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795918229; x=1796523029;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gg8sE0N1y75nckXKA1H8TwFxGEv/P7ejgSKFRYF9Tiw=;
        b=caCRce4BwCR3KvtiSgpMFzuyjSNr41cty9hzGZNzATzxM0f4oD0WCuhevrKV5cYilP
         y4uWej9wczvdaJnUyEMOioGspcpn1oDHocajix9Fx74z1DtLfuwJ97RavPF8kRFMOiVE
         Nj12r4PwXWL9lbi3q5ls6jh7Q63dmZ6XxovZ2brOUCh11BkV8Oilh597cp7VWg4x3xpJ
         S239Pozk2UnusC7WuFQnTZhxIlpY52GiJCH+6D8JW+Fh3jW8NgwsQ8g98BOiLpib6sy2
         7auIJ6onvmeesTWslfOVg314XlvgJQWPH/gGG881ov3RFC+ILXebC0ROZQpKPKiS7Pdj
         EqdQ==
X-Forwarded-Encrypted: i=1; AL+hErHSN3H2fpp//rta1i7uSGkIAO0cZLE9Z1dWybHM+8QzpEFVGdKCkypSEzfbp7wK9ummgdmBdfuiESud1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Dirfe+V2If9numc6FUTKX/Pa1HCqd9wxipz38qoPPvtLercKA
	2XmSxVbmdXUc9nR9swT6P21+O+MWG3zM9pbOS1b9yV4ow00nKSN52H0fHs7PubR0MsyI2P+LSzP
	synknF/Q=
X-Gm-Gg: AZFdTZe2pwExzqXZLy6va3MUk6yxHL61kWCEOAygWxfyguCS/2SI3smdSf5ErKMhkRd
	UoySC5I6fJ9cegGMUq37R6kk/3fftm1hV8zKNoz/GTd4djYQaamaMPkGUjTqLFNG9GdP7l0p7HH
	esJoI4l/UCtfycHq6tuH/xqBGyTTEaANgolL0XbZSh0aZvTZ5b9KU0hw+NAWAZqstGeHhr616eB
	C0vAtT8BUcGbEsqSg6I9X63evm5a3l3c42lLPWaeShscRJfqxPIW6c7EiPQJ+WrvOVbxkhMcsIp
	oPWRs6ViMA5evjHHOxtjs86PHHFwQFFtx92SlLu6eYI+NcYDFDhAVLBunvL6DuBe6UzOMETCeUH
	RJMQXpMh1MjmDrurT5ggp9Fro4xRrY7vo165aiOUTU1CtThuLlkfOTu7+yHHwLbPViVE9O+Uwso
	XpsVXwgLUXiWx1QFhkRn+dSxmuLQJTjkjDx2a3uQukc1Nous/XkolbkysIGulZ5XrBsBWhXLfkn
	NJeHsWaMKlTTQCUeWWK4Tq/Yf4jKHcTwNUqkahKEmFR19MLdHohMJaAbhRJ1UDbFBJcu7M0Lt1c
	3KZhSVrLyCjZQiY3JcRxRj8Xs4BTq3X8t5TC2Xz6M8flGz4d+FW1rjMWb8kk6w==
X-Received: by 2002:a05:620a:2728:b0:93e:fc4e:c490 with SMTP id af79cd13be357-949ba9c721emr5339416685a.15.1795918228646;
        Sat, 28 Nov 2026 18:10:28 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3c2abesm2187546485a.26.2026.11.28.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:10:28 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Michael Coppola <m18coppola@gmail.com>, Baojun Xu <baojun.xu@ti.com>, Mark Brown <broonie@kernel.org>
Cc: Matthew Schwartz <matthew.schwartz@linux.dev>, Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, Niranjan H Y <niranjanhy@ti.com>, Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
In-Reply-To: <CANWVVqiK1i8aduXKxEihCUNhNgw=OsPEP1MNAzpRpKhvgqa7og@mail.gmail.com>
References: <CANWVVqiK1i8aduXKxEihCUNhNgw=OsPEP1MNAzpRpKhvgqa7og@mail.gmail.com>
Subject: Re: [BUG] ASoC: tas2783-sdw: 3-field vs 4-field firmware filename mismatch on HP OmniBook (8EA1-8EA8, etc.)
Date: Sat, 28 Nov 2026 21:03:57 -0500
Message-ID: <179591783778.39.11436211495652753233@rizvi.nu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Michael, Baojun, Mark, Matthew, and all,

Corroborating this on an HP OmniBook X Flip Laptop 16-cc0xxx (board
HP 8EA2, BIOS Insyde F.07, AMD SoundWire link 0, TAS2783 UIDs 0x9 and
0xC, Linux 7.2.15 / linux-firmware 20260916):

- Just like 8EA4, linux-firmware ships both
  ti/audio/tas2783/8EA2-{0,1}-0-0x{9,C}.bin and the top-level symlinks
  8EA2-{0,1}-0-0x{9,C}.bin, while 7.2.15 still requests
  8EA2-0-0x{9,C}.bin.
- On this 8EA2 unit,
  /sys/firmware/efi/efivars/HPSpeakerID-c49593a4-d099-419b-a2c3-67e980e61d1e
  holds 5 bytes: 06 00 00 00 31 (4-byte efivarfs attrs 0x00000006 +
  1-byte ASCII '1' = FG speaker variant, distinct from '0' = Sable).
  So falling back to spkid 0 would load the wrong speaker tuning on
  units with HPSpeakerID='1'.

Also flagging a related commit already applied in broonie/sound.git
for-7.5: Matthew Schwartz's commit 9d28c97118d8 ("ASoC: tas2783-sdw:
use the BIOS speaker ID in the firmware name", from [PATCH v3 3/4]
<20261104225803.1574849-4-matthew.schwartz@linux.dev>), which adds
4-field firmware lookup using ASUS's 4-byte u32 SPEAKER_ID EFI variable
with fallback to the existing 3-field names.

Extending that helper in for-7.5 to also check HP's HPSpeakerID
(EFI_GUID(0xc49593a4, 0xd099, 0x419b, 0xa2, 0xc3, 0x67, 0xe9, 0x80,
0xe6, 0x1d, 0x1e), 1-byte ASCII '0'..'9' decoded as data[0] - '0')
would cover 8EA1, 8EA2, and 8EA4-8EA8 cleanly on top of 9d28c97118d8.

If Michael (or anyone) sends an incremental patch against for-7.5, I
would be glad to test it on this HP 8EA2 laptop and provide a
Tested-by.

Thanks,
Shan Rizvi
