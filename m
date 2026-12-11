Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001542;
	b=aTtFwxpd25GB3oWy54b+NcBEthNNyQgt9IwVdnaLjErewrKpeMJw+Ma5kG/zxmDodZkz
	 N7DTNLu+xqCuCJK/HFC6sAd7QvjqhVVO2vqAxDBtLu+z27GFKbDfzv0Gw6V8W8xY2b2mG
	 397Uq8mybE2Go/lhLVk+kLWJcZejv8jc2Sm3L0xc2GdsDSvG/m0m/RHedJwvu9PDPsUxx
	 oBI+lhf9VKdULlqoy9uHi/Lj9ifwdN6SbrD9npCfh8cRtVdrftz6Leb9ZcFuktO1h6oAO
	 znGAQIdF/HxkKTjpibvYubsISAN9Z7SyZdxGk30/Omil8UufhmsqHpAKg7I8CniAZaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
	b=dpxCSJdl4CPff0mJPP4WIfhL5RjxACXHnCMv2N3nSjSXKhz7JG0v+eKVmNKxlu7wIITC
	 1WC1DRiO9wVyukBtQBOC8LyXxCVZrvionkBBlj0RHTvGoiRWMM7wt6IgeDHgHnwPOJddw
	 No03VxAv0sy1Hr0V0XGS+mMJvRrr4VNrs3+ZBCB4JzhMrFctWyJuv1IXgsGyaMUIZzNm+
	 wpfbiu5ZMn1UtKnbvHlpHR2Zmegs/3rb4gj+mc0krjTzPhqqpL8sPWKDQOmCX0txRjD6D
	 NovfPfl7uNUdxvZN4HCvWkOvLI2DZnpXNoHj8UOMs61ROnlw3Qj/8qVy4pMI83vCxXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7875C606A327
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 15:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7875C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6Y9S3Be
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b10d24345dso9706427b3.3
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 07:05:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001541; cv=none;
        d=google.com; s=arc-20260327;
        b=s2eZlF9q6DbzzWhf01lpQskfauH3o2KnevCCfXB7tTyZtR5wBoON+h7ubcPmEX7Ay5
         kl34wpv+PYyCPyKnlSpBuTX99jdHyrU9wXqw8aH3KdiG/WOH4rSNQAqFo352qPwIAolA
         I8i1Bo1eNIOk2yOd0bf42FOgPXlY4Surf+KLYGhKqcFFxMlCnA/2LzSGryQfuxA3/bjT
         4yrSb0xRiR1kreVO1Fgnp7j1cbRj6schwfK9gw6yZDkVKYBjdMwM+4Kww5aBw7jJxOjN
         whsdDtVnVumx/Sn2kx0+szqH1PPoYyWG/RDBPL7kckPwNPepGqskNieAZLXAMoY1frGv
         h3tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        fh=cAiBki4trfsq7b49eL5OSH8B4MZhq4u4/74EKaTeCY4=;
        b=q8xsLd3jPFlI9Jigmx1zyx5iQBrcjyw7RlcrWAQPi5iAD8uxnNhigyAu2F8coDQm0s
         XMNaklNAKOrpo9K7UnrOgxleMdwQevBX8nl3rR+IrEZDXgQ6UcjnhfLtRbrUwXOO79dk
         WtlnY3ZEZC5JBU0GPPwb+c8SS06NRW8SUTtyEK9i1EAP5F6vSKS0mZ9CAZNybQHmNWRg
         rBPhoA+A+ZLsklxRyfcCAXFUhk8F05WWIXpjgLiIrInanqp2f6udhN0sPBNXzTjpdbI7
         GQRyGWXfmViEGJNEKLy4CKkFO0XqYNzaXwbzITkkDFX4LG67E6D8I6Q34zk3QXSl1gqa
         Y3gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001541; x=1797606341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=v6Y9S3Be0KXEITfAHZUo+Sjxe1N93ZS9Zm58XS6ku0Y+/0RvoY05b6rVrH2nKaEZBn
         09KofMv9kdvXwKHtmlLLVExOpM1EBgW0488h1hgk0kRvTKkmESGymaT+0b7RceuFEeRk
         +PpjsKPcbjcS7pNFX/O953H2NwJF/S7s8z2N9EwQvvUpGX80S6sEnqjWygDG6FbxOMiF
         ER36WngOYLoNARocVuEtO0Xo3gjB26ga82XMqyF+5G1/PiDiEHUj3D9NO0c+JX5QWiZd
         bpMzVF/JkVUS36LOT037NhfWppaFDrOLvm/dl/ys8YSo0Q2HnY4mYGwvezHEGUg2wncz
         iVgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001541; x=1797606341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRe874TrDvualEBDVqjM/dFClQRpeInC3tgjZ60ojB4=;
        b=JcD6w/x0S9Wqeb6Tr8KrsrIJgWvdi1Uol/YkXgUJAg+aLjPcM/L1sECkftlNEfYa5l
         htF5YPM7VnhCzmZGRmcqrrM8tj6SZd4INTseiZ7F11Y2IbCytAU4LuWxEj7a6ZWjscD3
         YH4oqHbaurAbBYvlcyaIhbwFKcEcTU9uvGkCEQpD6ZGi7uVRJQBbE246DATab3kWZxE4
         mzquwHjn/Kjzkii9Pl/1qQD5kGeag3nDH7j+64MdiSjPfn12g9QV35rRMV9tTsc8XgdM
         10gfyz4coZN8xHqkj+9Rje1js7nLjgW43HDpSXzxr4AlYKcHDGK/Tn5rNC3mmbmEjpnT
         JD5g==
