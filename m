Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633431;
	b=iFdc5CbNcnI8DXHJjhLpCf0Oo6KZLemYNjjX1XSp7nwwsHYqAMmYvFZoPJAG/jQbnjlX
	 koJzFJnnNR1Tyh4eBsveqyCPpZc0c8+4UK2pIbgSA5iIocayLZigOd7ti1V86z5+YIdYT
	 a0YpXbCsP28wiqwneex4JNZ8yLhcUvL6v+aZp77zCzSSGoxnZ2eezKJllGLwvqtfYz+2T
	 upm7XogjagTtRXEAIGtr/j7oi9+rD9fGDKLX255t/zmh8OCW3Le7oMdAgHb1D6/lBEzEI
	 ECm0gHGeYQa7sZPlrMOUCTYqhz1ES5rL/6/BT5t+uESmODzAQIoycTxdvJTc+VOI5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:In-Reply-To:References:Subject:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
	b=Uj7j5sIOdTAMRiP1DXe4i4+5HSvBCIw1M1SBptdXhZTaS42N9fqiyfEhr1zffBP9Yskd
	 hI9JINLeqpe0JuEkckLDGcDgkKVBXjMKjAjSZPKJjbpfjBs/6Bc4ehxM2HW7yLHTGuDLz
	 47LjERf8SUXjjQ3h/cpPeuPmiU0YYEfwIiRqimdc7R+ZqKnZpLdjRRbKglOfqCHFveV7c
	 BQtx1lWNGWimmWZE68taWaLDpx5l8CUXDSFdJSug8o4CliFB9d5Pcyif7UwQ3uk57X5SC
	 AYV1DGOAiomL+4f5z740uA78KC52PDn6cmlCb7pcugSV6YiZiiLAlvE4xuOdOBaWMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJO3tI5Y;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC02606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 12:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC02606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJO3tI5Y
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso14175868c88.0
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 04:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633430; x=1799238230; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
        b=bJO3tI5YCqlkInykC+kVvrWXggNpTPXZaIQFdHRQJThFLCMTqSAJhY7thHm9yoKMhD
         aHHwD7aafn30mrCWytx0JJM7SUvPJyhqsE6nWNttkQl0DWkJXaSImUP2df4Xr/snaiTS
         GOmK1onW59Yfd0yIq/R4j1ei2Q/WGokrvaR8eHVgfBKH4v1Kp0rQ/tdkJSgMI32RIK28
         fF/GhLPI7jtYhNaTblJLLvuRF3eKhVkz6S5dKXnw9e+OgKBrtNXeAWodcLvUPb2Wd4yC
         hgu99yZRbOVoA35XaMebiXlJwGqYfzV3Ty6uZyNmiQdn5yRSYBHNxVCdr0XVncHd1jJp
         2Xvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633430; x=1799238230;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:subject:references:in-reply-to:message-id:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4wcW52NG2MIlNii+E3EkQPXEsNbG1sWv8UJ6z1wnu8=;
        b=1D+faB4I4JFplHMUfvFPZcoiEkaHzCyXNjuKgcyfkfaYMzxKBnAhdBopUExnPE5kmy
         rmrymHXb20yQDK0owAmsZtWSjcvIh03dYYft3Z2tAK3r9e171ONzbLDL6RHu1EShCfUK
         U/81e5I2N3ODqgf6Qrn8fb4Rz1bezo6CbhHnMjd3EYZkXBv2+P6BYYaBydhe08jOgqIM
         5JBHAV0WUqQsn8k0uCJfuHfbrHCxoumeLQBDcuogTslDKmd03nhwtDVnCQcYwX9JVZgI
         l5RBWz7ODdOlPsaxaoEiQnQRZe2kl6A3taubhEppuUGKj9lBWYmB5X9cYhIdZkai+iDD
         Zm1A==
X-Forwarded-Encrypted: i=1; AL+hErGwC+ZI9PsHqeZjHaGfkNVGGJRklRDQU12S0JK803fPueaA2PKszuOFWpjelPkr+QKcxzlkgxe9FrCVxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEaGjbsyA72c1GVOQZMpbPOk9bKvNPA/FJ+mIDfWlOy6Wo8zhP
	K91ZTrm8IRZrRJ5cVwmpwB3IUWMqdT4Lr25vegBs83hA4sDHCQ692iDX9ViOAHMCgb0=
