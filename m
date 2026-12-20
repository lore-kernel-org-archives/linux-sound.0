Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801268;
	b=E1VwU73SnkXRSLzQKRx4cTNqOtb4vrz/Lu0FuE2M1Kk25Dw16uPexEgh2ossNaRxq6s/
	 fajYIlfzUE7Cv43LhHnEgjDr471xu+pM+1dzyd8OraDqT1mrlze+fL7Ev2bvZ8sPddqjB
	 xcyjcCEcQ/Cst/3YNnn31aSpvpYjPuT9RSAs9SXhdLTG3horA78IgrkNPaFnQu/zwa5Qp
	 QDrKLHWrgvj/hc8M4b4jljRZU2BeAjb294vGH6QBbGEX6GhQC/ImRrRzlOtUxj0Q+0lEu
	 pFOxL/OCGYY49BkROZrZ1IusWV7Rkb/1BF0dVxpKaFYbFxaGF1UX052XDTL2gHdDE2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
	b=R8288TqJfRk3FC+4Gpwb74iHL9+KNcNkizKctDo0co5b2Kc0Z/Ws7QCG22ULtTo7eEdC
	 6ZhkZb65+j8Knm8AWRaBdWweVbs7ZWA9vSc+iSbW/uYN4Z7peeS4gO0LFMsbyr27l/uZx
	 kV+FoKnJP6gvYtC8IjRFbsQx5P2oTKyS6UZRCc+q+1VVMwJ1qIoGjADo9FW71GhD9xL16
	 Y61UkDAWa3/rnCJVSPstNqbtdhptRtJkIiy4/HmlUreOlQS+FtdkEqJexF+sYVEOUqbU/
	 X6RSsBDPkNAi9jX8i8f2LrD+IbP3lQ6LMpcqdnsX3QJ0NVxyaqMeIEEsokRDYdPnDVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xgVMOgse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55A3606A32F
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=xgVMOgse
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b7e35fc3so3177526d50.0
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 13:14:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801267; cv=none;
        d=google.com; s=arc-20260327;
        b=l+RI1Fv/KAAjyAngjbCuQEvg9yijUYeTx1+TtDUttz1EcBPTirtzHDtb3o2DETrazD
         RxAwCLCJta/HaWc2QZha5+Izx3YwUORijByfLde/bVs0xkGDSMSlgvalrDbBsQKYirj7
         rKfU+A4n3VVLzIqqX35kFtplTGfcfR/DkltlSgdfUDxogVJHuM2ULYwFni8d/CYXsekd
         XH70nix5h/aCrgKzyIc72TK1DJyOkv2m0nynzoHperlRDW36kNdXbhThMCMB58vn0PUU
         cPcvoin2EcHbB+KP/ThSI3di/zl34E4pYFYNdCKOy0tA728LAl/skaRiY8IhE0yD2vdf
         54UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        fh=tqSwYh9dsQ5KoaWLJROeZFkqCSg3Eq9lsdom0l/5k0E=;
        b=PBgwvZvzHlSLZ49jD7lFUZsr6UX9M2nJTP0gB36Nij4N49fLlMUftdMSQpQfcPFz/N
         o3hMSB8oiuzLi3hOk1JDHtu7JKMrAMIKwbUkLnVVXupYE3a0balEIctmS6qiZEQn5fPc
         ey6DqmAKaqeya8G88WpcJo09aHwSDUh0fvv4DAQkiY+o/YiEN9P3MepfImR34utzgJTR
         7XmckMrD2riq+jlMR6N5Fb7GzVmvL+O+kUmwNx34s+wc/WtN+NPPoaSnFvduKr7N2SFG
         Uz/P5vASMRrG+EH/QXRdSOd6uFv/DRqa84Z+iudsFE7/M+NltiJ20WyHcTKFHTTu0X9P
         qftg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797801267; x=1798406067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=xgVMOgse6N9c8fNxf2+xRTsGHrXBV/HaHay8XlyPZL05rnrA4qTEUOzwd4CaLTRL2h
         1IOsw9JvYE00xAarE7mRzEde6gbmf9FG4Nc71f5RhL1/EycgTQdlHibfSIyXK2bbgt3A
         awo7FRS5E55VggXJsVPyIdvJdeL/F5aqihrxx9jk+1X5gzzQ/4pKae2CqmA72vE7+sNd
         ffp+5y11skY9ZQLKmARZJMxABASz+vBJHAubDfWFmQXNVLvsY1vCQsT+I8YZ8KBwdrlL
         fvbHASMy0X5a4vcGoXIUvkY80zHYmzgBQhGOuiI/yNwUC1YUqdkOVMjJ9KWfKndNLrAD
         MGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801267; x=1798406067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtOktFNas8XiKABEZpnBaw1tembFad924p6thXYaTLo=;
        b=iAKTLTiLeO32hZiBZgLCyoN0CIIvpHJxlH7+S8frHW1sMdzFUkwkWhzgtLRkFRPg5V
         971XPl6bsZ1K64swxilLplM7D9ylcm+/2w9UpPXnw86Okf4G3pWNzDfi+Nj29nV26Pdp
         P/wcWqTPYldogjVMv/3H617C2PyNCUNdcz+hG0lcxwvfmH3XGS63maeCwb6HUbfWvU9L
         h3Jnfb0IbDvhTugX0YKwB58LDc2T6MUtInq28Vm6djDgl1efaGs89J8M6PRW9LXveFxU
         FTJmOJ668utNZra0QKoCbslWiD/e9zc+HVoKLpfdlqhwSQA0fWrjSFZ6+5/ikLxQkmzj
         X2dA==
