Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649486;
	b=o1/NvYe38uxnQKBz4djblifKC87sgw4xua+aH81tlCgBe2H2iYrsSuvLGm7rglZBILeM
	 IfC/U2DPGBKawU86O1TlO5WdHwNiPap8CdvqG9TP1KAkBPIwFmslkvvlwVnb5IfAhrAHl
	 Kb7/KNntCyVCVGnLmmdt0FSEk06mCgiRcW58mjexp8sZ6I7EV+3OvSN52h7TAK73kPcK+
	 Y1l9nXlKFWv6Lh8w0+uUvQvZ6OJ7Sy2Va2JJkSSc+rZF6bPZFpna+Et2faJO9oxPC/0wU
	 XL6axgRu3B98Smnx34Ly3vLb4JoOcaf1hHmM43gaGcNO7oU2/cTTlo8RTUYMZgB3c2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
	b=OjIVFIhruGANl8uWrC2In5zoei68U0BUrIPivMdkknMS/rUhJq0aFV7KxU6vbyR8oU+9
	 1WoQw6Nh79f6N+lSdo8/HSK8YWIA91hqO7K46oxlEVPOa0T/l1f7GbfjH+bioarCb1yDt
	 fIUX46xaFUm1Veqy47tozfEEad0GzTzktIf6PQjyaQ3b8MhUpOYYHhyKF+UiTxByFHZSr
	 zitWtDvytAK/IgJaq6YjQ/Srrs807zAMoBDF4i9QTxjy2D74Ch+ZAsohmXrEdlsoTTjaZ
	 tNT+6phiqT5FLj5d+ahNpNGVaLuXRl2tnKLroeP8mwmiOE2sH3F6BHl8+3lzxNE08dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4826B606A337
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 13:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4826B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfX0kQL0
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so2916171fa.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 05:18:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649484; cv=none;
        d=google.com; s=arc-20260327;
        b=qYar3nn2A0cBz75vzTEBq5CyGKp4p/V2jAwV4JKy1DAHmz9U27y3lbia3nHsaslL2L
         xfMrxbYI2IfGPtItk5VuwFYA+ryXP/4d8Y2/hUBRYhPeM72vokRvkTp2/eWh6c75lDvY
         +V4WMLyqgTM4Q80YxXSRRo+jeVOGNEWOmzttCJC5OFSOKpqGmNoMc0gX0zDPmaAp2FqX
         RihleZ2oPQKCKS1JZckhToF7L+9zbAgfaqTDEuOQkPLwCFYJnZrup3wCrh17a7Vh5BOi
         PaVTvWQ7Hpvsdaw2MvG4Op8vjuJVK+k3vf2YcY8mkwXIaIeDNhDJ7/7GFLc9YW6tUgLm
         XXWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        fh=Y5wxyFMuuIH6gaRr5hIzmpR+noCBomNHTfjjf3s1zxQ=;
        b=Q5vv+uxZp9leQXrpf5umqJs9YFX1TSnIIToNxsiIqeOkYh9SRxofWJ7D6k9jBm6NRW
         KpeAZHxhzjd+d23SnSbeRN+B6lKtLyr9Wa/tmsV/gDn2sT5fWc5UxvFjmY/TLRFn+XR5
         dHOxSykpELpd4oIFHr+Fuceh04ihUjEs0pdp/vOH9Uyyf6ogyluEbnrM2Gh0LJs+K5R6
         YZxFRzXR7Rpk4N7W1J6i/fDGv0AcRpdkx0Wz/MAP52WQFwJcF+ibTIkiRlUNYXDeGcOi
         4z50E6lMAf9rfGqZRSWoW7a8bK/6gHHfkrRKMVAlt88pmi7xqW2fesX5hiOYc+cUH6hF
         Tj8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649484; x=1797254284; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=zfX0kQL0RaSRe+7368WF3cZ+mgWdDg5drusTbuk92gCpqfIbaosZk/avmzaEblRwRn
         RFHv1bnj5qSzOP9PMaDwRoRpteohUek9B65JX6jFaIIQ7i+ri0WK9DNRhM70ERGo0Y9F
         lXqVuAgGoFyOgu50OVPLO6iKoZs2WblR2VnZyrSlync27kPFRRMLEVgRS8+WHmrxGHwT
         estRfvKJ/WkPwHlKGOkzezd1JvK/RA1wv1To7E2sSzsZhVtgkV10yqaDaWWaC5a2cfPk
         95kA4w0P3x/ZUkez8V4BnO0l7wKDEdDIa8ymacAYfFZiHlCdzItM9pAzwzfOXi4/oXx/
         SFcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649484; x=1797254284;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=63O9HacM86UQQczmxPo5UIRkRdnfmoM/95Rszap+IKI=;
        b=F+lBLUyylBfWm99eacjMICeWNFaJmjOh+lE9MpZGBuiGawhlmk8bSS4Jlqq8yk7Bmt
         1+mOACE+Slwle8k8nSWcAEzmUcAcL6k4ryIlL5A7wC6njai30Y5ITjzif86jov4sIrux
         zc2zxHWoygfkA3sNmy3uKKrvf2WZJ0trPUTWaf9Z0bVEE5skE+3ly3nlWFGmRz+57pYi
         d4j79nHvqe/O9HRjH3UHxLyugGUjg/2JVEOSVH/H+UOiyMDT/mtF/SIbZZuj8PsTGf4k
         mnv8IlhItxMLBdJ12eNGtsbfyerJtFErggzs8WhaQhAZVnPJm+8Nc5xRN5k5QNHluh0r
         Pomw==
