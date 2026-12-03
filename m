Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288402;
	b=ySbFZP1L/8P3Mz4CGMODS4PY88iwUfXgwMJT7I1XVnfi0pLLYjP4Am/UM8l1juHDhrYw
	 REVox0CgUEEy3f7cUHX78T5cOqqALF5axSmBgfy9rDZxCQV39qIqOxN/JmxZg4PsJLbTk
	 YF4xDUWf2/cXCDtHpFLXRzdIJFMX6pBuETkfhkci+LNjow/aMr9DAIWYzFbohlspKby/5
	 F2EehfBw/UQFWwIQoKrpkEWvB2uV/O6fYIRnHBsBAHUM9eQzHiop3Opb/RntwFq5ctn0G
	 hf19LeVDuh6Lwy5WvtcjHHA3FhtnCqXXG/h68CAb9e+YmF03xupSh7qnZSZPEVn3bVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
	b=1tjS3qdWcf0n0uCCb4XRRRDowYPSS2OQbX+p3y52yQOjHLkxS/NvQHo2blPfWSrOOmSn
	 kfhDX/bScc69Srgz+t3MlVDmnRnwYUSDt5UGegAEFFEcGZqc0IduM7bwHHp0tdV3A42dq
	 QHP+eUaXHSsNtcxTJqYiUj1a1IvD8uVLZoCm9jkJNA9q7p8saTUExrNsmrYAcboI3KUbB
	 PK/MGdGiKT//EMcAbm6bYjHQ7DLnKa6iOkOwLottSOXPnr7LiNJIJfGPNoTEpMfKtcrA6
	 80imvIaH9BfOm+mi1lHwt5ZQwBNlsFMM2GSTaiHcETnD8BZRT7f1cSdfhKSSjwRqEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12388606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12388606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NgUSHqUw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso131074945e9.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796288400; x=1796893200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=NgUSHqUwjP6PJ+J1h5QT5YkAFfP3EO2zJjkCfruoyfVyof3kEdqQAROmyPfiLaEEJs
         WX7x1R3hpQwKOiq8p6A5c/bB5hireXHMUhldDZV/peCrWx0iipSO4f2yrH+seN6eXGjK
         hBWpP95CRinrJOdlsbZluJNFW0cM9jxCKtxdK0Ok8chGSGXPh6oq+5CuxlBXJNy8ritE
         Qi26sArJa23xvSf9v/OBvFvOvofapXR36+BIvDH9TqoZipR69QWOl7bMOPEJh7EHiZ/W
         4quRaCgmDxccbaQW1frJzkcI02XQoDfk34qXL0SV1hFRqdDXZB7/p0Sd2dPvlQe+W7d8
         aeNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288400; x=1796893200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRd6wXEYw0TZ14RnkCICnMJfB4WzBYG4VRipuZPONdE=;
        b=rUtTAqhzGfYrvNrbkeyPJcmCedOiXJmFUopDCcwgfzLwXylvxhxiHJ7n1L0G6fiNGs
         7VSXf3r7GCMfk8Xsb9ZULwn1C/5UnLcaByc58z/xRxVQ3AJwFjjYbdh7QaMClt9uS6/Z
         HumNapZT9iLwG3BDiYeLanr85bOiGQ5EtIVmz3TUSgCDzivvUcyhLNJ/0X6PlJmjZgoP
         fAEEfoEU5DSIP1pjsI+lgfcvhNNyM8K0mX3OJRJ6Y6rZrEcIhlLyb1atTxjfvD0dwftf
         XTYGBtPJKCvHwatjnQUMVDyiRaVPkcMjFCbbeK71WOcT2EKAH2iYbQUi2fKO0jawJAIU
         jxyA==
X-Forwarded-Encrypted: i=1; AL+hErEMCCgXSLfXJHbiUtqeLuQMpjUg81QPxWeFl28WkbwJhvljWBtff8hZXJ7Qb9j5HdjisQ5osTb2BPzTPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5zWjiuzSSQR/hrg3ZMtad4ts5Iwfz3utfAgPEdjS0WoOhO3FA
	YmluBQXXpYxzwJGSUmpYL+hSi4KRvsRWWNn1KDWxItRlC4uXBLrk5ljIRoOxZ6Q248QxmjJ++mc
	dzuuy
