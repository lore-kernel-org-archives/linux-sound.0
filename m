Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938156;
	b=pk44gWip04AxekOc0ZE5thZZcwfXaOyjWP/0oxteILG+irQBrA98UrU8wHPPXgrzF8+W
	 Y0IkTMoC1Dcfj1ielZ2U2zbmJt5IAf6/HoqxG7xx+G2hLGvKSMqSf6RL0rOG94FG9BhpY
	 iDMoLIadkf9WjiiStJIgF9pUqQSOP3djYjfRYyqLpT9crJXv5cxFq9ZqOCE9lDjrh5Nhu
	 Go9cc1P/CALy1f+XgfZ7lA7+1mqT5IQ+Jf7+jddH8WWcPhfRktncGHPDw1DmJ63dtd09o
	 otNmPXbhptDzzor1iXG1NuFU0/WlBMVyliEg9Hi5J1ZyP2r4LkHIaR6tX1bF6+EKzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
	b=IFwD1sCnQOJhOu9dn3pLIRLpQD0QUGEtoa7KP8e+MY7Jo0gJ4i5hF7PDsTLs5oNj0app
	 vXJl8Z4nddcahI3gqLtBL50ibticm4szUVcEkm6O7SM3QbNDwkrfs4Sv1oePoKVzTNxad
	 2faQ7F1jCYHmvbiTvU2HKGut/hNnSU0mJVJswYeKUNgTpTpXd8B5+xCSDnWK4J0xgc5W0
	 Rcc/BdYRX0yoMZlNXMkX44bVEQgs/SikfGUAB9H+j9QTAlFMRWSm+fBTfGQSC1pCtaEm3
	 ypFbC/aEORnSzxgg3/5JkYdEFSoXv1Kuz7F+gpof3pgUgGU4vmwcnBvfGp9aBdDaXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI0YNnio;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5872D606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5872D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YI0YNnio
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so73803025e9.1
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 23:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938154; x=1796542954; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
        b=YI0YNnioJQBrQw5IMZMrQYbMPy19SU8LGELePx06iNtCBMD10+v/9OOaFLOo9hhgYf
         85qYzYGBe1zxI8ewgoT2C2fEgGMfWDY5WP8IoK3RixKSkGZHWe0nwYz9rFl0H9CJSkEQ
         Z+CteZBNrz8Dq7WwK4nJxlfWnBbQOh3N8mEXv92hLoIOrfjJbVC3igJQgE2nsxT+UFcG
         z2WQcRe9eThkeXVCR/KEfutQ9ZIQAua9EVu3HWWidmROsnwj9w+zjr7CUT5ojPKYyjDd
         fCzOgRnNl/1G18KvNFokbZPVWbDLowo2nKXaJ2FQvVs++Tgikgh2Q0tW9cjAVA8cBtBN
         YE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938154; x=1796542954;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P07G1z1tkFzhDR5L4pxDm6jcpa8LGpXX11IYq03AOcs=;
        b=rBzwEXURw/d6AR2MDB6kuT1l2KeJQ+uYuPQHgAwnfnf5rU8cTl9iZTxH9eSsZqh3Gt
         yWdHHHz7SkjAp+9vUoOXq6q2giV5+Y1A7Yf6smYj6LT0yburEnla2ZfQ2R4pPDPPbAC+
         igNg43gMw+g17R65icsSb0QWZvRmZ8PE6r7ga2HBvNXDOmIlpUzN0SEeAs/hmf8Z4we7
         sIpx7nygZWFZCBo0s3VQGefqInfF0XV3Q+S9XDijyC77QHDvmiuFhLZ0Wj4p9eym5iDB
         0SN7MU+q7cQPGisePjThePs/Xb/x1nIgJTG5O9H8ICo1NaEhm9g65qpXnjSJccLD8w11
         pG2A==