X-Forwarded-Encrypted: i=1; AL+hErGFOjiD4EPDXiAmViYvdiSqmMdhgdtlQeqg9S+WPobSe74PXlaMjHCOLB/AnLFFwpzcJSbts+YMJCEDCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbxfJd8Dymdj9skSBZe8VgXGN3+CMwTOR8LIDEo0pwL0+Kxbqs
	UAV+TVFjcBeft6HalDTZ7kHzhXubVcxBFgE3LgELATjCOUTL+/UhQ0R2FT0JogVewLkPrBJpJwP
	DeFk5iCRh57popT/yMkBOlr0Zg4OzWlE=
X-Gm-Gg: AZFdTZfaDIgSbCASl7g+8w5FNJ7kBI60CHqOyXn4LrUWZQ68oazlAp01yFXN1CTc0ty
	RnnZZVy3eA/OqhMwtfth+Ke5NAOLEQTNSU4f5OMry26e3GffPzT2Do8C5MeW28xG4bKUOIG6PBd
	9LQD0oNWLewGBsEQu43P0q8dG60w5KWeXLjc4ILWzLokjgIcfHXI+WxIHWydamu6ckCWDUdVmhz
	EAzaGM/nwsIyiUinIZ3baxyrde0TSFhZ2csgDQfVp36C3CbRP2R2UoALzK7cadBIyQStUQwv9GL
	0YV849qsgSatqZ2zzGW7kFBmlVQ7GI0CQdXJ3RS4dmGGPWGSl43FfqkMLsRLCSVVWkDii9yej5I
	jyNj89jgM66BVIUJgpP4dNaXoPkoQpwjsD7oPxBZrawj50bdt9jnulBhaApszyTrnWf8vMHy0zw
	6UmNOcVp44X0H8wjJr
X-Received: by 2002:a05:651c:1441:b0:3a9:8775:5f11 with SMTP id
 38308e7fff4ca-3aff0e2a017mr29282931fa.4.1796649484282; Mon, 07 Dec 2026
 05:18:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:03 -0800
In-Reply-To: <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com> <5c732d8e-04a1-4127-9e34-1ed2a48e4ac7@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 05:18:03 -0800
X-Gm-Features: Aa3M54ryIVDqKa31dEs7ZpWsH4i6c8Nb1ZfjYmaAb-Zv0BY0d8kYR_Omr_R4DgQ
Message-ID: <CAPcTEm9FVT18VaLSdej4xzTEbMziJBG=RUzD194otb2D8wDYtA@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 12:45:50PM +0100, Konrad Dybcio wrote:
> > +			qcom,controlled-remotely;
> > +			num-channels = <31>;
>
> Please read back base+0x1008 at runtime (BAM_NUM_PIPES)
>
> If it reads back as nonzero, we can drop this property I think

Good catch on the channel count: checking bam_tgt_config / bam_sec_config
for 0x17184000 in SC8180X's qcadsp8180.mbn shows pipe masks 0x0003ffe7
(ADSP EE0) and 0x007c0018 (APSS EE1), i.e. 0x007fffff = 23 pipes (0..22,
reg window 0x2a000, 4 EEs), matching sdm845.dtsi rather than 31.

We still need num-channels (and qcom,num-ees) in DT though: without
bam_clk, bam_dma_probe() rejects a missing num-channels with -EINVAL
before bam_init(), and slimbam can probe before remoteproc_adsp boots and
clocks LPASS (plus qcom,bam-dma.yaml requires both with
qcom,controlled-remotely).

I'll update num-channels = <23>, reg size 0x2a000, qcom,num-ees = <4>, and
the 0x8 SMMU SID mask on both nodes in v2.

Best regards,
Robert
