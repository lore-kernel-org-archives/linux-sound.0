Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801281;
	b=Z75Au40mzCe69GYYUtWxXZfBXiPBa8KbIBgZqjtJ2wWDsG5pALfJ2getivDh5NrYzHFe
	 f3avgr2eoM1rIYIvPtnldHmrYBD+ZFF7cj+DUXxVk089Pb0GWyEn2Y2fHBszHBl5eM3E7
	 B+XJ2+A2jtq7z8hPHFDUGtputVPKsyEtmGAHNk7wMMt/veTwmrGGIM6+MrjwQcLhbVL4M
	 iqpXzCLKlHf5iXNxZePmaE0r10I+a9Zl8p8JaccY4iwA9wM7HgBzC/JGDQ5zMHZ+6Nl0F
	 wWpxkS5koOI22atq3TuuqmOgUREW9VUFV2V46DaPNegQ5QAmgpvDSxbuJlp3JHGhY/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
	b=avnbCwipSgZe0AjMsTzifXsXTrLPC641YmOGYxOh8f2ZuV0Qt6SwtM9jBGfOtzRvxmnG
	 KC/P+LBC+vdr9HdRCsTT/pWYRwvHS9il/ediLtdgt6TLSqaP0VFFTgceI+gaC8R60jzy0
	 4RFkI0VLmEaf+y5NVawX1i67SCw3FMV4oFlKSvp9I6wnPO/aKwKI+FMKM0WMzi0jvNpCe
	 D0wt5sLj2clFNBkLFLtngg7LaXxUSIL2WjCSG0NljQFd40JpgU8mJEoGK3O3xhHMgDxr5
	 IDPWf82SegOfWdKil2TounibRM7dTY1we/2VFbYJ2wrQR6Dd5htzNdRFatQIh7Jbgyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gx+Zj2WQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50474606A32F
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50474606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Gx+Zj2WQ
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681efff34e1so412208d50.3
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 13:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801279; cv=none;
        d=google.com; s=arc-20260327;
        b=arupLd1ltY8Si/pxAu0AeeZkFY70fqD8rlBiDXh6ihYPVExNDjKTR/gGA7t6h5SbX4
         EYdNpqoOvv0WXaN/lXjSVcztSQYBqDhVuqCniPCePXNx04wYEIBQXfh1bQHor+n+FBta
         JGkUrwmEiBTIAF+Quvn3EgTUlmPZUnb3BGvTcLzB7hcrsCLVcEyG9PS2bmRK5vNPB6zP
         BIkdO796+sbMdBZZo+sj8IgGsB/UF6TeCLWgWjLQGHpHBDHG3D+NUKEUtSp8tGyPIiMX
         4paRPqoNI2vi4cLzM9q9siSbMwvdRpJqwxODYUagPCPOvr96zBMJv0yxgf5lgf2LgdXE
         5jKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        fh=Y+C42+l7sN2dgUH8DoPaZ3yrIIbix2/McnHYedAegfg=;
        b=KmfNFA8diBMMAo5FjXyiAD5LQV3nJWVrqDYTQIAPXa4H2UdH+jrWhR1Gz3SY/PQ2NJ
         5O9opQkCXqomVlKLNkuyXEmCH4ix49WaUndUerZPkmYhO4q6DYp6GZXCkrDzX7VSin/M
         jnbquIPmQnUMxMCa90uV0t9RRwLT/eyArE8rzK4QG8pO2gwSO3fBr4dBPUx4sHGqqWIp
         l5mUFIvesMfi1VAHYC8WGJfI++1O+48MadvmzYPVq1TK73CeZkBisjp0+aZeE1ALPPC+
         YYINueDtx66FTkV7JNsDAIkSlv6+CXrdM4o5PpYkQGI3FybjPzuxVLtLKJFU5PEAgvJN
         XkAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801279; x=1798406079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=Gx+Zj2WQWM5n7UVP6tjFGWWlij1kJS57o7HhQPhb8OOI0U/1Mm5f0o3aVRJJMFoczW
         OEYGuBDUGHz2WerkR27/GiBPgbUMn+8PEbNGcfDJCDENjYuJ6V2vQLpHA6wWpcXdD4gg
         OH9Vw5CzZBWmrexT5qvtS1UTVYmTQr/OYR3ZwWBJt+2/GQ2pkmU4JM++V2Kua6QSln3z
         KF8Ve6GSmkJIKGfxJ3p5q4BM9ZNlko2aEhXgq/INi5jDutmSHSJTUBQja7Wq/tfpAoqr
         sUDDEteQlEZkpPxUbNKh7WtBsORCzinoZ9KfrMQD4icM5tD1oY9xFYHYPl2mPq2urD/9
         vJmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801279; x=1798406079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nj44+q++GLOQz1/wbshPAWo1Fy4duIuoRhimtJojPA4=;
        b=OeU/BCHK8olDipvE2V0uahXjzCptuzCIuCpf0mtfw7DlgVQSnfCMrZtfZ6uEGK1jR1
         38P17058nM9/Sjx6I1F7CCGOUNqYlWMfGvIbdTokeqLdoI7P2z7e9xYzv7HBxjKM6Ksa
         Io7mIo0cMdz8zo95J85PtkeVCIAFT7+BOYHajpeGZZ3XPavGzqnnUEk8N22RxTbX8JW5
         7CD7BKeaJxOfyQ+NApM8Qa5vKIm5ZzmcMeAMi7QEN/IGT/OrDx8kYYJNC5QdzRCi1bPv
         ATQFC0eSavDv/2ye4qUSCIO2utG2J2r+3SP5BaWgotXDWY44Tje+SOTxXpfDwmDBy94l
         0r3g==