X-Forwarded-Encrypted: i=1; AL+hErEwxzHl/NnCI9iZihA3puo9RSKXIA1zKUkjC38Qjk0O9V8eufWc30T6dFz8u689ioVFaERbA1sQUxORsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYufS5ysBNFdc1scySanJHoI1eccJ24fg4y3OSsZCKqqo39YK9
	7fG+muygZv3hs2/Lsz3lf29iApT1xr+87z8iUFqHSpUTv3Huv01nk0/HgoD7O2QipeEUQrNyE49
	n4PwGOOAevrTu1mJAcb4VHeVbyOGYk3M=
X-Gm-Gg: AZFdTZebYCmZwUrShSuXJECghLhf6hTKFDHAvBr5xN2H4/nZcw7r0pT/pIiXC3QsCj5
	p7t2ookJ9w0rIxZPD44mtPdwbW0DvdSvZNoHcDROTgeEaTpVhO/FC0y0JDq4VwZElAyFt+PrIE2
	q7YRs+D6OR4D/sFoPzSOKbbYhVBPVoZf1M3I6BkVWwAjRVa5FT/67kl13NGW02Lx/oMq7g3HJNd
	bv3uCbvKd/obIk56gYGyZ+tZ3SGcnJObtI7eV9geiEcvF3KzkIYEPYJqes0uWy6n4qFFTjObVH9
	wpf5CQmOcwktF5Ce1ePNvhGcdOwvu5H+r3wwNKMQtLZTG7bhV9GU/UKGnFni5FU018oacfMs6ay
	EGScZO8sJ10ZGqHbE/EDsdVsb5yfkLA/f6VkYeBVl/uUJMjdsiyOcgZcaY3wtDxD3Jf6Lau9+az
	pu74BHSkKVG+8pTiYu
X-Received: by 2002:a05:690e:4147:b0:67d:c1e5:9094 with SMTP id
 956f58d0204a3-681d9de2f46mr1711813d50.34.1797801266960; Sun, 20 Dec 2026
 13:14:26 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com> <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 20 Dec 2026 22:14:15 +0100
X-Gm-Features: Aa3M54ov8HdYAtk0FF8BMFKJ1G2VXrgjJh0gD_o34VhAieWUYGfe4n8drwJMKF4
Message-ID: <CAFBinCC7m60KusaOe4=zzEu5=eOxToc2UqP26ERw4U7Bz--Uwg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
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
> AUDIN actually takes the full 1KB range. Extend 'max_register' to match
> the full block.
>
> Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