X-Forwarded-Encrypted: i=1; AL+hErHH9C093Uuhp2TFYLJe2753EpWw2rK6QduxNMdEz45V4WV12ici1u930yKYmUtdLQIYrDQ2Ye9oqk534A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OoDgS6C8By6eHibuLAaq13SKJjcF1UjszhY+mrcdnoNI/rPd
	y5k2vo0QLis5C/jJ8opQ6aqM0qFB+QYPLYs5hgAbTXH5HOI2+S60x3lcEHcueTbHI39wVgIMvVq
	jIitcUlHqhXsWpJJ8s5J5Ceh9/WbIB7Y=
X-Gm-Gg: AZFdTZdritvD8+E99IKYfN1Xl81XyQ5Mbp4BXNf02TQKujAxGcMzsO5KruO/Snw+WFS
	sTcgL63dyyqNXZRsTRpfmEXOSNLZfVPiA0eQn+Wsc0cTG1gtGWqH7L/Z5OYPdkXHf7TjWXJ+KXC
	PY94I/EPi+OfIkwUM2+Xt3Gaq+dNStPT0TzCUXbXYxf6CCX40dVUrI1eHk6SZkiqQ9q6mt2Jscp
	2lWRgm1j7DUfd6GA8QfbEcyW8N2epGW1gHnJga4sFf2EuxMgRFbszkTJ7pKxv9xvt637UqNuZ3o
	8TSnLWfKZ72cBK7R30pZo6aoIsm2nefbUswkRSAbpwAsp9uwE2mwCXnru8Zfp+Gc/ruSU6Rajgv
	WbkRoUBg92xZtlBJm1cAQBS5r3FtisJfJvYJV59AqMBWnnwfoCpG94oVF9lTZX/Jh2uJS1V1cKI
	T3QQ6ygnhUvMfQ7c9bDeM=
X-Received: by 2002:a05:690c:3382:b0:8b5:6578:5c9f with SMTP id
 00721157ae682-8b75eb3cc03mr16555707b3.57.1797001541288; Fri, 11 Dec 2026
 07:05:41 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gsx1000-v2-0-0a0f20f1a2da@gmail.com> <CAJBC9hjKuQOrjg_+n8wd4MS91pmTVM8Ng+LLu2gA0OKaF05wFA@mail.gmail.com>
 <87mrqbyiow.wl-tiwai@suse.de>
In-Reply-To: <87mrqbyiow.wl-tiwai@suse.de>
From: =?UTF-8?B?0JDQvdC00YDQtdC5INCQ0LvQtdC60YHQsNC90LTRgNC+0LI=?= <aladex@gmail.com>
Date: Fri, 11 Dec 2026 16:05:29 +0100
X-Gm-Features: Aa3M54qqr-qVJAT9ot4b9_WlQYraoCaBvE69CfD5FpA5M8CVTYZxvHYdn68Yw7I
Message-ID: <CAJBC9hjixEVur5_robyzXgJ=K71v2YqoQs07RYb3Q74jefGvWg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/2] ALSA: usb-audio: Make the EPOS GSX 1000 v2
 volume ring work
To: Takashi Iwai <tiwai@suse.de>
Cc: tiwai@suse.com, perex@perex.cz, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026, Takashi Iwai wrote:
> If that improves the usability, it's acceptable.
> But, the lack of dB info without TLV is awful for user-space, no? How
> can user-space adjust the volume properly for a certain level?

Hi Takashi,

Thanks for looking at this. You're right about the cost: without the
TLV, user space can only set a percentage, not a given dB level.

I left it out because this device has its own volume display, which
shows the position on the Windows volume scale. Without the TLV,
PipeWire and PulseAudio map their volume linearly to the control, so
50% on the desktop is 50 on the device, as on Windows. With a correct
TLV they use their own cubic curve: 50% on the desktop becomes -18 dB,
which the device shows as 30, and turning the ring to 50 gives 67% on
the desktop. The audio level would be right, but to the user the two
would look out of sync.

For this device I think matching numbers matter more than dB info, and
they would work out of the box. Would you accept it without the TLV,
with this explained in the commit message? If you still prefer to have
it, I can add a DB_RANGE TLV for the table and try to solve the display
mismatch in PipeWire instead.

Thanks,
Andrei