X-Forwarded-Encrypted: i=1; AL+hErFdB6wtJCBvm4k7UN5TAwF8zFUJe2YAgBeBQauEMHXdtNmNVgHSHkHStO5w9VpchKuwPH0MAgGxo9NcPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsGC49ZEeWxJKZ8sfYoWfKhwZlAyvfLBUc02Kt4bzZOsuwXkQd
	h2bDesFrxe+g5sKrpAnAgYAUEYcdJ4lT6djoHcxOuE2+Nfaw2DJAV+qMkSSfyQoAt7tIX0P+NVA
	zc/rc2RO9fiacKVPcQquw4iyTrwRx7qU=
X-Gm-Gg: AZFdTZdG74S6f1ZS/5/Vc3OKX8cT1aBKeAAkYqf/KYx7YQpeu7UbAmWs6AEAtdP7C8B
	y5SZCyrZT+uER05yrjBInFj9laPAduFDqf4/4e28ut9m9qDnr/tLK26giCKmyf+1vGVW31NYerP
	b6hF4f9ZHY1IZpNlMH6kqwyVgcCbAToqO+/zKp/XjZb3GhBvdPjCfGY751f39MHmLxX9Fo2a88V
	Pvf3WRkwBOGqMbDCkMGRdw6fur2X1JcG/GcmZ9EUYEbXWi9z7idjcz1BFDgLAr6dGSINau+u8GN
	tCNC8dmfQko8l8mfb2XSxDDs6KD/GpZWidPfz9IKMhte1NWp+bVb3/pnnXd2Jfx7Wd+g3CJX7y+
	D2qFqnsFye+yQ9QicZ4GEcSHsRpFRdASp7EKSSlJ/xFZQMEBMmm65o+skptDiLR9ExWwyDCmZVW
	cvD1G8aqD9OOEfaZl5YX6O2dJkkWj/L834NXia
X-Received: by 2002:a05:690e:134f:b0:67b:ed25:6981 with SMTP id
 956f58d0204a3-681d9e6acc3mr1829651d50.77.1797801279277; Sun, 20 Dec 2026
 13:14:39 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:28 +0100
X-Gm-Features: Aa3M54p0YXmfV3Rr00YXiW1zFtFZkGkjZEURVx5T3QLSx1FlqBUTEtvSi77Ksqo
Message-ID: <CAFBinCARe+02EEow6vnpdCK3LKc3todJE=Zg6EHkFBk63Upj7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:53=E2=80=AFAM Valerio Setti <vsetti@baylibre.com=
> wrote:
>
> Following an offline discussion with Amlogic engineers, it turned out tha=
t
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
>
> Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