X-Forwarded-Encrypted: i=1; AL+hErFarLmxf9LsN+9lxxx4+/RiWX/uhabF3B2iG6O4rn1ONoAZgzQFxkKskyjmAC6B9MWpLjKSyoXsCOhYGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9AaN5S/aWUmMz3SAu9d8AJURNmHZV2Vw/aAGaUPAlAtP2Mufu5
	YhJPupgrYOZScXIi5ZvBhdEJn3jq0ivPOhqYcLRoMVI7+diwDXhpXopD
X-Gm-Gg: AZFdTZfOu1maE8sEau/QtWE+HX1HCL7iyX2IGiqSawMFaDasaKP8zGElUzCLeIzqmXH
	lnL4brf/3wGlJ0zr+wArxe/8YNI7brokd/HDLty366Z/1ZSZzIdxbLTxMbxQImsCxIFtFPPPFUa
	NN2NyRT173BnIh+E3GNjyv9aPZaR4B6LI3Wgd05DPfDPiH/18Way+QTieaWY/JHi7EzCLqxWbUj
	sTmEEo5+SUyhCRcTuItZRezBGOz+5sxtIs30zbVzUoV1efVEZyDs+JnVCcHqgPzY43PsegUS5aM
	lQvbp07fkKO4FBWyan/nF4n99+20L1nJbHlG9zC0zsmvluCGCgV1OjW2ju1o9HnRCahjq3xTzJ/
	5y6LyPQ6rldFLkhu7hElA/So+F+6l02dvEoqjbUb8DzMauoi65gjQjD+mqiJPEv5toGv0JCqgHK
	ZrC443IEPntEZYkiOKKOIoCvuLbVfRyQNGLIGbNZtNxvReSVfDIv+wQZpHT9Ek7QRSCBBiRJ3ey
	9/HGufDrMHZ/thQrG1hxxhxW9GLJLCHNruYPb/sBRZrtyHfcCKxuxPP+DZTSEJP/xkicQLCmy2K
	vBFcqf/umLx4dih+8DU0Povd0dzJDSoRdkqQRY4FCdlQQNO+dZomG5SJg5Oqc5v/kjEPZmty
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr632400085e9.15.1795938153546;
        Sat, 28 Nov 2026 23:42:33 -0800 (PST)
Received: from [192.168.0.220] ([84.117.81.82])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067846esm603097255e9.4.2026.11.28.23.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:42:33 -0800 (PST)
Message-ID: <3da13e9348af47870f86739ce97dcb13fc2334e4.camel@gmail.com>
Subject: Re: [PATCH 0/8] ALSA: hda: Add AW88399 HDA side codec driver for
 Lenovo Legion
From: "l4b.bogdan.barbu@gmail.com" <l4b.bogdan.barbu@gmail.com>
To: Thomas <cyberfix@gmx.net>, Takashi Iwai <tiwai@suse.de>, Mark Brown
	 <broonie@kernel.org>
Cc: Marco Giunta <marco_giunta@outlook.it>, tiwai@suse.com, perex@perex.cz, 
	lgirdwood@gmail.com, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, 	rafael@kernel.org, lenb@kernel.org,
 hansg@kernel.org, 	ilpo.jarvinen@linux.intel.com,
 linux-acpi@vger.kernel.org, 	platform-driver-x86@vger.kernel.org,
 wangweidong.a@awinic.com, 	nadim@symbolic.software, imitoy@imitoy.top,
 munzirtaha@gmail.com, 	yakov.till@gmail.com
Date: Sun, 29 Nov 2026 09:42:31 +0200
In-Reply-To: <204bfdd7-04c7-4fa7-8626-0fe5f5c0e757@gmx.net>
References: 
	<DS7PR19MB77247D9AD698CF0FF37DB58BFCC62@DS7PR19MB7724.namprd19.prod.outlook.com>
	 <06572961-d2c6-4de5-9102-2b5fc6d5ef5d@sirena.org.uk>
	 <87se548s81.wl-tiwai@suse.de>
	 <204bfdd7-04c7-4fa7-8626-0fe5f5c0e757@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

I have the same laptop model and experienced the same issue. I would
like to confirm that this fix works for me. It should be considered for
upstream.

Cheers,
Bogdan

