Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612564;
	b=2TO7IACujP2cF8yt9gdgjzXRyYkFaMNMqNnZBtZ+FH8+g5PSlipvO4gzeGc259IXN8vl
	 oCSJz4QrCDMTSmI5Fg5XgaMnJXtnrhPLop4NQ3jbcMrd7KGNJ9gWGpnkwhSfQpjgJnNlf
	 Pd6DtgsA0/KJ5wcPhu4s2xnPmsoOzVlyka152gNnZmtEPWLJT7WgtDbYH00bBoo1mFwcr
	 30Ey+XvS/KA89Qxuf36hbILpWJIyo7vrf2XXHdaCET/y5V4c/OGMG5Rlov8Evgv7aqEjU
	 cN8DcSQizE8qBrcRWshZgV+e1ipZF4xz598fyfgfsAvVwLIHqPXydW+M8qE7KVHG36Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
	b=TyseRYfa1vbv3iGdMPPHCim76o9punBYa9YMP67BYsGG2wQKfbGujFKAp+NCKh5Z9t4r
	 WyNNn/mUtYKuhloW37c7RlWI+5leUWi5ymmKjI7f77YgdqjsjS3XDuxB8hc7LYahAspGU
	 zvIR7kifLkMVs0R7kwZJJvv58pmwZyPNNscha8H5ZBPuCeWnpqOZDCMAsFftV2PrEK9D4
	 tt82Mw2yiPt12mwtmK8kQCMkomcxg42hzP1S2IOLN4+fLyzPS9n4Yb9CQCSFXguFwCH+J
	 1rqY7f7h/2NY4thVO1mA83roziZaOPKaSjrwrj8EXDt9mYikI1LEe+bRnHNiRgVoSvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yZP/0Gy+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D2E606A32E
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 16:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D2E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZP/0Gy+
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so6181460eec.1
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 08:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612563; cv=none;
        d=google.com; s=arc-20260327;
        b=Gwx0npb0Yqic9/BVWXrK2U0fLKddo6xwr7Mq4yFlSv4uHr2Ho3XIsfR1tAJNIRGIdk
         afueDItirKaCZkSsEzDH9ItCoILCCLPIMxG+lXEbC1TsT4/uIwXbR9GgTtaIW+A5Maee
         iitiIS5g6IaYjdijLfvwPIc/qqxjBSNsV+wEW6c9J2XxHO9U/cNeagtviW+klkTLH8dl
         Tmz1nsPE91z38yPAYtsVTtHfHsxNONYDe/0NoE73Za+luOU/nSV+KLmaphqo6IwfA0QW
         eJEFB+FjSfPc8sX5lkZiKQyAYNCa20t6g867AwgG8MMEsrGlpSNQNTiYhM3/AnrJiGlA
         PlvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        fh=FCwhSyey0XUmCctL7C+6aLhpW7qV7c0FEd5Dwr3cd0g=;
        b=BA3CM/5VrWl2BOoP5n+1i+X6hCInFeWtFVzEuNi8SHvpVUY+NqkcBnuyOnPHlgfMXn
         3Q1iZG/lGBAh8T/4oFtT/9mntdConJJpoiLpfhITtvGGbMaNB8GofRZuPQke+CWyoDUX
         P8Z3XbwxwMBXhqg4s1ku67FEzx0b6H0HTE2UfbPecpXB29uWjQBtm/7XoIrf5DZqfZgR
         BSsK/HLWdaA8NUEKgHmhthKxe8LCqGxM9P4NVWldP6PmGHUfGxePIeIdI5nE4wRi4kk0
         t3gWIl5OG3+45zZe8fZSCUmcU/IPNb6Ok0g5NDh1JLvOstdXCKia8hHiVEjj6aSudvrz
         /bnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612563; x=1798217363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=yZP/0Gy+ScMBFEB76BEnEG67wOybCxtmbPLSFPDexWTdmpjOHsx660RupMXeSTYeUM
         lrGSLyHgTnlsKDc3AMk4RPn5yMM3vrvb9jmF22RmVA1eK4dPUB1HwV0o59OWad0/KQ2X
         wIhnG6gwdewBGkx+wfMgiFdkBLx8/MKNPK7dSYGfdwuXrnlVu4ZXOv8rUG4/wA+mO7Oj
         KpNEi+inHEu0eXXsl1Eh5rd3hMq6YWxebOChmBaw7/fP+LcY8KujmfmWJZE6gWEje0Kr
         UIDdMkMwmQZ4OQeTSvxEFlicYL/cFZ47xD65siAHd6ljIREKuZAvSapX7Zq/uT7keaH6
         O+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612563; x=1798217363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=H8xnfzo9Hc7+N+r2jDPBEXzgs8rpebwFTFSWk4bMBaTl/mKpVRMfeeqkK+ibi7j+p3
         PlnOzBSF+SUkKIKdxFwuw4796evUw0SZ5KRul2Xut7nbbghtPrntvg6tz+83iRU1sQfD
         4ntK2n+PN0Xt3MoK9AASjcPo5Hs3ljnMHDz7TbLeQvLt1LEUtzwTP9O83BAsOst6ZcYq
         yaPt0EJy0NnGy3uyT7O8GZ0qRaBg2gEbD7jjQhO2i/+w06NqlWNESWPyYRFFe79H1PfK
         KxFQQxIEXTW5ncnWgoV1vRrNzNbBKMgY3SKwNJAFpB+4Gzg3UXEP8NCHVUXObmqw0bpi
         IIhg==