X-Gm-Gg: AZFdTZcTjuvBCkpDili+ZcA1aHpUFgVvH2B0WaNajgozkg3pc7W8uHusNwh+sVMLMXi
	Egxy13bjE1wQevPhVNP1pDeCXHVl85kyF+5JT0CFh2hyj7xEDRoxQVQu/b7pHNsmYBdpMVaep6K
	YsrG645HZ1mkjFeho2rh1kgs27No9QaDQyiepXSM/BpaYSWVvspPhYNUv3IpxIMqLExHyHb9XQc
	2721Isqx8ElyVMi56lqCpDWJ1BUSpmGAqfKqJC78zgX0WxgzcJrIiA1+tF+LpFrfcW/wcptK40m
	9AkTRLCC8dnS5+Rk7TnYlb2l9EtZlzyNTchkKrcO0PT2HA5yzgbRWS96bbVTw2j4VdPQI2zNyCF
	MmNH0ZMqGvdaeU5gBAsRXoFfaOPBMUJRqoWZnnudY0SDvIWKn+/0UxjO7LDGBQL3AkfbCOANBT8
	BN3RGewpx5Pwx8BmzFzQBiecHuqKiLN9Rtge6jeYTgrnnNf/94dZwDYHDxfk6QUuzRlMIQaT/sI
	ATeV/O/vEoWDftZCBIbRoWqhfidEY8tQRBLOQArlGAs+8Qs/uF8coxwgyb1vJlteI0yQLOcZt4D
	AAa48nkafkUD6vRCPHeBtiwXloKzxMLaGKv8aoCXCn6VUYbgXq9W83pnBymOmTSlaXolrQd7d4w
	e0PB6AjtDqA6dV4XLsHEB2a/idFk1UafbMzMjynr/a/Y1SF6oBbUbMHFZdIjmY31zuOVATZwflq
	rmH54ffopTKGdWipGzkg==
X-Received: by 2002:a05:701a:814c:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1c9b7db2415mr25306673c88.24.1798633429874;
        Wed, 30 Dec 2026 04:23:49 -0800 (PST)
Received: from ?IPv6:2800:a4:a84:5900:acb0:2334:3afa:3647? ([2800:a4:a84:5900:acb0:2334:3afa:3647])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm95898787c88.15.2026.12.30.04.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:23:49 -0800 (PST)
Date: Wed, 30 Dec 2026 09:23:46 -0300
From: David Diaz Fernandez <davidiazfz@gmail.com>
To: Kailang <kailang@realtek.com>
Cc: "=?utf-8?Q?tiwai=40suse.com?=" <tiwai@suse.com>, 
 "=?utf-8?Q?perex=40perex.cz?=" <perex@perex.cz>, 
 "=?utf-8?Q?linux-sound=40vger.kernel.org?="
 <linux-sound@vger.kernel.org>, 
 "=?utf-8?Q?linux-kernel=40vger.kernel.org?="
 <linux-kernel@vger.kernel.org>
Message-ID: <00FB905D-8807-4C87-B716-00B9B5C52B8B@getmailspring.com>
In-Reply-To: <55f38b7e25fa44d593ffae542d8c9c80@realtek.com>
References: <55f38b7e25fa44d593ffae542d8c9c80@realtek.com>
Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
 x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
X-Mailer: Mailspring
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Kailang, the patch works.

I built snd-hda-codec-alc269 with it on 7.4.0-6-cachyos and loaded it
without my patch= workaround. I set COEF 0x0d back to 0xa02f before
loading it.

  COEF 0x0d before loading: 0xa02f
  COEF 0x0d after loading:  0xa023

  Speakers:              work
  Headphones:            work, no whine
  After suspend/resume:  speakers and headphones work

Tested-by: David Diaz Fernandez <davidiazfz@gmail.com>

Thanks,
David

On Dec 30 2026, at 4:04 am, Kailang <kailang@realtek.com> wrote:

> Here u r.
> 
> -----Original Message-----
> From: David Diaz Fernandez <davidiazfz@gmail.com> 
> Sent: Tuesday, December 29, 2026 9:45 PM
> To: Kailang <kailang@realtek.com>
> Cc: tiwai@suse.com; perex@perex.cz; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: Re: [BUG] ALSA: hda/realtek: No speaker output on HP Pavilion
> x360 14m-dh1xxx (ALC295, codec SSID 103c:866e)
> 
> 
> External mail : This email originated from outside the organization.
> Do not reply, click links, or open attachments unless you recognize
> the sender and know the content is safe.
> 
> 
> 
> Hi Kailang,
> 
> Thank you. 0x0d = 0xa023 works on this machine.
> 
> I tested it with COEF 0x07 left at its original value (0x0200):
> 
>  COEF 0x0d   Speakers
>  0xa02f      silent     (original value)
>  0xa023      work
> 
> The speakers also work after reloading snd_hda_intel with your verb in
> the patch file. The headphones work and are clean, with no whine.
> 
> I can test a kernel patch for codec SSID 103c:866e.
> 
> Thanks,
> David
> 
> On Dec 29 2026, at 4:02 am, Kailang <kailang@realtek.com> wrote:
> 
>> Hi David,
>> 
>> Could you test again with below verb?
>> 
>> [verb]
>>  0x20 0x500 0x0d
>>  0x20 0x400 0xa023
>> 
>> 0x0d : 0x3000  this value was wrong.
>> 
>> BR,
>> Kailang
> 
