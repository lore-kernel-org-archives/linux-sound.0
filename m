Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435590;
	b=49sdgS9qINvDlML/eybf/quxaH3hIGOU61mGIR3lb/ysbPdqWRaZB6URGdC6H4BnL3Ps
	 tr+UQ8bzuYpXy+pwAoqZ+DUu50m6LWICNwowwWs+wuqXApeCYbZH0KthCcDbbTWAWS4TG
	 rUIR5ueM2eG/0Kf+YWYJHtYHEiSMVVhHEb9PAESHl58oUF1Dvht3fy98roc/J4Y7zs277
	 BVqT3vuLWY5lFSPcVkzhpjPZ5Jq2OKoM3kOmP9+CMCceyQ6mLqJ9rSWkTQglG92811o2x
	 Ri/1KWaL+rJEg7gYsjZ9A+qtrpVKEZKyZXV+yxwNf1AwH0NbhcYvq9eY2I3r+Y/aJDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
	b=ZM+FP4qMkxzkMgknmuw+EoFz1TniwigTz9oQZ7pyOeX97sZUYSpKz+v45feskip32Rg5
	 lCB/3gTsR8xircHqG+ERsa7SY5mpgw8ob3DNBaB9gHog3UqbOysTPbxyb66Lt8hj3RTc3
	 fZVbQEFpU5Q/vn6/16Oh+g7nnL/mNI5xd6rVWxkd8J9fSSdGfEcjR2OIwKkb2VSHUf98S
	 75EMifa3Zz2GrPginC4AceLzhyhdt4tIbbtp84SCvsdlo/RFFX/VODYGpSdhs/Bsz4n6T
	 EYd3nHdxb7bO98uGcNOWBVGXbv7jZ6ce9J5Y4aboGj4C45E0HVhYbdWHsLrovUY096Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTfNtZRi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A80606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTfNtZRi
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53664b4860bso20971791cf.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 07:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435589; cv=none;
        d=google.com; s=arc-20260327;
        b=h9ruJr4Y2UcuBwqL4DBDZmrG+ulfXqxKl3OJClKCt89cVdCtpGnAgzKmvy8GVA7qp4
         2FktQh6pfx2GyjHeCND+tc+IufBF0Te+3aRtwHy5+cyfcZP1vMWt64LRQ9HUTLqjQmK7
         LiujwZaOAm5I2bl9WfCU6ygdVHqlsgnBC6gyP/vgs4UKIf33igU8ZMFR06hMZ01pJpW/
         erVQFlm+2raUaBJGe3qTHn7/iz5QsHkCVl6oOqkVgTTAVY623jXCLa9Bx5xEvJGGc0Ql
         nAvsIbs2Fz4C5lu4blLkschShrOKI4DkDqbVX3MhbzJklMCSPK0uIbcm72m4lZ7My6Vt
         OLuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        fh=xvtsnQfPkYnUy2ERXnNZb3m7mmnz0QYdjEKFvK1HVbg=;
        b=BzjzRAYEB0DaVw1MrcjC/dTWcKa2S4eS+XVR5IfBEDn6rtyj5T9Z9sa0+x40rE+L4y
         wEE0rbR72AUAZC+JChpInI4r7a7KFOJbf5GUi0VDXAFEFcaDiwGMpzCHZsHCE6idXDig
         RYMsdnUSs4liGRdPnsmr9FJ5fzBDUwpDzCGia9Ajr532g/DNDrIymiA4Ttv/LdFnHVYB
         nBeeuMIbraX/XFWzA7G9367ksGaVBKSSgNVE8S8qPAfFGp6qQHENsvlanAsxgCCwYuyv
         uhi1PNetJyLQVnrKzWQHKadrEdK9KaBWm1C9Hy8fZFkX4gn/OXKbqjDER0c53CCAeUV2
         nVXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435589; x=1798040389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=XTfNtZRitGsk2yEcDuxk5V2pyibdMV2WVoFmvF1tWTUSPeblkgNuDRIPd6R4JslCA3
         yHPcqCrPnLP/uVIchMd4IpvNRFt8o3Oie7b4f5GPctc3t4lV6DOX9ZV6ZehhuyZ1fWaR
         NXl89U56KgidMygaKYJ7z24/IoLtKVwTwzIHV8RYVhXResevnUjG1sb/MMsX2eoRhUtM
         9Jy+KrdBXs0b25v2WJwpxYEDNIPZw3cik+n92Uox00dqCdjq3/sADfposYj1/vc0j87x
         bill3YjeB8pGk+G5jqgFDjPE02aCTQLnckm0xDDYIRlFMWipgkfxxIuefLm2cmzOmOr3
         0ATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435589; x=1798040389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=KXumgkk9KTrwjQrp1FrMzvW4z1P++eaJGRuCkpw00Fyw05jj2uq3oi0NUzAn6UKkCH
         pXTX3E9Fm+EeJ165e/VMoOzY4Ic5GqfPCfcCT5nK05lhTSzes8ssEobyPl/rjFk6nP7P
         H5smhp80gqfLO2WZZk/KDIsyqyNZjAei/6HhUION3FXBtTnTNr9paadXegvB7GWNnSAu
         s+B8ISMe2a3oc00O1jfttArEGrMdgdk3DmJLoi+/HJOwiTU5vUa+pyjyQLpJ6z/AgPym
         12px5eOlSvUy1xY9+3CXX2yWiBTnRFVSt0nUNvUh8gnkt32JCjramrbqtv7HQ91oVrxc
         teBA==
