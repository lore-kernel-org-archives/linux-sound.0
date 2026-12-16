Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430330;
	b=fz5ob5NdJc9GCtkBQuwgiv53gvxUU/UNDuWV3FT+sj8wcSRezO0aYAukNLso5RnfJRI8
	 yQush1giyuQBg5LbcuN0nXMpu2WKk4JtFox/x4dQ+4slz5jMKJ3l90gxXe06BLPkG4wcg
	 3XOO6cuzVxA41nHDIBJOw9kNjfRfOxCl8yxF8HF9Ro5h7CoVs8/RLs6T7l9lhgE8RW48P
	 NnV4kkNXbGO10iGbd49siMb0HMFxqx7+v+NSzr4U3fm6RCN3GrZyM+gMv9H6bdt0jb+ts
	 8YC2B9n/1EUbQwPAFzv7oyXOK0YYuRy6uw0gIHY11TMInxzI1v3fHZOLqIDRJ+Y0sOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
	b=qQV2tuqHUn/gw2sGN6cBNiSKJH1YdflcGQ1u/I9ZDO9eVLXnt1zMAS29QzmsL1/7CMRe
	 /KUI2lLb9Nwdfc9bYZ3KTxJmWtDshc/ZYNLJMl7tI2pcgv4zOSCiPWLCXTONHWkOrOQBY
	 HrmHTASFz04QLyqEuMmg092gHG+wM8hTAbKCnpnI5faY8nGo8qdz89LJs9AegGTecWKrS
	 2YckFhpvoaD8QvGAaiVeTHK5AZDM4tCDr+dg632KI0gvSw2/NBPGz2YYqFU43UIkvwElu
	 ClyHrgyaqsGiSKfeLHB60XXaPNiLl9lIAl+6EzB6aPfiWicv/9y6FphCqjCJ/YSIGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29286606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso226560f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797430328; x=1798035128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=hs8xfuu3raw59fRx4VRf+igajSPIm/P/DsTPzMzG7Mhw3V/7jUVSN4id0e1VYqIrsg
         KxJnPotJMuXrGm84p2PCIOv1dRi4Zwt90eCrEJ/prsrMfm3nVRsKVqmnH/Zq0Tz6IfAV
         7cAZC08+BGf7p/rQnSVhfhlvYpPHoQKwQwX8LhloMocJBp3Z1Ba3arxPwXD6fi2hMsU2
         s7qlT30wcLYEpPn4oAP5uY8QPkyQovb1lsBw+OZHyWlRewKaopwrocoUVOSJ9nyrd2nb
         Q6wDZUfsiRSdiZDLS99oe1ZpdnO77ApDfcgVw6MvdcMj+xV8IsROEIl91VHgQV2+o7f4
         Ghww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430328; x=1798035128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=vv8qaBmKIPX7yftRV6A7pW0sMeOY/tigP7OBuwyoufA+HYcgIYsiio34BJMVH2xfov
         G/6EJacrRqqSfL+g69sIlUPSY6hdVL3LxCu3t35oXGRkGG1qhIi7A0/NCs/VSujDG2Tv
         ZBUz0V7tqhIODTr/vW8lXfy5p1j/VqsNwtHg2EqB7hLrweFCVxv9g9zTyrpEDpUiaQtV
         hP5pyFrydrwfqZHm+4kcnCCjgUEz4z2NyW06DaE0f9kiu4sdm5k5mnOYSypRxNBUE78a
         SwK1ipM2XnOuQTOktQJ+AUG02y7ZOONgSSqm+kmkS28KPd0wur02yoCVFPpTf5gQ9cUy
         RnAg==
X-Forwarded-Encrypted: i=1; AL+hErGV8DrO78hUG9PTgsjXfBfkUqyNtqQldzZrfchlPe/es29Vy5h9gok9l00QJtN8ZlweiIuz71Fh34Hfkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkTOMhbTXCK2lOfybOKr57P+jEqlvEv0hlB0QVNDFRkYdGPUdm
	wRapPaBqYNxKImZEH0MHpgnwwhDw6tULVaYLYw22fwA8e+Yf3tjHYFz5njP7CzUzcKo=
X-Gm-Gg: AZFdTZeT2clr3hAb0Z1zTG1U1AeS2Z/7H2Stqqcb4MoY3Otvo+66+Sa/9hlUZM6q1Ky
	u7dq7oYExgUmgLhzHPHbF9Byh3ANfpFyPDj2Oc+NCe41ML3K6tFKhGPCYxjs75JnGBfD9l9WTYW
	5JlajBx8H4TquZOXwTYJbC49i1DkF8fO16e8Tnd0N1TCCQ3L9t3pKs8WCZdk2wi26Jwms9wUE+g
	c170hAeSGp8Yr4VN9B9ncUfes0wdBNiCe6MHIAlm5tNYr4mwkzBAJ/HcOyk+JgZ3cjDiFdh0rqm
	i/t04FOWVELlpbj7wjulza4u3GUS8FJO6Ql08w+GfcecMEOTQqkTe8Qju+M4yWKtILc9afGACHH
	G9QO03ruzFPLMVJlln+/trxnBY90YdK2dWXcpxSHRChql60XPkFKduIy2OGpSCT/U8jS4BL2Zeg
	epoPx349YXf787r6eB19rOeY3C4LLlS+E8ptrBuIxxPm8QjSrKbVURZDxemMfeoRTRGLP0zhXLD
	WquMJhYQRiLg4fnNj34/9Tzk8CDj7Z4J+X2+7tZdGVTiP4uK5nXW/8G09gGJvfykWhVZRXGlLud
	YIZNIFrRrdryar3rkRZtQ6KWUEU0MY8wsf4tfSwZiITcZ36FiMLfQJQjc0oPeO7UwDGddNQuUw=
	=
X-Received: by 2002:a05:6000:220a:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4eb65e7b678mr1048156f8f.44.1797430328585;
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm6143076f8f.8.2026.12.16.06.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Message-ID: <57d9c35a-bad8-4943-9aba-54d9a2eed65b@baylibre.com>
Date: Wed, 16 Dec 2026 15:12:07 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Content-Language: en-US
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 1:03 PM, Mark Brown wrote:
> On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
>> This series is the 2nd part of the initial RFC [1] proposed to add audio
>> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
>> has recently been merged, this one adds the audio input path itself.
> 
> This doesn't apply against current code, please check and resend.

Oh, I'm really sorry, I didn't noticed that you already applied the 
series to 'for-7.5' branch.
I will update the series and just send the difference.
Thanks for the notification.

-- 
Valerio