X-Forwarded-Encrypted: i=1; AL+hErEGlF5vjqndlfdf8X3uWyGdT00Ys31CX7DAmnQhej0tTlXzLM+3+bcxSBFoNoP1wHGx3HqIxMAozP53dA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHn1eK/bO3VV9iXSlzsZT3SjlX3QqFir6fTJ6Pn1/JlX4R39aiE
	/Kk8T/gikwc3fqO5388ShDY+faUsbkl7XNVJe9AmTh+pZtzkFADHGqq5stX/e7Cvl43QIOU0GFx
	5ELxFoiZZIQtdDao30QzeX0oLhVJHbmA=
X-Gm-Gg: AZFdTZcI2bifkqSRTgBzJwGqty7mDpdgG0DcxChFzd9UdYy5u0K7XdBF0kmszS8SwEY
	jDM/ESYqnItVBjaaRF/j7DaUsi5A+DVrn1YJTq7BBt5Y0Sv8Vn9VMaLsml7SJS6IAVrWHfmXUG+
	ov1eqrWaUqyCysMcB2hIhjLJtuCA70ZD2RYj6pzThZvl0nOxgHqbXjwhNM4TFEIPXf5Y6BMbmPq
	FbLYqpBUpJn4jiXpApy+Cg3zzUlSAhmWGc0uIWayWUMICm/X6Nq119+8dde7e2mSCSm3OkbCCUd
	MC5LKr+b/UsHPGAu7+MOXaYD4Mn/qHrAFfKtRBn5d2Mq1ZorJzcNK4xkCo0Nuw2G5PGPV4YSUJN
	c5Uqd4frYBbefVnx2ay3zN5q1XApEf0zpgcnCre2SxgviiDlWv4FmacBGfzB4MLZ7KsSMb6+jHP
	rUVJxmLLrO0pRkGr30FqR4Os9D8cn+3U9Q1/A2RVt+DMKkouf46cujeTpzqadTkcaTozDr27QQ
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38a725f1a5cmr7411584eec.19.1797612562850; Fri, 18 Dec 2026
 08:49:22 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:49:11 +0200
X-Gm-Features: Aa3M54oKTAZHAEkFaCo_s7VumYgExW4oJoRfrCYJglfpNrHFCTZKI_j2MXey4dc
Message-ID: <CAPVz0n1yQgkZPx_XCMqYVaOPgaAHYjqH94vqdeh8V5q9KQziAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] ASoC: dt-bindings: nvidia,tegra-audio-complex: Allow
 several codecs
To: azkali.limited@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 18 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:3=
6 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Some boards put speaker amplifiers on the same I2S lines as the codec.
> Let nvidia,audio-codec list them after the codec. The first entry stays
> the codec the card clocks and configures, so existing device trees keep
> their meaning.
>
> nvidia,aux-devs does not fit: such amplifiers get their stream and their
> sample rate through the DAI link.
>

Hello Alexandre,

If nvidia,aux-devs does not fit, then you should configure it as audio grap=
h.

> This binding text was drafted with the Claude AI assistant and reviewed
> by me.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  .../devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml | 11 +++++=
++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-c=
omplex.yaml b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-co=
mplex.yaml
> index d5506ff4a4c6..3f558c99a93d 100644
> --- a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> +++ b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> @@ -86,8 +86,15 @@ properties:
>      description: The phandle of the Tegra I2S controller
>
>    nvidia,audio-codec:
> -    $ref: /schemas/types.yaml#/definitions/phandle
> -    description: The phandle of audio codec
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 3
> +    items:
> +      maxItems: 1
> +    description:
> +      The phandle of the audio codec, optionally followed by the phandle=
s
> +      of further codecs sharing its DAI link, such as speaker amplifiers=
.
> +      The first entry is the codec the card clocks and configures.
>
>    nvidia,aux-devs:
>      $ref: /schemas/types.yaml#/definitions/phandle-array
>
> --
> 2.56.1
>
>