X-Forwarded-Encrypted: i=1; AL+hErEtRwWadLYhe+lAbiJVrBA8PrwADVEKR/vRSlIc/9DvSwd36ccXbdxas9IqeAbtaniCgHaDks0fGHRU8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNZDADTtBQX5gzFeMgGDdg+kdHOVLB0LeuPW9x6ciz41LPmlz1
	5sN5hxqQIHiWbXffq95DGT0NECzAGcwKdnH9711FYUdhwWSr5EqkZ33ODLypr4Jllbk23eAVxss
	6KsiBygD59B7+/TCuSP9dTJPLI6+lmH4=
X-Gm-Gg: AZFdTZeCJ639/Pn9gny0aYIul/cvYvlHrMDkbtTM08LQs/xU2tYxjIvw27eEOTQN94t
	d6IT8U5q45fZpmogLogyzrvgMch823FdfhFGYKO+Wh0ZH8JAiZCYHag4Yp+fpBA/yw4kNH+7yBQ
	FFRkNJDEzMj5AuBYg3tDuVbg2+eodGE1DcAwsiWij9Db17+JSIPduLzFRhEd1tfWbFVaJj2NmXw
	aX+NsUT3P8Uv+vYJAOFzzCxU6BGFE9eSUjyReo86DqLBIdrrO3Yq/t2oS1L+ueEoas61/PGZxO3
	GH5hj6I258e1RXLp37z1L1mjd1opX13RgWuIlyOqhu9Pz/7AGRYtmz+3D2luVfpCLkebYkJZDoN
	XJduYyyTIrPswnr5xVA+IulN6sz2lc85LXqKO36ffduo4I5phJaZRNfHfMTJZfvSQZcQjqqhWga
	o=
X-Received: by 2002:a05:622a:8c9:b0:560:4203:6aab with SMTP id
 d75a77b69052e-560420373abmr30296731cf.15.1797435588586; Wed, 16 Dec 2026
 07:39:48 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 00:39:38 +0900
X-Gm-Features: Aa3M54q7HcmIQoXwfecjmM-p8WFUCLY2t2wnuDm9eUEzGF6aTmZwgruBp1pHysc
Message-ID: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: Trevor Wu <trevor.wu@mediatek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Weiyi Hsieh <weiyi.hsieh@mediatek.com>, 
	David Cemin <dcemin@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Trevor,

On Fri, Dec 11, 2026 at 7:03=E2=80=AFPM Trevor Wu <trevor.wu@mediatek.com> =
wrote:
>
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.

This patch has been applied by Mark Brown [1],
but I have some questions for you.

1. Why were Sashiko's comments not addressed?

Sashiko's comments were useful. Some of them point out potential bugs,
while others suggested code quality improvements.
Have you reviewed them?

2. What about S32_LE?

NVIDIA reports that S32_LE causes severe distortion [2].
Have you tested it on your hardware?

3. What about jack playback routing?

NVIDIA reports that the current DP allocation breaks jack playback on
single-link systems [3].

Do you plan to send follow-up patches for these issues?

[1] https://lore.kernel.org/all/179735671902.5619.17136034217708297842.b4-t=
y@b4/
[2] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/d6c46e9a934ea2356=
80dafa13ac0f132afe60ae0
[3] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/94e6c7676f41c6e76=
025b9e0fb345ba807fb6853

Best regards,
Akari