=C3=8En data de Jo, 30-07-2026 la 20:08 +0200, Thomas a scris:
>=20
> Hi,
>=20
> I found an additional Lenovo system that requires the existing
> > ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN|quirk.
>=20
> *System:*
>=20
> =C2=A0 * Product: Lenovo Legion 7 16AGP11
> =C2=A0 * Machine Type: 83Q8
> =C2=A0 * Codec: Realtek ALC287
> =C2=A0 * Codec Subsystem ID: 17aa:3956
>=20
> *Problem:*
>=20
> The internal tweeters follow the master volume correctly, but the
> bass
> speakers (woofers) remain almost at full volume even at very low
> volume
> settings (e.g. 5%).
>=20
> This matches the behavior that the
> > ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN|fixup was introduced to
> > correct
> on other Lenovo systems.
>=20
> Without the fixup:
>=20
> =C2=A0 * Tweeters are volume-controlled correctly.
> =C2=A0 * Woofers are already loud at very low volume settings.
>=20
> With
>=20
> > options snd-hda-intel model=3D,,alc287-yoga9-bass-spk-pin|
>=20
> the problem disappears completely:
>=20
> =C2=A0 * Tweeters and woofers track the volume control together.
> =C2=A0 * Bass volume scales correctly across the complete volume range.
>=20
> The system contains multiple HDA controllers, therefore the model
> parameter must be applied to the third controller (|,,|).
>=20
> It looks like adding the following quirk is sufficient:
>=20
> > diff --git a/sound/hda/codecs/realtek/alc269.c=20
> b/sound/hda/codecs/realtek/alc269.c @@ + HDA_CODEC_QUIRK(0x17aa,
> 0x3956,=20
> + "Lenovo Legion 7 16AGP11", +
> ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),|
>=20
> For reference:
>=20
> > Codec: Realtek ALC287 Subsystem Id: 0x17aa3956 DMI Product: Legion
> > 7=20
> 16AGP11 Machine Type: 83Q8 Kernel: 7.1.3 Distribution: Debian sid|
>=20
> I have verified that the existing fixup completely resolves the
> speaker
> volume issue on this machine.
>=20
> Tested-by: Tom cyberfix@gmx.net
>=20
> Thanks,
> Tom
>=20
>=20
> On 7/27/26 15:41, Takashi Iwai wrote:
> > On Mon, 27 Jul 2026 13:57:06 +0200,
> > Mark Brown wrote:
> > > On Fri, Jul 17, 2026 at 03:25:02PM +0200, Marco Giunta wrote:
> > > > Several Lenovo Legion laptops (Pro 7i 16IAX10H, Y9000P IAX10,
> > > > Pro 7 16AFR10H, R9000P ADR10) use AWINIC AW88399 smart
> > > > amplifiers
> > > > to drive their bass woofers, connected via I2C as side codecs
> > > > to a Realtek ALC287 HDA codec.
> > > The following changes since commit
> > > 1590cf0329716306e948a8fc29f1d3ee87d3989f:
> > >=20
> > > =C2=A0=C2=A0 Linux 7.2-rc4 (2026-07-19 13:54:41 -0700)
> > >=20
> > > are available in the Git repository at:
> > >=20
> > > =C2=A0=C2=A0
> > > https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git
> > > =C2=A0tags/asoc-aw88339-lib
> > >=20
> > > for you to fetch changes up to
> > > 15c9fdb3c39d5073463ffa746cc64ad9682c875f:
> > >=20
> > > =C2=A0=C2=A0 ASoC: aw88399: add channel setter for HDA side codec (20=
26-07-
> > > 21 19:16:08 +0100)
> > >=20
> > > ----------------------------------------------------------------
> > > ASoC: Add AW88399 HDA side codec driver for Lenovo Legion
> > >=20
> > > In order to support AW88399 HDA side codec used on the Lenovo
> > > Legion we
> > > need updates to it's ASoC driver.
> > Pulled to for-next branch now.=C2=A0 Thanks.
> >=20
> >=20
> > Takashi
>=20
>=20
>=20