X-Gm-Gg: AZFdTZet6VKOE70R9avNG2zB06u8rnochtLz6Oasm62lWocNiPAxB0rqWoCJ2RAjikD
	EQGEChu7uUZhCYytmW5+dWnsA5i69MZ/mXp7YgW7Pgf+5ijy3peLhD9wUtnpmh8+iVUP6/EnhJT
	qPGouTtgFGRRLJ58hU04b6stjNu5JbC4eZ9zDB47JkT73HHeQ5yNtrBgackVF282oZQHZTg1xtg
	FKXf1czTi2E6KfdWvq56H4xBkQzv5kkHBoJLzkXDJuTuW7rWC7KszXgMINnTdkhYGXczFvoaRk1
	KQjX/tvE/8oFxaNOSLrYAYFThEaqi/U77AqvSQWzSz71tTgIZeOqjGi+TT5oGKn+lEjCq1hnk40
	mYefrfDw9lB4DUL96n91LyIykaWpqFrx9SfHaT0nEGfBO10+Gl0ShSwFhONJCvuOPEXS+k8wuk8
	QCtQi7CrVJeTwZZkjNaUKYXvey4UajIDO6ElFhJpBdimxn6fLxq+khtMuWMdLQz75gHUayzt3AD
	QAygxy+kcRXPLglyd1aOAG82aTWklurImo31erGtMomYCD2TKKm8bjZEK0Yay2V75VlnfOfIZS4
	MKQYWXriVOH8WM7+o+Zk5+vVHjMLNMfI+o5dElHlbBcb0n5/Vbzbeios1KG3BKFWFlMxIoMALg7
	9l6dBPm0fLISEbw==
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr970131025e9.9.1796288400499;
        Thu, 03 Dec 2026 01:00:00 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906817ccsm759262605e9.5.2026.12.03.00.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:59:59 -0800 (PST)
Date: Thu, 3 Dec 2026 09:59:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Len Brown <lenb@kernel.org>, 
	Kevin Cuperus <cuperus.kevin@hotmail.com>, linux-sound@vger.kernel.org, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
Message-ID: <axEu8-RkhrRPpBvR@monoceros>
References: <20261202031233.171555-1-linux@slensky.com>
 <20261202031233.171555-4-linux@slensky.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ennfmtpzdf3x5rrz"
Content-Disposition: inline
In-Reply-To: <20261202031233.171555-4-linux@slensky.com>


--ennfmtpzdf3x5rrz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] ALSA: hda: Add MAX98390 side codec driver
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 10:12:32PM -0500, Stephan Lensky wrote:
> diff --git a/sound/hda/codecs/side-codecs/max98390_hda_i2c.c b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> new file mode 100644
> index 000000000000..c628d0c4ab9c
> --- /dev/null
> +++ b/sound/hda/codecs/side-codecs/max98390_hda_i2c.c
> @@ -0,0 +1,80 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// MAX98390 HDA I2C driver
> +//
> +
> +#include <linux/i2c.h>
> +#include <linux/kstrtox.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h> as I'm working on
removing that header. <linux/i2c.h> already provides i2c_device_id and
acpi_device_id so you can just drop it.

Best regards
Uwe

--ennfmtpzdf3x5rrz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRL4kACgkQj4D7WH0S
/k58+wf/UBSkD+X1UODc6+na7h/75DhFChYtxqm6gUvJ1B/d0LGM3e2VKOCMmDZ4
+syclQ8co1XdyEexWcp0NIcdt1RXCOpevhD2pF2nOoH1NAmP/ArrKbrrKlcM6j0N
UFFo4bsUeb0BoC50s0oXFjqx0yDRIsdYlpwHQI7R9f6ULCnmihvC5MarJQ+Ofh2w
JoTqjpK/Q9vSURlzgquroXB2eGmPW8VMGrlWB8Q406O0mpCwEuB0ucH+b6eCoTpk
1Uuk7VqK5wRr61J7dzLjyB4rvVJ8iZP+iPD2yTixzOqlNnca3oiXOsyvTKlem6YZ
5Cet2S7YxtfReplOJqH5h6gszcSMJQ==
=5Egj
-----END PGP SIGNATURE-----

--ennfmtpzdf3x5rrz--
